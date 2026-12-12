# AIStack

> **This repo is built with AI.** The patch scripts and Kotlin fragments here were
> authored by an AI assistant working with the operator, and every APK it
> produces is an AI application — an LLM client with a sub-agent delegation system.
> Nothing ships blind: each patch is asserted at build time, and every release is
> published alongside the exact script that made it.

A release factory, not an app — no code of its own. GitHub Actions patches two upstream
Android apps daily and publishes signed APKs as releases. One directory per upstream,
holding that upstream's patch, and that patch is the complete record of the
modification.

| Upstream | Directory | Release tag | Why |
| --- | --- | --- | --- |
| [rikkahub/rikkahub](https://github.com/rikkahub/rikkahub) | `rikkahub/` | `aistack/<upstream tag>-p<hash>` | mainline rikkahub with the sub-agent feature set; the design record is `rikkahub/SUBAGENTS.md` |
| [FlintWave/SearchMob](https://github.com/FlintWave/SearchMob) | `searchmob/` | `v*` | RikkaHub's SearXNG client needs `content`, SearchMob sends `snippet` |

A previous line patched the Moxw Agent fork (`wuyhong715/rikkahub-agent-pure` at its
`-moxw` tags) with six bug fixes. It was retired on 2026-12-12 when work moved to
mainline RikkaHub, which has none of the bugs those fixes addressed. Its releases
remain published as history.

The AIStack name also dates from 2026-12-12: earlier same-day builds shipped as
"RikkaHub Compat" (package `me.rerere.rikkahub.compat`). That package is a separate app
from the current one — once you've set up AIStack, the old Compat install can be
uninstalled.

```
.github/workflows/
  searchmob.yml        patched SearchMob APK, daily
  aistack.yml          patched mainline RikkaHub APK (AIStack), daily
searchmob/
  apply-compat.sh
rikkahub/
  apply-compat.sh      the asserted patch set (sub-agent, package, capture, label, UI)
  SUBAGENTS.md         the design record for what lands here
  V2-BACKLOG.md        agreed-but-not-built work
  patches/             Kotlin fragments the script splices in
```

---

## AIStack, the mainline line

The build is mainline [rikkahub/rikkahub](https://github.com/rikkahub/rikkahub) at the
newest semver release tag (`nightly`, mainline's own daily build, is excluded), with
`rikkahub/apply-compat.sh` applied. The result is **AIStack**: mainline rikkahub plus
the sub-agent feature set — a `dispatch_subagent` tool that runs jobs in fresh child
contexts with their own worker models, toolsets and return shapes; assistant-level
settings for all of it; and full request/response capture on failed provider calls.
Package: `dev.aistack` (the upstream code's namespace stays `me.rerere.rikkahub` —
only the install identity moves), launcher label **AIStack**.

Each feature lands as an anchored, asserted substitution: one that silently stops
matching must exit non-zero, because a released-but-unpatched APK reads as an upstream
bug rather than as a patch that did not apply.

The checkout is pinned to the **commit** the release tag points at, not the tag
itself — tags are mutable, and a deleted or force-pushed upstream tag would otherwise
leave a release whose corresponding source reference dangles. Every release also
attaches the **complete patched source tree** the APK was built from, so the AGPL
corresponding source travels with the binary no matter what upstream does to its
history.

Build steps follow mainline's own daily-build workflow: JetBrains JDK 21, pnpm 11 +
Node 22, the web-ui dependencies installed before Gradle, then
`assembleGithubRelease` — the `github` flavor; the `play` flavor is the maintainer's
Play AAB. Mainline builds no native code, so there is no ccache stage.

The upstream maintainer's google-services.json is not public. The workflow generates a
placeholder so the google-services / crashlytics Gradle plugins accept the build: it
names the right package and points Firebase at a project that does not exist, so
nothing uploads anywhere at build time or run time, and no mainline code is patched to
remove the dependency.

`aistack.yml` runs daily and on `workflow_dispatch`; a push does not trigger it. It
publishes the universal APK, this build's own R8 `mapping.txt`, `SHA256SUMS`, and the
patched source archive as a release tagged `aistack/<upstream tag>-p<8 hex>`, where
the hash covers the patch script and its fragments: a fixed patch is skipped forever,
an edited patch rebuilds, and an unpatched build is never mistaken for a patched one.

### Installing

The APK installs **alongside** the official RikkaHub app — different package, different
data, no uninstall needed. It is signed with this repository's key, not the
maintainer's. After the first build every later release installs over the last. If you
still carry one of the same-day "RikkaHub Compat" installs
(`me.rerere.rikkahub.compat`), that is a third, separate app: set AIStack up, then
uninstall it.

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
`FlintWave/SearchMob` at the pinned upstream commit, applies the patch, builds
`assembleDebug`, and publishes the APK, the patched source archive, and `SHA256SUMS` as a
release tagged the same way.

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
| `SIGNING_KEYSTORE_B64` | generated locally, base64 (below) |
| `SIGNING_KEYSTORE_PASSWORD` | `android` |
| `SIGNING_KEY_ALIAS` | `androiddebugkey` |
| `SIGNING_KEY_PASSWORD` | `android` |

Both workflows read those four and nothing else. A later release installs over the previous
one only if both were signed with the same key.

### Generating the keystore

Do it **locally**, never in CI. This repository is public: a key generated inside a
GitHub Actions run lands in the run's log and artifacts, which anyone can download —
GitHub masks *secrets*, not freshly generated output. On any machine with a JDK:

    keytool -genkeypair -v \
      -keystore release.keystore \
      -storetype PKCS12 \
      -alias androiddebugkey \
      -storepass android \
      -keypass android \
      -keyalg RSA -keysize 2048 -validity 10000 \
      -dname "CN=Android Debug,O=Android,C=US"

    base64 -w0 release.keystore    # <- the value for SIGNING_KEYSTORE_B64

Delete the local file once the secret is set. If a key was ever generated in a CI run
on this public repository, treat it as compromised: generate a fresh one, update the
secret, and reinstall the apps it signed.

### Rotating the key

Rotation is one reinstall of both apps, nothing more:

1. Generate a fresh keystore locally (the command above) and update
   `SIGNING_KEYSTORE_B64` in the repository secrets.
2. Run both workflows — the new releases are signed with the new key.
3. Uninstall and reinstall both apps (a new signature cannot update the old install).

The old key stops mattering the moment nothing installed trusts it: keep it only if
you also want the historical releases to keep installing over each other.

## Licence

SearchMob is AGPL-3.0-or-later, RikkaHub is AGPL-3.0, and this repository is AGPL-3.0 for
the same reason: what it publishes is that source at the named tag plus the patch here. See
[LICENSE](LICENSE). Every APK is accompanied by the patch that produced it, which is the
complete record of the modification.
