#!/usr/bin/env bash
# Applies the RikkaHub patches to a rikkahub-agent-pure checkout.
#
# 1. Codex streaming. The Codex backend refuses a non-streaming Responses call with 400
#    "Stream must be set to true", and every one-shot request in the app - OCR, titles,
#    suggestions, translation, memory extraction - goes through generateText. The patch
#    issues that call as a stream and hands the terminal response.completed object to the
#    parser the JSON path already uses.
#
# 2. Imported-database guard. A database from upstream 3.x can be stamped at a version
#    the fork also uses while having none of the fork's tables, so Room's 34->35
#    auto-migration runs ALTER TABLE `missions` on a table that was never there and the
#    restore dies with "no such table: missions".
#
# 3. Unknown provider types. Upstream 3.x serialises its ChatGPT OAuth provider as
#    "chatgpt"; this fork's sealed ProviderSetting has "codex" and none of the others, so
#    one such entry aborts the whole settings decode and every other provider with it.
#
# 4. File URIs from another package. settings.json carries absolute
#    file:///data/user/0/<package>/files/... values; the uploads are moved into this
#    package's filesDir but the text still names the old one, so the avatar or wallpaper
#    reads as blank. The remap is a no-op when no such string is present.
#
# 5. The reconciler's own two faults, found in a bug report. It creates the fork-only
#    tables and stamps the file, but then runs backfill indices against upstream tables by
#    name - `CREATE INDEX IF NOT EXISTS ... ON `MemoryEntity``, where IF NOT EXISTS guards
#    the index and not the table. A backup with no MemoryEntity table throws there, the
#    transaction rolls back the fork tables it had just created, and Room then hits
#    "no such table: missions" exactly as before. So: create MemoryEntity when it is
#    missing, and let one absent table stop only its own index.
#
# 6. A composer with no line break. `TextInputRow` forced TextFieldLineLimits.SingleLine
#    whenever the bar was collapsed, and the IME turns a single-line field's Enter into
#    Done; the full-screen editor passed no lineLimits at all, and the state-based
#    TextField defaults to SingleLine, so it could never take a newline either. With
#    send-on-enter off, the field is now always multi-line and `onKeyboardAction` is
#    already null, so Enter inserts a newline instead of being swallowed.
#
# Each edit is asserted. A substitution that silently stops matching would build an
# unpatched APK that fails at run time - at OCR, at restore, or with a blank avatar -
# which reads like an upstream bug rather than a patch that did not apply.
#
# Usage: apply-compat.sh [path-to-checkout]
set -euo pipefail

root="${1:-.}"
here="$(cd "$(dirname "$0")" && pwd)"
io="$root/ai/src/main/java/me/rerere/ai/provider/providers/openai/ResponseAPI.kt"
reconciler="$root/app/src/main/java/me/rerere/rikkahub/data/db/ImportedDatabaseReconciler.kt"
migrator="$root/app/src/main/java/me/rerere/rikkahub/data/datastore/migration/SettingsJsonMigrator.kt"
backup="$root/app/src/main/java/me/rerere/rikkahub/data/sync/BackupManager.kt"
input="$root/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ChatInput.kt"
fragment="$here/patches/generate-text-over-stream.kt"

fail() { echo "::error::$*"; exit 1; }

[ -f "$io" ] || fail "missing $io"
[ -f "$reconciler" ] || fail "missing $reconciler"
[ -f "$migrator" ] || fail "missing $migrator"
[ -f "$backup" ] || fail "missing $backup"
[ -f "$input" ] || fail "missing $input"
[ -f "$fragment" ] || fail "missing $fragment"

python3 - "$io" "$fragment" <<'PY'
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

grep -q 'private suspend fun generateTextOverStream' "$io" || fail "helper NOT added"
grep -q 'requiresStreaming = true' "$io" || fail "capability NOT set for chatgpt.com"
grep -q 'import kotlinx.coroutines.CompletableDeferred' "$io" || fail "import NOT added"
grep -q 'stream = false,' "$io" || fail "the JSON path was lost from generateText"

python3 - "$reconciler" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

# The guard: a file stamped at a version where `missions` should exist but doesn't is not a
# fork database, whatever its user_version says.
old = """                val alreadyCurrent = MODERN_COLUMN_SENTINELS.all {
                    hasColumn(db, "ConversationEntity", it)
                }"""
new = """                // A database from upstream 3.x can carry a version number the fork also
                // uses and still have none of the fork's tables: v32 introduced `missions`,
                // so a file at or above that version without the table is not a fork
                // database whatever its stamp says. Treat it as an import - create the
                // fork tables and skip the chain - instead of letting Room's 34->35
                // auto-migration ALTER a table that was never there.
                val missingForkTables = version >= 32 && !tableExists(db, "missions")
                val alreadyCurrent = missingForkTables || MODERN_COLUMN_SENTINELS.all {
                    hasColumn(db, "ConversationEntity", it)
                }"""

if src.count(old) != 1:
    sys.exit("error: alreadyCurrent block not matched exactly once")
src = src.replace(old, new, 1)

# The table itself. Room's DDL for MemoryEntity, copied from the entity: id is
# autoGenerate, so INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL.
old_const = "    private const val SHELL_COMPATIBILITY_MODE_DDL ="
new_const = """    /**
     * `MemoryEntity` is an upstream table, so [FORK_ONLY_DDL] never creates it - and a backup
     * taken from a build that keeps its memories elsewhere has no such table at all. The
     * backfill index below names it, and `CREATE INDEX IF NOT EXISTS` only guards the index,
     * not the table, so the statement threw "no such table: main.MemoryEntity" and rolled back
     * the transaction that had just created every fork table.
     *
     * Byte-for-byte Room's DDL for [me.rerere.rikkahub.data.db.entity.MemoryEntity].
     */
    private const val MEMORY_TABLE_DDL =
        "CREATE TABLE IF NOT EXISTS `MemoryEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, `assistant_id` TEXT NOT NULL, `content` TEXT NOT NULL, `kind` TEXT NOT NULL DEFAULT 'note', `created_at` INTEGER NOT NULL DEFAULT 0, `valid_to` INTEGER, `embedding` BLOB, `embedding_model` TEXT)"

    private const val SHELL_COMPATIBILITY_MODE_DDL ="""

if src.count(old_const) != 1:
    sys.exit("error: SHELL_COMPATIBILITY_MODE_DDL declaration not matched exactly once")
src = src.replace(old_const, new_const, 1)

# Create it before the indices, and let one absent table stop only its own index.
old_run = """                        FORK_ONLY_DDL.forEach(db::execSQL)
                        BACKFILL_INDEX_DDL.forEach(db::execSQL)"""
new_run = """                        FORK_ONLY_DDL.forEach(db::execSQL)
                        db.execSQL(MEMORY_TABLE_DDL)
                        // One absent table must not undo the rest. `IF NOT EXISTS` protects the
                        // index, not the table it names, so each statement stands alone.
                        BACKFILL_INDEX_DDL.forEach { ddl ->
                            runCatching { db.execSQL(ddl) }
                                .onFailure { Log.w(TAG, "reconcile: skipped index: ${it.message}") }
                        }"""

if src.count(old_run) != 1:
    sys.exit("error: FORK_ONLY_DDL/BACKFILL_INDEX_DDL pair not matched exactly once")
src = src.replace(old_run, new_run, 1)

path.write_text(src)
print("guarded", path)
PY

grep -q 'missingForkTables' "$reconciler" || fail "missions guard NOT applied"
grep -q 'MEMORY_TABLE_DDL =' "$reconciler" || fail "MemoryEntity DDL NOT added"
grep -q 'skipped index' "$reconciler" || fail "backfill indices NOT made tolerant"

python3 - "$migrator" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

old = "            JsonInstant.encodeToString(JsonObject(root))"
new = """            // V6: drop provider entries this build cannot deserialize. Upstream 3.x
            // serialises its ChatGPT OAuth provider as type "chatgpt", which is not in this
            // fork's sealed ProviderSetting hierarchy, so one unknown entry aborts the whole
            // decode with a SerializationException and takes every other provider with it.
            // The OAuth tokens are not in this file - they live in the credential store - so
            // a dropped entry costs one re-login and nothing else.
            root["providers"]?.let { element ->
                val providers = element as? JsonArray
                if (providers != null) {
                    val known = setOf(
                        "openai", "google", "claude", "codex", "grok",
                        "gemini_oauth", "aicore", "local_litert", "local_llamacpp",
                    )
                    val kept = providers.filter { provider ->
                        val type = (provider as? JsonObject)?.get("type")?.toString()?.trim('"')
                        type == null || type in known
                    }
                    if (kept.size != providers.size) {
                        Log.w(TAG, "migrate: dropped ${providers.size - kept.size} provider(s) of a type this build does not know")
                    }
                    root["providers"] = JsonArray(kept)
                }
            }

            JsonInstant.encodeToString(JsonObject(root))"""

if src.count(old) != 1:
    sys.exit("error: migrator encode line not matched exactly once")

path.write_text(src.replace(old, new, 1))
print("migrated", path)
PY

grep -q 'V6: drop provider entries' "$migrator" || fail "provider filter NOT applied"

python3 - "$backup" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

old = "                        val settings = json.decodeFromString<Settings>(SettingsJsonMigrator.migrate(settingsFile.readText()))"
new = """                        // A backup taken in another package stores absolute file:// URIs that
                        // name the old app's files directory. The uploads themselves are moved
                        // into this package's filesDir, so the text is the only thing still
                        // pointing elsewhere, and an avatar it names renders blank.
                        val migrated = remapFileUris(
                            SettingsJsonMigrator.migrate(settingsFile.readText()),
                            context.filesDir.absolutePath,
                        )
                        val settings = json.decodeFromString<Settings>(migrated)"""

old_fn = "    private fun addFile(zip: ZipOutputStream, file: File, name: String) {"
new_fn = """    /**
     * Repoints `file:///data/user/0/<package>/files/...` - and the `/data/data/` alias - at
     * this package's files directory. A no-op when the settings carry no such URI, so it
     * cannot damage a restore taken in this package.
     */
    private fun remapFileUris(settingsJson: String, filesDir: String): String {
        val pattern = Regex(\"\"\"file:///data/(?:user/0|data)/[^/\"\\\\s]+/files/\"\"\")
        return settingsJson.replace(pattern, "file://" + filesDir.trimEnd('/') + "/")
    }

    private fun addFile(zip: ZipOutputStream, file: File, name: String) {"""

if src.count(old) != 1:
    sys.exit("error: settings decode line not matched exactly once")
if src.count(old_fn) != 1:
    sys.exit("error: addFile declaration not matched exactly once")

src = src.replace(old, new, 1).replace(old_fn, new_fn, 1)
path.write_text(src)
print("remapped", path)
PY

grep -q 'remapFileUris' "$backup" || fail "file URI remap NOT applied"
grep -q 'file://" + filesDir' "$backup" || fail "file URI remap builds a literal, not a path"

python3 - "$input" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

# A single-line field turns the IME's Enter into Done and swallows the newline. With
# send-on-enter off `onKeyboardAction` is already null, so multi-line is all that is
# missing; the pill still renders one line until the text wraps.
old = "            lineLimits = if (singleLine) {"
new = "            lineLimits = if (singleLine && settings.displaySetting.sendOnEnter) {"

if src.count(old) != 1:
    sys.exit("error: lineLimits branch not matched exactly once")
src = src.replace(old, new, 1)

# The full-screen editor passed no lineLimits at all, and the state-based TextField
# defaults to TextFieldLineLimits.SingleLine - it could never take a newline.
old_editor = """                        shape = RoundedCornerShape(32.dp),
                        placeholder = {"""
new_editor = """                        shape = RoundedCornerShape(32.dp),
                        lineLimits = TextFieldLineLimits.MultiLine(),
                        placeholder = {"""

if src.count(old_editor) != 1:
    sys.exit("error: full-screen editor TextField not matched exactly once")
src = src.replace(old_editor, new_editor, 1)

path.write_text(src)
print("multilined", path)
PY

grep -q 'singleLine && settings.displaySetting.sendOnEnter' "$input" || fail "lineLimits still single-line with send-on-enter off"
grep -q 'lineLimits = TextFieldLineLimits.MultiLine(),' "$input" || fail "full-screen editor NOT made multi-line"
if grep -q 'lineLimits = if (singleLine) {' "$input"; then fail "old lineLimits branch still present"; fi

echo "patches applied:"
git -C "$root" --no-pager diff --stat
