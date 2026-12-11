# ai-stack-compat

Patched builds of the apps in this stack, published as releases. Nothing runs here but
GitHub Actions; there is no code of its own. Each directory holds one upstream's patch, and
that patch is the complete record of the modification.

| Upstream | Patch | Release tag | Why |
| --- | --- | --- | --- |
| [FlintWave/SearchMob](https://github.com/FlintWave/SearchMob) | `scripts/apply-compat.sh` | `v*` | RikkaHub's SearXNG client needs `content`, SearchMob sends `snippet` |
| [wuyhong715/rikkahub-agent-pure](https://github.com/wuyhong715/rikkahub-agent-pure) | `rikkahub/apply-compat.sh` | `rikkahub/<upstream tag>` | Codex refuses a non-streaming call; three restore faults |

Two projects share one release namespace, so the tag names which upstream it came from.
SearchMob's tags predate that and stay as they are; its workflow only ever looks for its own
tag shape. Each workflow has its own concurrency group so the two daily crons do not queue
behind each other.

---

## SearchMob

RikkaHub's SearXNG provider requests `<base>/search?q=<q>&format=json` and parses exactly
`{"results":[{"url","title","content"}]}`. SearchMob serves JSON at `/api/search` with
`{"title","url","snippet","engine","publishedMillis"}`.

| Gap | Fix |
| --- | --- |
| path | none - point RikkaHub's URL at `http://127.0.0.1:8787/api` |
| `content` vs `snippet` | the patch in `scripts/apply-compat.sh` |

The patch belongs in the APK and not in RikkaHub: rebuilding RikkaHub produces an APK with a
different signature, which Android refuses to install over the official app.

`build.yml` runs daily, resolves the newest upstream release tag, and exits immediately if
this repo already has a release for that tag. Otherwise it checks out `FlintWave/SearchMob`
at the tag, applies the patch, builds `assembleDebug`, and publishes the APK plus
`SHA256SUMS` as a release tagged the same way.

The patch is asserted, not assumed. `apply-compat.sh` exits non-zero if either substitution
stops matching, because a silent miss would ship an unpatched APK that fails later with
`Field 'content' is required` and reads like a SearchMob bug.

---

## RikkaHub Agent, Moxw line

The build is `wuyhong715/rikkahub-agent-pure` at the newest `-moxw` tag, package
`com.moxw.agent`. Four edits, each asserted by `rikkahub/apply-compat.sh`.

**1. `generateText` streams.** Every one-shot request goes through it - OCR, titles,
suggestions, translation, memory extraction. `ResponseAPI.generateText` puts `"stream": false`
in the body, and the Codex backend answers `400 {"detail":"Stream must be set to true"}`. For
the `chatgpt.com` host only, the request is issued as a stream and the terminal
`response.completed` object is handed to `parseResponseOutput`, the parser the JSON path
already uses. `streamText` and every other host are untouched.

The damage was never the error. `OcrTransformer` catches the failure and returns a string, so
an image sent to a text-only chat model arrived as `[ERROR, OCR failed: ...]` inside the
`image_file_ocr` tag - a sentence about a picture the model never saw.

**2. A restored database without `missions`.** `ImportedDatabaseReconciler` already creates the
fork-only tables and already guards every `ALTER` with `tableExists`. What it misses is a file
from upstream 3.x stamped at a version the fork also uses, where the fork expects `missions` to
exist and it never did: the reconciler reads it as a fork database, Room runs the 34->35
auto-migration, and the restore dies with `no such table: missions`. A file at version 32 or
above without that table is now treated as an import.

**3. A provider type this build cannot decode.** Upstream 3.x serialises its ChatGPT OAuth
provider as `"type": "chatgpt"`; this fork's sealed `ProviderSetting` has `codex` and none of
the others. One such entry aborts the whole decode and takes every other provider with it, so
the migrator now drops entries of an unknown type and logs the count. The tokens are not in
that file - they live in the credential store - so a dropped entry costs one re-login.

**4. File URIs from another package.** The restore moves uploads into this package's
`filesDir`, but `settings.json` still names the old one as an absolute
`file:///data/user/0/<package>/files/...`, so an avatar or wallpaper it points at renders
blank. The text is repointed before decode. The substitution is a no-op when no such URI is
present, so it cannot damage a restore taken in this package.

### First run

The workflow runs on a schedule and on `workflow_dispatch`; a push does not trigger it. Add
`ANDROID_KEYSTORE_B64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` and
`ANDROID_KEY_PASSWORD`, then run it by hand once. That first run is also the first compile of
the patched source: a failure in the patch step is a substitution that stopped matching, and
a failure in the Gradle step is the patch itself.

### Installing

Uninstall the upstream app once. This APK is signed with this repository's key, not the
maintainer's, so Android will not replace the installed copy in place. After the first build
every later release installs over the last.

### Caveat

The upstream repository moves daily. The patch is asserted at build time, so a change that
breaks it fails the job instead of shipping an unpatched APK - but a failure here means the
patch needs rewriting against the new tag, not that the build is broken.

---

## Installing anything from here

This is a private repository, so the browser must be signed in to fetch a release.

A later release installs over the previous one only if both were signed with the same key.
SearchMob uses `DEBUG_KEYSTORE_B64`; RikkaHub uses the `ANDROID_KEYSTORE_*` secrets. Run the
`seed-keystore` workflow once to generate a key and paste the printed base64 into the secret.

## Licence

SearchMob is AGPL-3.0-or-later, RikkaHub and its forks are AGPL-3.0. Every APK published
here is that source at the named tag plus the patch script in this repository, which is a
complete record of the modification.
