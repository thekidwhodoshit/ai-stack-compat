# ai-stack-compat

Patched builds of the apps in this stack, published as releases. Nothing runs here but
GitHub Actions; there is no code of its own. One directory per upstream, holding that
upstream's patch, and that patch is the complete record of the modification.

| Upstream | Directory | Release tag | Why |
| --- | --- | --- | --- |
| [rikkahub/rikkahub](https://github.com/rikkahub/rikkahub) | `rikkahub/` | `rikkahub/<upstream tag>-p<hash>` | mainline plus the sub-agent feature set; the design record is `rikkahub/SUBAGENTS.md` |
| [FlintWave/SearchMob](https://github.com/FlintWave/SearchMob) | `searchmob/` | `v*` | RikkaHub's SearXNG client needs `content`, SearchMob sends `snippet` |

A previous line patched the Moxw Agent fork (`wuyhong715/rikkahub-agent-pure` at its
`-moxw` tags) with six bug fixes. It was retired on 2026-12-12 when work moved to
mainline RikkaHub, which has none of the bugs those fixes addressed. Its releases remain
published as history.

```
.github/workflows/
  searchmob.yml        patched SearchMob APK, daily
  rikkahub.yml         patched mainline RikkaHub APK, daily
  seed-keystore.yml    one-off: generates the shared signing key
searchmob/
  apply-compat.sh
rikkahub/
  apply-compat.sh      vehicle: asserts mainline, applies no edits yet
  SUBAGENTS.md         the design record for what lands here
```

---

## RikkaHub, mainline line

The build is mainline [rikkahub/rikkahub](https://github.com/rikkahub/rikkahub) at the
newest semver release tag (`nightly`, mainline's own daily build, is excluded), with
`rikkahub/apply-compat.sh` applied. Today the script is the vehicle and applies **no
edits**: it only asserts the checkout really is mainline — the fork lines differ in every
marker it checks — so a wrong ref or a renamed file fails the build instead of shipping
silently. Each feature lands later as an anchored, asserted substitution: one that
silently stops matching must exit non-zero, because a released-but-unpatched APK reads as
an upstream bug rather than as a patch that did not apply.

Build steps follow mainline's own daily-build workflow: JetBrains JDK 21, pnpm 11 +
Node 22, the web-ui dependencies installed before Gradle, then
`assembleGithubRelease` — the `github` flavor; the `play` flavor is the maintainer's
Play AAB. Mainline builds no native code, so there is no ccache stage.

The upstream maintainer's google-services.json is not public. The workflow generates a
placeholder so the google-services / crashlytics Gradle plugins accept the build: it
names the right package and points Firebase at a project that does not exist, so nothing
uploads anywhere at build time or run time, and no mainline code is patched to remove the
dependency.

`rikkahub.yml` runs daily and on `workflow_dispatch`; a push does not trigger it. It
publishes the universal APK, this build's own R8 `mapping.txt`, and `SHA256SUMS` as a
release tagged `rikkahub/<upstream tag>-p<8 hex>`, where the hash covers the patch script
and its fragments: a fixed patch is skipped forever, an edited patch rebuilds, and an
unpatched build is never mistaken for a patched one.

### Installing

Uninstall the official RikkaHub app once. This APK is signed with this repository's key,
not the maintainer's, so Android will not replace the installed copy in place. After the
first build every later release installs over the last.

### Caveat

The upstream repository moves daily. The patch is asserted at build time, so a change
that breaks it fails the job instead of shipping an unpatched APK — but a failure here
means the patch needs rewriting against the new tag, not that the build is broken.

---

## SearchMob

RikkaHub's SearXNG provider requests `<base>/search?q=<q>&format=json` and parses exactly
`{"results":[{"url","title","content"}]}`. SearchMob serves JSON at `/api/search` with
`{"title","url","snippet","engine","publishedMillis"}`.

| Gap | Fix |
| --- | --- |
| path | none - point RikkaHub's URL at `http://127.0.0.1:8787/api` |
| `content` vs `snippet` | the patch in `searchmob/apply-compat.sh` |

The patch belongs in the APK and not in RikkaHub: rebuilding RikkaHub produces an APK with a
different signature, which Android refuses to install over the official app.

`searchmob.yml` runs daily, resolves the newest upstream release tag, and exits immediately
if this repo already has a release for that tag. Otherwise it checks out
`FlintWave/SearchMob` at the tag, applies the patch, builds `assembleDebug`, and publishes
the APK plus `SHA256SUMS` as a release tagged the same way.

The patch is asserted, not assumed. `apply-compat.sh` exits non-zero if either substitution
stops matching, because a silent miss would ship an unpatched APK that fails later with
`Field 'content' is required` and reads like a SearchMob bug.

---

## Keys

One key signs both apps. A certificate identifies a signer, not a package: Android only
compares an update's signature against the copy already installed, so the same key can sign
any number of different applications. Letting one leak compromises both update chains and
nothing else.

| Secret | Value |
| --- | --- |
| `SIGNING_KEYSTORE_B64` | `seed-keystore` output, base64 |
| `SIGNING_KEYSTORE_PASSWORD` | `android` |
| `SIGNING_KEY_ALIAS` | `androiddebugkey` |
| `SIGNING_KEY_PASSWORD` | `android` |

Both workflows read those four and nothing else. A later release installs over the previous
one only if both were signed with the same key.

## Licence

SearchMob is AGPL-3.0-or-later, RikkaHub is AGPL-3.0, and this repository is AGPL-3.0 for
the same reason: what it publishes is that source at the named tag plus the patch here. See
[LICENSE](LICENSE). Every APK is accompanied by the patch that produced it, which is the
complete record of the modification.
