# searchmob-compat

Builds a patched **SearchMob** APK that RikkaHub's SearXNG search provider can read, and publishes it as a release. Nothing runs here but GitHub Actions; there is no code of its own.

## Why

RikkaHub's SearXNG client requests `<base>/search?q=<q>&format=json` and parses exactly `{"results":[{"url","title","content"}]}`. SearchMob serves JSON at `/api/search` with `{"title","url","snippet","engine","publishedMillis"}`.

Two gaps, one of which needs no code at all:

| Gap | Fix |
| --- | --- |
| path | none - point RikkaHub's URL at `http://127.0.0.1:8787/api` |
| `content` vs `snippet` | the patch in `scripts/apply-compat.sh` |

The patch belongs in the APK and not in RikkaHub: rebuilding RikkaHub produces an APK with a different signature, which Android refuses to install over the official app.

## How

`build.yml` runs daily, resolves the newest upstream release tag, and exits immediately if this repo already has a release for that tag. Otherwise it checks out `FlintWave/SearchMob` at the tag, applies the patch, builds `assembleDebug`, and publishes the APK plus `SHA256SUMS` as a release tagged the same way.

The patch is asserted, not assumed. `apply-compat.sh` exits non-zero if either substitution stops matching, because a silent miss would ship an unpatched APK that fails later with `Field 'content' is required` and reads like a SearchMob bug.

## Installing

1. Uninstall the upstream SearchMob once - different signer, so Android will not replace it in place.
2. Download the APK from Releases. This is a private repo, so the browser must be signed in.
3. RikkaHub -> Search Service -> SearXNG -> URL `http://127.0.0.1:8787/api`.

A later release installs over the previous one only if both were signed with the same key, which is what the `DEBUG_KEYSTORE_B64` secret is for. Run the `seed-keystore` workflow once to generate it, then paste the printed base64 into that secret.

## Caveats

- Debug build: `assembleDebug`, so no shrinking. Larger and slower than upstream's release APK, which is fine for a loopback endpoint.
- SearchMob's own rule stands: it never scrapes Google.
- The same change is worth sending upstream; if it lands, this repo retires itself.

## Licence

SearchMob is AGPL-3.0-or-later. The APK published here is that source at the named tag plus `scripts/apply-compat.sh`, which is a complete record of the modification.
