#!/usr/bin/env bash
# Applies the compat patches to a MAINLINE rikkahub/rikkahub checkout.
#
# Currently a no-op by design: this is the vehicle. It only asserts that the
# checkout really is mainline — the fork lines (ExTV/rikkahub-agent,
# wuyhong715/rikkahub-agent-pure) differ in every marker checked below — so a
# wrong ref or a renamed marker file fails the build instead of shipping
# silently.
#
# Features land here later as anchored, asserted substitutions, one at a time.
# The contract every edit keeps: a substitution that silently stops matching
# must exit non-zero, because a released-but-unpatched APK reads as an
# upstream bug rather than as a patch that did not apply.
#
# Usage: apply-compat.sh [path-to-checkout]
set -euo pipefail

root="${1:-.}"
fail() { echo "::error::$*"; exit 1; }

[ -f "$root/app/build.gradle.kts" ] || fail "missing $root/app/build.gradle.kts"
[ -f "$root/ai/src/main/java/me/rerere/ai/agent/AgentLoop.kt" ] || fail "missing mainline AgentLoop"
[ -f "$root/app/src/main/java/me/rerere/rikkahub/RikkaHubApp.kt" ] || fail "missing mainline RikkaHubApp"

grep -q 'applicationId = "me.rerere.rikkahub"' "$root/app/build.gradle.kts" \
  || fail "not a mainline checkout: applicationId marker missing"
grep -q 'flavorDimensions += "distribution"' "$root/app/build.gradle.kts" \
  || fail "not a mainline checkout: github/play flavor dimension missing"

echo "patches applied: none (vehicle only; checkout asserted as mainline)"
git -C "$root" --no-pager diff --stat
