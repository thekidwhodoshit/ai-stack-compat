#!/usr/bin/env bash
# Applies the compat patches to a MAINLINE rikkahub/rikkahub checkout.
#
# Feature 1: sub-agent dispatch (the design record is rikkahub/SUBAGENTS.md).
#
#   1. New file app/src/main/java/me/rerere/rikkahub/data/ai/tools/SubAgentTools.kt
#      (from patches/subagent-tools.kt): the dispatch_subagent tool. A dispatch runs a
#      fresh AgentLoop in a child context - system prompt + brief, its own toolset, its
#      own worker model - and only the child's final message returns, shaped by the
#      dispatch's `return` parameter (answer / verbatim / full). The full child
#      transcript is parked under /tool_outputs/ and its path is reported. Approval
#      model (operator decision 1b): the dispatch call itself is the approval moment -
#      the tool declares needsApproval = { true }, so mainline's existing approval UI
#      asks once per dispatch with the brief and granted tool list visible in the call's
#      input, and inside the child every granted tool runs auto-approved. No default
#      worker model exists (decision 2); the dispatch must name one, and an unknown name
#      fails with the list of configured models. Depth 1 (decision 3): the child never
#      sees the dispatch tool, so it cannot spawn subs.
#
#   2. ChatToolFactory.createTools registers the dispatch tool at the end of the
#      composed tool list, so it exists for every assistant and rides behind the
#      factory's existing output-truncation wrapper like any other tool.
#
#   3. Separate package name (operator request): the release build gets
#      applicationIdSuffix ".compat", so this build installs ALONGSIDE the official
#      app - no uninstall dance, and A/B testing is side by side. The workflow's
#      google-services placeholder names the suffixed package to match.
#
# Each edit is asserted. A substitution that silently stops matching would build an
# unpatched APK that looks exactly like the feature shipping and reads as an upstream
# bug; instead this script exits non-zero and the build fails.
#
# Usage: apply-compat.sh [path-to-checkout]
set -euo pipefail

root="${1:-.}"
here="$(cd "$(dirname "$0")" && pwd)"
factory="$root/app/src/main/java/me/rerere/rikkahub/data/ai/tools/ChatToolFactory.kt"
build_file="$root/app/build.gradle.kts"
fragment="$here/patches/subagent-tools.kt"
target="$root/app/src/main/java/me/rerere/rikkahub/data/ai/tools/SubAgentTools.kt"

fail() { echo "::error::$*"; exit 1; }

# Mainline markers: the fork lines differ in every one of these, so a wrong ref or a
# renamed marker file fails here instead of producing a mis-built APK.
[ -f "$build_file" ] || fail "missing $build_file"
[ -f "$root/ai/src/main/java/me/rerere/ai/agent/AgentLoop.kt" ] || fail "missing mainline AgentLoop"
[ -f "$root/app/src/main/java/me/rerere/rikkahub/RikkaHubApp.kt" ] || fail "missing mainline RikkaHubApp"
grep -q 'applicationId = "me.rerere.rikkahub"' "$build_file" \
  || fail "not a mainline checkout: applicationId marker missing"
grep -q 'flavorDimensions += "distribution"' "$build_file" \
  || fail "not a mainline checkout: github/play flavor dimension missing"

[ -f "$factory" ] || fail "missing $factory"
[ -f "$fragment" ] || fail "missing $fragment"

# The child loop rides on these exact shapes in the ai module; if upstream changes
# them, the fragment must be rewritten against the new tag, not patched over.
grep -q 'fun runAgent(request: AgentRequest, hooks: AgentHooks): Flow<AgentEvent>' \
  "$root/ai/src/main/java/me/rerere/ai/agent/Agent.kt" \
  || fail "runAgent signature changed upstream"
grep -q 'val needsApproval: (JsonElement) -> Boolean = { false }' \
  "$root/ai/src/main/java/me/rerere/ai/core/Tool.kt" \
  || fail "Tool.needsApproval shape changed upstream"
grep -q 'val parameters: () -> InputSchema? = { null }' \
  "$root/ai/src/main/java/me/rerere/ai/core/Tool.kt" \
  || fail "Tool.parameters shape changed upstream"

# 1. The dispatch tool file. Written wholesale; the fragment is the complete record.
mkdir -p "$(dirname "$target")"
cp "$fragment" "$target"

# 2. Register the dispatch tool at the end of the composed tool list, inside
#    createTools' buildList - `this.toList()` snapshots every tool composed so far
#    (memory, search, local, conversations, workspace, skills, mcp) as the grant pool.
python3 - "$factory" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

old = """                        execute = { mcpManager.callTool(serverId, tool.name, it.jsonObject) },
                    )
                )
            }
        }"""
new = """                        execute = { mcpManager.callTool(serverId, tool.name, it.jsonObject) },
                    )
                )
            }
            add(createSubAgentDispatchTool(settings, model, this.toList()))
        }"""

if src.count(old) != 1:
    sys.exit("error: tool-list registration anchor not matched exactly once")
path.write_text(src.replace(old, new, 1))
print("registered", path)
PY

# 3. The compat build keeps its own package name: it installs alongside the official
#    app instead of replacing it (operator request, 2026-12-12).
python3 - "$build_file" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

old = """    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")"""
new = """    buildTypes {
        release {
            // compat build: installs alongside the official app instead of replacing it
            applicationIdSuffix = ".compat"
            signingConfig = signingConfigs.getByName("release")"""

if src.count(old) != 1:
    sys.exit("error: release buildType anchor not matched exactly once")
path.write_text(src.replace(old, new, 1))
print("suffixed", path)
PY

# Post-assertions: the substitutions landed, the new file is real, and the approval
# gate is set.
grep -q 'add(createSubAgentDispatchTool(settings, model, this.toList()))' "$factory" \
  || fail "dispatch registration NOT applied"
grep -q 'fun createSubAgentDispatchTool' "$target" \
  || fail "dispatch tool NOT added"
grep -q 'needsApproval = { true }' "$target" \
  || fail "dispatch approval gate NOT set"
grep -q 'applicationIdSuffix = ".compat"' "$build_file" \
  || fail "application id suffix NOT applied"

# Surface the new file in the diff stat (it is untracked otherwise).
git -C "$root" add -N "$target" 2>/dev/null || true

echo "patches applied:"
git -C "$root" --no-pager diff --stat
