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
#      sees the dispatch tool, so it cannot spawn subs. Creating the tool also arms
#      CompatCapture (below) with the app's external files dir.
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
#   4. CompatCapture debug aid (operator request): release builds deliberately log
#      neither request nor response bodies (RequestLog.kt gates on BuildConfig.DEBUG),
#      so a provider rejection like "Invalid request" carries no diagnosis. The ai
#      module gains a public CompatCapture sink; ChatCompletionsAPI dumps the FULL
#      request and response bodies there on every failed call - failure-triggered
#      only, so successful requests cost nothing; written to the directory the
#      dispatch tool armed (app external files dir, pullable by termux), rotated at
#      20MB. Logcat never truncates what the file already holds.
#
#   5. Distinguish the launcher entry (operator request): the application label
#      becomes the literal "RikkaHub Compat", so the two apps are tellable apart at a
#      glance. A manifest literal rather than a string resource - it wins over every
#      locale's translated app_name.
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
manifest="$root/app/src/main/AndroidManifest.xml"
requestlog="$root/ai/src/main/java/me/rerere/ai/util/RequestLog.kt"
chatapi="$root/ai/src/main/java/me/rerere/ai/provider/providers/openai/ChatCompletionsAPI.kt"
fragment="$here/patches/subagent-tools.kt"
target="$root/app/src/main/java/me/rerere/rikkahub/data/ai/tools/SubAgentTools.kt"

fail() { echo "::error::$*"; exit 1; }

# Mainline markers: the fork lines differ in every one of these, so a wrong ref or a
# renamed marker file fails here instead of producing a mis-built APK.
[ -f "$build_file" ] || fail "missing $build_file"
[ -f "$manifest" ] || fail "missing $manifest"
[ -f "$root/ai/src/main/java/me/rerere/ai/agent/AgentLoop.kt" ] || fail "missing mainline AgentLoop"
[ -f "$root/app/src/main/java/me/rerere/rikkahub/RikkaHubApp.kt" ] || fail "missing mainline RikkaHubApp"
grep -q 'applicationId = "me.rerere.rikkahub"' "$build_file" \
  || fail "not a mainline checkout: applicationId marker missing"
grep -q 'flavorDimensions += "distribution"' "$build_file" \
  || fail "not a mainline checkout: github/play flavor dimension missing"

[ -f "$factory" ] || fail "missing $factory"
[ -f "$fragment" ] || fail "missing $fragment"
[ -f "$requestlog" ] || fail "missing $requestlog"
[ -f "$chatapi" ] || fail "missing $chatapi"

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

# 4a. CompatCapture sink in the ai module's logging file. Appended at EOF; public so
#     the app module can arm it. Fully-qualified java.io.File - no import needed.
cat >> "$requestlog" <<'KT'

/**
 * Compat build debug aid (rikkahub/apply-compat.sh edit 4): failed provider requests
 * are dumped here - full request and response bodies, untruncated - because release
 * builds log neither (the functions above gate on BuildConfig.DEBUG, and logcat
 * truncates long lines anyway). Failure-triggered only: successful requests cost
 * nothing. The directory is armed once by the app layer; the provider layer writes.
 */
object CompatCapture {
    @Volatile
    var directory: String? = null

    fun dump(tag: String, label: String, content: () -> String) {
        val dirPath = directory ?: return
        runCatching {
            val dir = java.io.File(dirPath)
            if (!dir.exists()) dir.mkdirs()
            val file = java.io.File(dir, "compat-failures.log")
            file.appendText(
                "\n===== $tag / $label / ${System.currentTimeMillis()} =====\n" +
                    content() +
                    "\n"
            )
            if (file.length() > 20_000_000L) {
                val rolled = java.io.File(dir, "compat-failures.log.1")
                if (rolled.exists()) rolled.delete()
                file.renameTo(rolled)
            }
        }
    }
}
KT
grep -q 'object CompatCapture' "$requestlog" || fail "CompatCapture sink NOT added"

# 4b. ChatCompletionsAPI: dump the full request + response bodies on failure.
python3 - "$chatapi" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

# the import, kept in the file's sorted import block
old_import = "import me.rerere.ai.util.configureReferHeaders"
new_import = "import me.rerere.ai.util.CompatCapture\nimport me.rerere.ai.util.configureReferHeaders"
if src.count(old_import) != 1:
    sys.exit("error: import anchor not matched exactly once")
src = src.replace(old_import, new_import, 1)

# generateText: the non-streaming path
old_gen = """        val response = client.newCall(request).await()
        if (!response.isSuccessful) {
            throw Exception("Failed to get response: ${response.code} ${response.body?.string()}")
        }"""
new_gen = """        val response = client.newCall(request).await()
        if (!response.isSuccessful) {
            val errorBody = response.body?.string()
            CompatCapture.dump(TAG, "generateText http ${response.code}", {
                "request=${json.encodeToString(requestBody)}\\nresponse=$errorBody"
            })
            throw Exception("Failed to get response: ${response.code} $errorBody")
        }"""
if src.count(old_gen) != 1:
    sys.exit("error: generateText failure anchor not matched exactly once")
src = src.replace(old_gen, new_gen, 1)

# streamText: the SSE failure handler; requestBody is in scope in this closure
old_stream = """                val bodyRaw = response?.body?.stringSafe()
                try {"""
new_stream = """                val bodyRaw = response?.body?.stringSafe()
                CompatCapture.dump(TAG, "streamText onFailure http ${response?.code}", {
                    "request=${json.encodeToString(requestBody)}\\nresponse=$bodyRaw"
                })
                try {"""
if src.count(old_stream) != 1:
    sys.exit("error: streamText onFailure anchor not matched exactly once")
src = src.replace(old_stream, new_stream, 1)

path.write_text(src)
print("captured", path)
PY

# 5. The launcher label: "RikkaHub Compat", a manifest literal so no locale's
#    translated app_name can shadow it (operator request, 2026-12-12).
python3 - "$manifest" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

old = """    android:icon="@mipmap/ic_launcher"
    android:label="@string/app_name\""""
new = """    android:icon="@mipmap/ic_launcher"
    android:label="RikkaHub Compat\""""

if src.count(old) != 1:
    sys.exit("error: application label anchor not matched exactly once")
path.write_text(src.replace(old, new, 1))
print("labelled", path)
PY

# Post-assertions: the substitutions landed, the new file is real, and the gates hold.
grep -q 'add(createSubAgentDispatchTool(settings, model, this.toList()))' "$factory" \
  || fail "dispatch registration NOT applied"
grep -q 'fun createSubAgentDispatchTool' "$target" \
  || fail "dispatch tool NOT added"
grep -q 'needsApproval = { true }' "$target" \
  || fail "dispatch approval gate NOT set"
grep -q 'applicationIdSuffix = ".compat"' "$build_file" \
  || fail "application id suffix NOT applied"
grep -q 'object CompatCapture' "$requestlog" \
  || fail "CompatCapture sink NOT added"
grep -q 'CompatCapture.dump(TAG, "generateText' "$chatapi" \
  || fail "generateText capture NOT applied"
grep -q 'CompatCapture.dump(TAG, "streamText onFailure' "$chatapi" \
  || fail "streamText capture NOT applied"
grep -q 'android:label="RikkaHub Compat"' "$manifest" \
  || fail "app label NOT applied"

# Surface the new file in the diff stat (it is untracked otherwise).
git -C "$root" add -N "$target" 2>/dev/null || true

echo "patches applied:"
git -C "$root" --no-pager diff --stat
