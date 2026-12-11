#!/usr/bin/env bash
# Applies the streaming generateText patch to a rikkahub-agent-pure checkout.
#
# The Codex backend refuses a non-streaming Responses call with 400 "Stream must be
# set to true", and every one-shot request in the app - OCR, titles, suggestions,
# translation, memory extraction - goes through generateText. The patch issues that
# call as a stream and hands the terminal response.completed object to the parser
# the JSON path already uses.
#
# Each edit is asserted. A substitution that silently stops matching would build an
# unpatched APK that fails at OCR time as "[ERROR, OCR failed: ...]" written into the
# prompt, which reads like a model fault rather than a patch that did not apply.
#
# Usage: apply-compat.sh [path-to-checkout]
set -euo pipefail

root="${1:-.}"
here="$(cd "$(dirname "$0")" && pwd)"
target="$root/ai/src/main/java/me/rerere/ai/provider/providers/openai/ResponseAPI.kt"
fragment="$here/patches/generate-text-over-stream.kt"

fail() { echo "::error::$*"; exit 1; }

[ -f "$target" ] || fail "missing $target"
[ -f "$fragment" ] || fail "missing $fragment"

python3 - "$target" "$fragment" <<'PY'
import pathlib
import sys

target = pathlib.Path(sys.argv[1])
fragment = pathlib.Path(sys.argv[2])
src = target.read_text()
patch = fragment.read_text()

start_marker = "    override suspend fun generateText("
end_marker = "    override suspend fun streamText("

start = src.find(start_marker)
if start < 0:
    sys.exit("error: generateText declaration not found")
end = src.find(end_marker, start)
if end < 0:
    sys.exit("error: streamText declaration not found after generateText")

src = src[:start] + patch.rstrip("\n") + "\n\n" + src[end:]

imp = "import kotlinx.coroutines.CompletableDeferred\n"
if imp not in src:
    anchor = "import kotlinx.coroutines.CancellationException\n"
    if anchor not in src:
        sys.exit("error: import anchor not found")
    src = src.replace(anchor, anchor + imp, 1)

old_caps = "    val supportEncryptedContent: Boolean = true\n)"
new_caps = ("    val supportEncryptedContent: Boolean = true,\n"
            "    val requiresStreaming: Boolean = false\n)")
if src.count(old_caps) != 1:
    sys.exit("error: ResponseProviderCapabilities not matched exactly once")
src = src.replace(old_caps, new_caps, 1)

old_else = "        else -> ResponseProviderCapabilities()"
new_else = ("        \"chatgpt.com\" -> ResponseProviderCapabilities(requiresStreaming = true)\n\n"
            "        else -> ResponseProviderCapabilities()")
if src.count(old_else) != 1:
    sys.exit("error: capabilities else-branch not matched exactly once")
src = src.replace(old_else, new_else, 1)

target.write_text(src)
print("spliced", target)
PY

grep -q 'private suspend fun generateTextOverStream' "$target" || fail "helper NOT added"
grep -q 'requiresStreaming = true' "$target" || fail "capability NOT set for chatgpt.com"
grep -q 'import kotlinx.coroutines.CompletableDeferred' "$target" || fail "import NOT added"
grep -q 'stream = false,' "$target" || fail "the JSON path was lost from generateText"

echo "patch applied:"
git -C "$root" --no-pager diff --stat
