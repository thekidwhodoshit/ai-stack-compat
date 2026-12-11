# ai-stack-compat

Patched builds of the apps in this stack, published as releases. Nothing runs here but
GitHub Actions; there is no code of its own. Each directory holds one upstream's patch, and
that patch is the complete record of the modification.

| Upstream | Patch | Release tag | Why |
| --- | --- | --- | --- |
| [FlintWave/SearchMob](https://github.com/FlintWave/SearchMob) | `scripts/apply-compat.sh` | `v*` | RikkaHub's SearXNG client needs `content`, SearchMob sends `snippet` |
| [wuyhong715/rikkahub-agent-pure](https://github.com/wuyhong715/rikkahub-agent-pure) | `rikkahub/apply-compat.sh` | `rikkahub/<upstream tag>` | the Codex backend refuses a non-streaming Responses call |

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

### Why

`generateText` is the non-streaming call, and everything one-shot goes through it: the OCR
transformer, titles, suggestions, translation, memory extraction. `ResponseAPI.generateText`
puts `"stream": false` in the body, and the Codex backend behind the ChatGPT OAuth provider
answers `400 {"detail":"Stream must be set to true"}`.

The damage is not the error. `OcrTransformer` catches the failure and returns a string, so an
image sent to a text-only chat model arrives as `[ERROR, OCR failed: ...]` inside the
`image_file_ocr` tag - a sentence about a picture the model never saw.

### What the patch does

For the `chatgpt.com` host only, `generateText` issues the same request with `stream = true`,
ignores the deltas, and hands the terminal `response.completed` object to
`parseResponseOutput` - the function the JSON path already uses. One result shape either way.
No other Responses provider changes behaviour, and `streamText` is untouched.

That means the OCR slot can hold a Codex model while the chat model stays text-only, and a
screenshot sent in a DeepSeek chat is described by the Codex model and returned as text.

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
