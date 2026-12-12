# ai-stack-compat

Patched build of the app in this stack, published as a release. Nothing runs here but
GitHub Actions; there is no code of its own. One directory per upstream, holding that
upstream's patch, and that patch is the complete record of the modification.

| Upstream | Directory | Release tag | Why |
| --- | --- | --- | --- |
| [FlintWave/SearchMob](https://github.com/FlintWave/SearchMob) | `searchmob/` | `v*` | RikkaHub's SearXNG client needs `content`, SearchMob sends `snippet` |

A second line used to live here: patched builds of the Moxw Agent fork
(`wuyhong715/rikkahub-agent-pure` at its `-moxw` tags) carrying six bug fixes. It was
retired when work moved to mainline RikkaHub, which has none of the bugs those fixes
addressed. Its releases remain published as history.

```
.github/workflows/
  searchmob.yml        patched SearchMob APK, daily
  seed-keystore.yml    one-off: generates the shared signing key
searchmob/
  apply-compat.sh
```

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

One key signs the app. A certificate identifies a signer, not a package: Android only
compares an update's signature against the copy already installed, so the same key can sign
any number of different applications. Letting it leak compromises the update chain and
nothing else.

| Secret | Value |
| --- | --- |
| `SIGNING_KEYSTORE_B64` | `seed-keystore` output, base64 |
| `SIGNING_KEYSTORE_PASSWORD` | `android` |
| `SIGNING_KEY_ALIAS` | `androiddebugkey` |
| `SIGNING_KEY_PASSWORD` | `android` |

The workflow reads those four and nothing else. A later release installs over the previous
one only if both were signed with the same key.

## Licence

SearchMob is AGPL-3.0-or-later, and this repository is AGPL-3.0 for the same reason: what it
publishes is that source at the named tag plus the patch here. See [LICENSE](LICENSE). Every
APK is accompanied by the patch that produced it, which is the complete record of the
modification.
