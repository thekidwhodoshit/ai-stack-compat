# rikkahub-moxw

- run: 48822692595, attempt 1
- at: 2026-12-11T16:33:32Z
- upstream tag: v0.8.4-moxw
- result: success

## resolve

```
upstream tag: v0.8.4-moxw
patch id:    p4ad8bd16
release tag: rikkahub/v0.8.4-moxw-p4ad8bd16
```

## patch

```
spliced upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/ResponseAPI.kt
guarded upstream/app/src/main/java/me/rerere/rikkahub/data/db/ImportedDatabaseReconciler.kt
migrated upstream/app/src/main/java/me/rerere/rikkahub/data/datastore/migration/SettingsJsonMigrator.kt
remapped upstream/app/src/main/java/me/rerere/rikkahub/data/sync/BackupManager.kt
patches applied:
 .../ai/provider/providers/openai/ResponseAPI.kt    | 135 ++++++++++++++++++++-
 .../datastore/migration/SettingsJsonMigrator.kt    |  24 ++++
 .../rikkahub/data/db/ImportedDatabaseReconciler.kt |  29 ++++-
 .../me/rerere/rikkahub/data/sync/BackupManager.kt  |  20 ++-
 4 files changed, 204 insertions(+), 4 deletions(-)
```

## ccache

```
ccache version 4.12.3
```

## lockfile

```
bun.lock missing -> generating from the pnpm pins
bun install v1.4.5 (a7733435c)
[580.47ms] migrated lockfile from pnpm-lock.yaml
Saved lockfile

Checked 622 installs across 715 packages (no changes) [593.00ms]
```

## signing

```
signing key restored
```

## assemble

```
[2mbuild/client/[22m[2massets/[22m[36mdracula-BzJJZx-M.js                       [39m[1m[2m   21.07 kB[22m[1m[22m[2m │ gzip:   4.00 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mdracula-soft-BXkSAIEj.js                  [39m[1m[2m   21.08 kB[22m[1m[22m[2m │ gzip:   4.04 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mtwig-DNn4PbVi.js                          [39m[1m[2m   21.36 kB[22m[1m[22m[2m │ gzip:   3.87 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mwit-5i3qLPDT.js                           [39m[1m[2m   21.47 kB[22m[1m[22m[2m │ gzip:   2.89 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mrose-pine-qdsjHGoJ.js                     [39m[1m[2m   21.74 kB[22m[1m[22m[2m │ gzip:   3.87 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mrose-pine-moon-D4_iv3hh.js                [39m[1m[2m   21.75 kB[22m[1m[22m[2m │ gzip:   3.89 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mrose-pine-dawn-DHQR4-dF.js                [39m[1m[2m   21.75 kB[22m[1m[22m[2m │ gzip:   3.89 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mnim-CVrawwO9.js                           [39m[1m[2m   22.46 kB[22m[1m[22m[2m │ gzip:   3.16 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcommon-lisp-Cg-RD9OK.js                   [39m[1m[2m   22.58 kB[22m[1m[22m[2m │ gzip:   6.06 kB[22m
[2mbuild/client/[22m[2massets/[22m[36msurrealql-Bq5Q-fJD.js                     [39m[1m[2m   22.58 kB[22m[1m[22m[2m │ gzip:   4.32 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mgruvbox-dark-hard-CFHQjOhq.js             [39m[1m[2m   22.63 kB[22m[1m[22m[2m │ gzip:   4.18 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mgruvbox-dark-soft-CVdnzihN.js             [39m[1m[2m   22.63 kB[22m[1m[22m[2m │ gzip:   4.17 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mgruvbox-light-hard-CH1njM8p.js            [39m[1m[2m   22.64 kB[22m[1m[22m[2m │ gzip:   4.18 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mgruvbox-light-soft-hJgmCMqR.js            [39m[1m[2m   22.64 kB[22m[1m[22m[2m │ gzip:   4.18 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mgruvbox-dark-medium-GsRaNv29.js           [39m[1m[2m   22.64 kB[22m[1m[22m[2m │ gzip:   4.18 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mgruvbox-light-medium-DRw_LuNl.js          [39m[1m[2m   22.64 kB[22m[1m[22m[2m │ gzip:   4.18 kB[22m
[2mbuild/client/[22m[2massets/[22m[36msql-BLtJtn59.js                           [39m[1m[2m   23.41 kB[22m[1m[22m[2m │ gzip:   7.40 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcadence-Bv_4Rxtq.js                       [39m[1m[2m   23.67 kB[22m[1m[22m[2m │ gzip:   3.67 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mastro-CbQHKStN.js                         [39m[1m[2m   24.01 kB[22m[1m[22m[2m │ gzip:   7.54 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mtypespec-BGHnOYBU.js                      [39m[1m[2m   24.02 kB[22m[1m[22m[2m │ gzip:   2.59 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mapl-dKokRX4l.js                           [39m[1m[2m   24.04 kB[22m[1m[22m[2m │ gzip:   4.20 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mtempl-P3uqSqPl.js                         [39m[1m[2m   24.06 kB[22m[1m[22m[2m │ gzip:   5.40 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mvhdl-CeAyd5Ju.js                          [39m[1m[2m   24.26 kB[22m[1m[22m[2m │ gzip:   3.87 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mangular-html-CU67Zn6k.js                  [39m[1m[2m   24.29 kB[22m[1m[22m[2m │ gzip:   4.01 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mvue-DN_0RTcg.js                           [39m[1m[2m   24.48 kB[22m[1m[22m[2m │ gzip:   2.97 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mpurescript-CklMAg4u.js                    [39m[1m[2m   24.69 kB[22m[1m[22m[2m │ gzip:   3.25 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mone-light-C3Wv6jpd.js                     [39m[1m[2m   25.30 kB[22m[1m[22m[2m │ gzip:   3.67 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mfsharp-CXgrBDvD.js                        [39m[1m[2m   25.31 kB[22m[1m[22m[2m │ gzip:   4.13 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mmarko-CnJfTvn9.js                         [39m[1m[2m   25.48 kB[22m[1m[22m[2m │ gzip:   3.59 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mc3-eo99z4R2.js                            [39m[1m[2m   25.63 kB[22m[1m[22m[2m │ gzip:   3.87 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mnight-owl-light-CMTm3GFP.js               [39m[1m[2m   25.90 kB[22m[1m[22m[2m │ gzip:   4.26 kB[22m
[2mbuild/client/[22m[2massets/[22m[36msystem-verilog-CnnmHF94.js                [39m[1m[2m   26.20 kB[22m[1m[22m[2m │ gzip:   4.85 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mnord-Ddv68eIx.js                          [39m[1m[2m   26.72 kB[22m[1m[22m[2m │ gzip:   4.40 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcodeql-DsOJ9woJ.js                        [39m[1m[2m   26.88 kB[22m[1m[22m[2m │ gzip:   3.79 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mscss-OYdSNvt2.js                          [39m[1m[2m   27.20 kB[22m[1m[22m[2m │ gzip:   4.20 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mjava-CylS5w8V.js                          [39m[1m[2m   27.22 kB[22m[1m[22m[2m │ gzip:   4.26 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcoffee-Ch7k5sss.js                        [39m[1m[2m   27.42 kB[22m[1m[22m[2m │ gzip:   6.35 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mrazor-Uh8Bk_45.js                         [39m[1m[2m   27.51 kB[22m[1m[22m[2m │ gzip:   3.57 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mscala-C151Ov-r.js                         [39m[1m[2m   28.88 kB[22m[1m[22m[2m │ gzip:   3.94 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mnight-owl-C39BiMTA.js                     [39m[1m[2m   28.91 kB[22m[1m[22m[2m │ gzip:   5.16 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcrystal-tKQVLTB8.js                       [39m[1m[2m   29.39 kB[22m[1m[22m[2m │ gzip:   4.44 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mmermaid-mWjccvbQ.js                       [39m[1m[2m   29.51 kB[22m[1m[22m[2m │ gzip:   3.66 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mapplescript-Co6uUVPk.js                   [39m[1m[2m   29.57 kB[22m[1m[22m[2m │ gzip:   5.93 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mjulia-CxzCAyBv.js                         [39m[1m[2m   31.07 kB[22m[1m[22m[2m │ gzip:   4.33 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mstylus-BEDo0Tqx.js                        [39m[1m[2m   31.07 kB[22m[1m[22m[2m │ gzip:   7.99 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mpoimandres-CS3Unz2-.js                    [39m[1m[2m   33.49 kB[22m[1m[22m[2m │ gzip:   5.50 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mone-dark-pro-DVMEJ2y_.js                  [39m[1m[2m   33.79 kB[22m[1m[22m[2m │ gzip:   5.52 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mbsl-BO_Y6i37.js                           [39m[1m[2m   33.87 kB[22m[1m[22m[2m │ gzip:   8.35 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mhaxe-CzTSHFRz.js                          [39m[1m[2m   35.16 kB[22m[1m[22m[2m │ gzip:   5.91 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mnginx-BpAMiNFr.js                         [39m[1m[2m   35.37 kB[22m[1m[22m[2m │ gzip:   4.43 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mhouston-DnULxvSX.js                       [39m[1m[2m   35.42 kB[22m[1m[22m[2m │ gzip:   5.78 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mtokyo-night-hegEt444.js                   [39m[1m[2m   35.67 kB[22m[1m[22m[2m │ gzip:   6.24 kB[22m
[2mbuild/client/[22m[2massets/[22m[36merlang-DsQrWhSR.js                        [39m[1m[2m   37.48 kB[22m[1m[22m[2m │ gzip:   4.40 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcobol-nwyudZeR.js                         [39m[1m[2m   39.15 kB[22m[1m[22m[2m │ gzip:  10.87 kB[22m
[2mbuild/client/[22m[2massets/[22m[36masm-D_Q5rh1f.js                           [39m[1m[2m   40.72 kB[22m[1m[22m[2m │ gzip:   8.21 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mshellscript-Yzrsuije.js                   [39m[1m[2m   41.48 kB[22m[1m[22m[2m │ gzip:   6.09 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mhaskell-Df6bDoY_.js                       [39m[1m[2m   41.49 kB[22m[1m[22m[2m │ gzip:   6.44 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mperl-C0TMdlhV.js                          [39m[1m[2m   43.16 kB[22m[1m[22m[2m │ gzip:   4.67 kB[22m
[2mbuild/client/[22m[2massets/[22m[36md-85-TOEBH.js                             [39m[1m[2m   43.80 kB[22m[1m[22m[2m │ gzip:   8.47 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mruby-Dw2BHqvy.js                          [39m[1m[2m   45.95 kB[22m[1m[22m[2m │ gzip:   5.68 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mgo-CxLEBnE3.js                            [39m[1m[2m   46.81 kB[22m[1m[22m[2m │ gzip:   5.18 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mapex-D8_7TLub.js                          [39m[1m[2m   46.99 kB[22m[1m[22m[2m │ gzip:   6.77 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcatppuccin-mocha-D87Tk5Gz.js              [39m[1m[2m   47.26 kB[22m[1m[22m[2m │ gzip:   8.00 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcatppuccin-latte-C9dUb6Cb.js              [39m[1m[2m   47.26 kB[22m[1m[22m[2m │ gzip:   8.00 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcatppuccin-frappe-DFWUc33u.js             [39m[1m[2m   47.26 kB[22m[1m[22m[2m │ gzip:   8.02 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcatppuccin-macchiato-DQyhUUbL.js          [39m[1m[2m   47.26 kB[22m[1m[22m[2m │ gzip:   8.01 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mada-bCR0ucgS.js                           [39m[1m[2m   48.08 kB[22m[1m[22m[2m │ gzip:   6.03 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcss-DPfMkruS.js                           [39m[1m[2m   49.02 kB[22m[1m[22m[2m │ gzip:  11.85 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mimba-DGztddWO.js                          [39m[1m[2m   49.93 kB[22m[1m[22m[2m │ gzip:   9.46 kB[22m
[2mbuild/client/[22m[2massets/[22m[36meverforest-dark-BgDCqdQA.js               [39m[1m[2m   53.75 kB[22m[1m[22m[2m │ gzip:   8.42 kB[22m
[2mbuild/client/[22m[2massets/[22m[36meverforest-light-C8M2exoo.js              [39m[1m[2m   53.75 kB[22m[1m[22m[2m │ gzip:   8.42 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mwikitext-BhOHFoWU.js                      [39m[1m[2m   55.89 kB[22m[1m[22m[2m │ gzip:   4.76 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mstata-BH5u7GGu.js                         [39m[1m[2m   56.99 kB[22m[1m[22m[2m │ gzip:  12.36 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mhtml-GMplVEZG.js                          [39m[1m[2m   57.25 kB[22m[1m[22m[2m │ gzip:  11.69 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mballerina-BFfxhgS-.js                     [39m[1m[2m   58.69 kB[22m[1m[22m[2m │ gzip:   8.15 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mmarkdown-Cvjx9yec.js                      [39m[1m[2m   59.34 kB[22m[1m[22m[2m │ gzip:   5.64 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mocaml-C0hk2d4L.js                         [39m[1m[2m   62.45 kB[22m[1m[22m[2m │ gzip:   5.02 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mmojo-rZm6bMo-.js                          [39m[1m[2m   69.80 kB[22m[1m[22m[2m │ gzip:   9.27 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mpython-B6aJPvgy.js                        [39m[1m[2m   69.95 kB[22m[1m[22m[2m │ gzip:   9.13 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mc-BIGW1oBm.js                             [39m[1m[2m   72.11 kB[22m[1m[22m[2m │ gzip:  10.51 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mlatex-CWtU0Tv5.js                         [39m[1m[2m   72.64 kB[22m[1m[22m[2m │ gzip:   6.72 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mvyper-CDx5xZoG.js                         [39m[1m[2m   74.65 kB[22m[1m[22m[2m │ gzip:  10.74 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mhack-CaT9iCJl.js                          [39m[1m[2m   80.24 kB[22m[1m[22m[2m │ gzip:  26.21 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mswift-D82vCrfD.js                         [39m[1m[2m   86.69 kB[22m[1m[22m[2m │ gzip:  14.73 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mfortran-free-form-BxgE0vQu.js             [39m[1m[2m   88.97 kB[22m[1m[22m[2m │ gzip:  11.27 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcsharp-COcwbKMJ.js                        [39m[1m[2m   89.69 kB[22m[1m[22m[2m │ gzip:  10.69 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mracket-BqYA7rlc.js                        [39m[1m[2m   92.39 kB[22m[1m[22m[2m │ gzip:  15.02 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mless-B1dDrJ26.js                          [39m[1m[2m   97.63 kB[22m[1m[22m[2m │ gzip:  14.70 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mblade-D4QpJJKB.js                         [39m[1m[2m  104.98 kB[22m[1m[22m[2m │ gzip:  28.20 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mobjective-c-DXmwc3jG.js                   [39m[1m[2m  105.41 kB[22m[1m[22m[2m │ gzip:  23.33 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mphp-Dhbhpdrm.js                           [39m[1m[2m  111.06 kB[22m[1m[22m[2m │ gzip:  28.52 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mindex-DA3N0fFE.js                         [39m[1m[2m  127.36 kB[22m[1m[22m[2m │ gzip:  42.81 kB[22m
[2mbuild/client/[22m[2massets/[22m[36masciidoc-Ve4PFQV2.js                      [39m[1m[2m  131.53 kB[22m[1m[22m[2m │ gzip:   9.34 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mmdx-Cmh6b_Ma.js                           [39m[1m[2m  136.11 kB[22m[1m[22m[2m │ gzip:  23.35 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mobjective-cpp-CLxacb5B.js                 [39m[1m[2m  171.97 kB[22m[1m[22m[2m │ gzip:  30.62 kB[22m
[2mbuild/client/[22m[2massets/[22m[36minput-APBhptxH.js                         [39m[1m[2m  174.57 kB[22m[1m[22m[2m │ gzip:  55.90 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mjavascript-wDzz0qaB.js                    [39m[1m[2m  174.83 kB[22m[1m[22m[2m │ gzip:  16.51 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mtsx-COt5Ahok.js                           [39m[1m[2m  175.54 kB[22m[1m[22m[2m │ gzip:  16.51 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mjsx-g9-lgVsj.js                           [39m[1m[2m  177.79 kB[22m[1m[22m[2m │ gzip:  16.61 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mtypescript-BPQ3VLAy.js                    [39m[1m[2m  181.08 kB[22m[1m[22m[2m │ gzip:  16.04 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mangular-ts-BwZT4LLn.js                    [39m[1m[2m  183.82 kB[22m[1m[22m[2m │ gzip:  16.63 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mentry.client-ykuVUMf8.js                  [39m[1m[2m  186.73 kB[22m[1m[22m[2m │ gzip:  59.03 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mvue-vine-CQOfvN7w.js                      [39m[1m[2m  190.05 kB[22m[1m[22m[2m │ gzip:  17.98 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mwolfram-lXgVvXCa.js                       [39m[1m[2m  262.39 kB[22m[1m[22m[2m │ gzip:  77.14 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mwasm-CG6Dc4jp.js                          [39m[1m[33m  622.34 kB[39m[22m[2m │ gzip: 230.29 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mcpp-CofmeUqb.js                           [39m[1m[33m  626.08 kB[39m[22m[2m │ gzip:  44.82 kB[22m
[2mbuild/client/[22m[2massets/[22m[36memacs-lisp-C9XAeP06.js                    [39m[1m[33m  779.85 kB[39m[22m[2m │ gzip: 196.03 kB[22m
[2mbuild/client/[22m[2massets/[22m[36mmermaid-GHXKKRXX-fkyplW6h.js              [39m[1m[33m1,350.65 kB[39m[22m[2m │ gzip: 410.19 kB[22m
[32m✓ built in 9.48s[39m
[36mvite v7.3.3 [32mbuilding ssr environment for production...[36m[39m
transforming...
[33mapp/components/ui/sonner.tsx (1:0): Error when using sourcemap for reporting an error: Can't resolve original location of error.[39m
[32m✓[39m 32 modules transformed.
rendering chunks...
[2mbuild/server/[22m[32m.vite/manifest.json               [39m[1m[2m  0.23 kB[22m[1m[22m
[2mbuild/server/[22m[2massets/[22m[35mserver-build-B0YgxakA.css  [39m[1m[2m126.24 kB[22m[1m[22m
[2mbuild/server/[22m[36mindex.js                          [39m[1m[2m 60.52 kB[22m[1m[22m

[32m✓[39m 1 asset cleaned from React Router server build.
[2mbuild/server/assets/server-build-B0YgxakA.css[22m

SPA Mode: Generated [1mbuild/client/index.html[22m
Removing the server build in [32m/home/runner/work/ai-stack-compat/ai-stack-compat/upstream/web-ui/build/server[39m due to ssr:false
[32m✓ built in 752ms[39m
📦 Starting build output copy...
   Source: ./build/client
   Target: ../web/src/main/resources/static
🧹 Cleaned target directory

> Task :document:checkReleaseAarMetadata
> Task :document:extractDeepLinksForAarRelease FROM-CACHE
> Task :document:extractReleaseAnnotations FROM-CACHE
> Task :document:mergeReleaseConsumerProguardFiles
> Task :document:mergeReleaseJavaResource
> Task :document:syncReleaseLibJars FROM-CACHE
> Task :document:bundleReleaseLocalLintAar
> Task :highlight:checkReleaseAarMetadata
> Task :highlight:extractDeepLinksForAarRelease FROM-CACHE
> Task :highlight:extractReleaseAnnotations FROM-CACHE
> Task :highlight:mergeReleaseConsumerProguardFiles

> Task :web:buildWebUi
✅ Build output copied successfully!

> Task :web:preBuild
> Task :web:preReleaseBuild
> Task :highlight:mergeReleaseJavaResource
> Task :web:mergeReleaseJniLibFolders
> Task :web:generateReleaseResources FROM-CACHE
> Task :web:mergeReleaseNativeLibs NO-SOURCE
> Task :web:copyReleaseJniLibsProjectOnly
> Task :web:packageReleaseResources FROM-CACHE
> Task :web:processReleaseNavigationResources FROM-CACHE
> Task :web:parseReleaseLocalResources FROM-CACHE
> Task :web:generateReleaseRFile FROM-CACHE
> Task :web:compileReleaseKotlin FROM-CACHE
> Task :web:javaPreCompileRelease FROM-CACHE
> Task :web:compileReleaseJavaWithJavac NO-SOURCE
> Task :web:mergeReleaseGeneratedProguardFiles
> Task :web:exportReleaseConsumerProguardFiles
> Task :web:extractReleaseSupportedLocales FROM-CACHE
> Task :app:generateMoxwReleaseLocaleConfig FROM-CACHE
> Task :app:packageMoxwReleaseResources FROM-CACHE
> Task :app:processMoxwReleaseNavigationResources FROM-CACHE
> Task :app:parseMoxwReleaseLocalResources FROM-CACHE
> Task :app:generateMoxwReleaseRFile FROM-CACHE
> Task :web:bundleLibCompileToJarRelease
> Task :app:mergeMoxwReleaseNativeLibs
> Task :app:stripMoxwReleaseDebugSymbols
> Task :app:extractMoxwReleaseNativeSymbolTables FROM-CACHE
> Task :app:mergeMoxwReleaseNativeDebugMetadata
> Task :web:prepareReleaseArtProfile
> Task :app:mergeMoxwReleaseArtProfile
> Task :web:writeReleaseAarMetadata
> Task :app:checkMoxwReleaseAarMetadata
> Task :app:compileMoxwReleaseNavigationResources FROM-CACHE
> Task :app:mergeMoxwReleaseResources FROM-CACHE
> Task :web:extractDeepLinksRelease FROM-CACHE
> Task :web:processReleaseManifest FROM-CACHE
> Task :app:processMoxwReleaseMainManifest FROM-CACHE
> Task :app:processMoxwReleaseManifest FROM-CACHE
> Task :app:processMoxwReleaseManifestForPackage FROM-CACHE
> Task :web:mapReleaseSourceSetPaths
> Task :web:compileReleaseLibraryResources FROM-CACHE
> Task :app:processMoxwReleaseResources FROM-CACHE
> Task :web:bundleLibRuntimeToJarRelease
> Task :web:processReleaseJavaRes
> Task :web:mergeReleaseAssets
> Task :app:mergeMoxwReleaseAssets
> Task :app:compressMoxwReleaseAssets FROM-CACHE
> Task :web:createFullJarRelease
> Task :web:extractProguardFiles
> Task :web:generateReleaseLintModel
> Task :web:checkReleaseAarMetadata
> Task :web:extractDeepLinksForAarRelease FROM-CACHE
> Task :web:extractReleaseAnnotations FROM-CACHE
> Task :web:mergeReleaseConsumerProguardFiles
> Task :web:mergeReleaseJavaResource
> Task :web:syncReleaseLibJars FROM-CACHE
> Task :web:bundleReleaseLocalLintAar
> Task :highlight:syncReleaseLibJars FROM-CACHE
> Task :highlight:bundleReleaseLocalLintAar
> Task :speech:checkReleaseAarMetadata
> Task :speech:extractDeepLinksForAarRelease FROM-CACHE
> Task :speech:extractReleaseAnnotations FROM-CACHE
> Task :speech:mergeReleaseConsumerProguardFiles
> Task :speech:mergeReleaseJavaResource
> Task :speech:syncReleaseLibJars FROM-CACHE
> Task :speech:bundleReleaseLocalLintAar
> Task :material3:checkReleaseAarMetadata
> Task :material3:extractDeepLinksForAarRelease FROM-CACHE
> Task :material3:extractReleaseAnnotations FROM-CACHE
> Task :material3:mergeReleaseConsumerProguardFiles
> Task :material3:mergeReleaseJavaResource
> Task :material3:syncReleaseLibJars FROM-CACHE
> Task :material3:bundleReleaseLocalLintAar
> Task :workspace:checkReleaseAarMetadata
> Task :workspace:extractDeepLinksForAarRelease FROM-CACHE
> Task :workspace:extractReleaseAnnotations FROM-CACHE
> Task :workspace:mergeReleaseConsumerProguardFiles
> Task :workspace:mergeReleaseJavaResource
> Task :workspace:syncReleaseLibJars FROM-CACHE
> Task :workspace:bundleReleaseLocalLintAar
> Task :oauth:checkReleaseAarMetadata
> Task :oauth:extractDeepLinksForAarRelease FROM-CACHE
> Task :oauth:extractReleaseAnnotations FROM-CACHE
> Task :oauth:mergeReleaseConsumerProguardFiles
> Task :oauth:mergeReleaseJavaResource
> Task :oauth:syncReleaseLibJars FROM-CACHE
> Task :oauth:bundleReleaseLocalLintAar
> Task :ai:writeReleaseLintModelMetadata
> Task :common:lintVitalAnalyzeRelease FROM-CACHE
> Task :document:lintVitalAnalyzeRelease FROM-CACHE
> Task :document:writeReleaseLintModelMetadata
> Task :highlight:lintVitalAnalyzeRelease FROM-CACHE
> Task :highlight:writeReleaseLintModelMetadata
> Task :local-llm:writeReleaseLintModelMetadata
> Task :llama-cpp:lintVitalAnalyzeRelease FROM-CACHE
> Task :llama-cpp:writeReleaseLintModelMetadata
> Task :local-llm:lintVitalAnalyzeRelease FROM-CACHE
> Task :material3:lintVitalAnalyzeRelease FROM-CACHE
> Task :material3:writeReleaseLintModelMetadata
> Task :oauth:lintVitalAnalyzeRelease FROM-CACHE
> Task :oauth:writeReleaseLintModelMetadata
> Task :runtime:lintVitalAnalyzeRelease FROM-CACHE
> Task :runtime:writeReleaseLintModelMetadata
> Task :search:lintVitalAnalyzeRelease FROM-CACHE
> Task :search:writeReleaseLintModelMetadata
> Task :speech:lintVitalAnalyzeRelease FROM-CACHE
> Task :speech:writeReleaseLintModelMetadata
> Task :web:lintVitalAnalyzeRelease FROM-CACHE
> Task :web:writeReleaseLintModelMetadata
> Task :workspace:lintVitalAnalyzeRelease FROM-CACHE
> Task :workspace:writeReleaseLintModelMetadata
> Task :common:generateReleaseLintVitalModel
> Task :document:generateReleaseLintVitalModel
> Task :highlight:generateReleaseLintVitalModel
> Task :llama-cpp:generateReleaseLintVitalModel
> Task :local-llm:generateReleaseLintVitalModel
> Task :material3:generateReleaseLintVitalModel
> Task :oauth:generateReleaseLintVitalModel
> Task :runtime:generateReleaseLintVitalModel
> Task :search:generateReleaseLintVitalModel
> Task :speech:generateReleaseLintVitalModel
> Task :web:generateReleaseLintVitalModel
> Task :workspace:generateReleaseLintVitalModel
> Task :app:collectMoxwReleaseDependencies
> Task :app:sdkMoxwReleaseDependencyData
> Task :app:validateSigningMoxwRelease
> Task :app:writeMoxwReleaseAppMetadata
> Task :app:writeMoxwReleaseSigningConfigVersions
> Task :app:kspMoxwReleaseKotlin
> Task :app:compileMoxwReleaseKotlin
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/browser/BrowserView.kt:132:21 'val LocalClipboardManager: ProvidableCompositionLocal<ClipboardManager>' is deprecated. Use LocalClipboard instead which supports suspend functions.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/browser/BrowserView.kt:501:32 Unnecessary safe call on a non-null receiver of type 'WebView.HitTestResult'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/browser/BrowserView.kt:502:21 Condition is always 'true'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/ai/OrphanedReasoningRecovery.kt:46:54 'typealias Instant = Instant' is deprecated. This type is deprecated in favor of `kotlin.time.Instant`.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/ai/OrphanedReasoningRecovery.kt:60:21 'typealias Instant = Instant' is deprecated. This type is deprecated in favor of `kotlin.time.Instant`.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/ai/tools/local/WindowTreeTool.kt:89:14 'var isChecked: Boolean' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/ai/tools/local/WindowTreeTool.kt:140:36 'var isChecked: Boolean' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/datastore/PreferencesStore.kt:444:47 Unnecessary safe call on a non-null receiver of type 'Uuid'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/telegram/TelegramInteractiveToolStreamer.kt:113:56 Redundant call of conversion method.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/vector/ConversationIndexCoordinator.kt:171:66 Unnecessary non-null assertion (!!) on a non-null receiver of type 'String'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/vector/LibrarySearchEnvelope.kt:74:69 Unnecessary non-null assertion (!!) on a non-null receiver of type 'String'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/vector/MemorySearchEnvelope.kt:67:69 Unnecessary non-null assertion (!!) on a non-null receiver of type 'String'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/vector/VectorIndexStore.kt:57:18 Unnecessary safe call on a non-null receiver of type 'ByteArray'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/service/ChatService.kt:1510:22 'fun CoroutineScope.launch(context: NonCancellable, start: CoroutineStart = ..., block: suspend CoroutineScope.() -> Unit): Job' is deprecated. Passing a NonCancellable to `launch` breaks structured concurrency, leading to hard-to-diagnose errors. This pattern should be avoided. This overload will be deprecated with an error in the future.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/service/ChatService.kt:2922:62 'data class ToolCall : UIMessagePart' is deprecated. Use UIMessagePart.Tool instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/skills/js/JsSkillRunner.kt:130:64 Elvis operator (?:) always returns the left operand of non-nullable type 'WebResourceResponse'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/subagent/SubAgentEngine.kt:217:45 Unnecessary safe call on a non-null receiver of type 'Uuid'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ChatInput.kt:277:22 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ChatInput.kt:279:33 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ChatInput.kt:629:93 Redundant call of conversion method.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ChatInput.kt:634:94 Redundant call of conversion method.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ExtensionContent.kt:48:13 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ExtensionContent.kt:82:13 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ExtensionContent.kt:125:13 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ExtensionContent.kt:166:13 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/FilesPicker.kt:222:9 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/FilesPicker.kt:252:9 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/FilesPicker.kt:361:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/McpPicker.kt:173:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/WorkspaceCwdPicker.kt:146:21 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/WorkspaceSelectSheet.kt:85:13 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/WorkspaceSelectSheet.kt:115:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/CardGroup.kt:150:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:30:4 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:32:12 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:32:23 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:36:9 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:37:13 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:37:27 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:37:34 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:38:30 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:38:47 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:39:25 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:39:42 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:45:37 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:45:55 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:48:9 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:48:24 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:48:39 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:49:9 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:50:9 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:51:9 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:52:9 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/HazeGlassStyle.kt:53:9 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/UpdateCard.kt:165:29 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/assistant/AssistantPage.kt:555:13 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/assistant/AssistantPage.kt:570:17 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/assistant/detail/AssistantMemoryPage.kt:430:41 Condition is always 'true'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/assistant/detail/AssistantMemoryPage.kt:561:65 Condition is always 'true'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/chat/ChatPage.kt:1129:22 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/chat/ChatPage.kt:1138:14 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/chat/ChatPage.kt:1140:25 Experimental Haze API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/chat/ConversationList.kt:119:17 Expression under 'when' is never equal to null.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/chat/Export.kt:152:21 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/chat/Export.kt:171:25 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/chat/Export.kt:185:25 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/chat/VoiceSessionController.kt:131:32 Unnecessary safe call on a non-null receiver of type 'Job'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/extensions/skills/SkillDetailPage.kt:212:22 'fun rememberModalBottomSheetState(skipPartiallyExpanded: Boolean = ..., confirmValueChange: (SheetValue) -> Boolean = ...): SheetState' is deprecated. Use rememberBottomSheetState with Hidden initial value.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/extensions/skills/SkillsPage.kt:472:22 'fun rememberModalBottomSheetState(skipPartiallyExpanded: Boolean = ..., confirmValueChange: (SheetValue) -> Boolean = ...): SheetState' is deprecated. Use rememberBottomSheetState with Hidden initial value.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/extensions/workspace/WorkspaceTerminalSession.kt:265:71 'static field SHOW_IMPLICIT: Int' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/history/HistoryPage.kt:236:9 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingThemePage.kt:321:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/InstanceDetailPage.kt:87:33 Condition is always 'false'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/InstanceDetailPage.kt:87:47 Condition is always 'false'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/InstancesPage.kt:117:17 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/InstancesPage.kt:128:17 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/InstancesPage.kt:139:17 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/InstancesPage.kt:184:21 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/InstancesPage.kt:209:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/sections/InstanceSections.kt:81:13 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/sections/InstanceSections.kt:85:13 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/sections/InstanceSections.kt:185:13 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/instances/sections/InstanceSections.kt:281:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/scheduledjobs/ScheduledJobsScreen.kt:140:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/share/handler/ShareHandlerPage.kt:98:21 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/stats/StatsVM.kt:167:23 Redundant call of conversion method.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/stats/StatsVM.kt:167:70 Redundant call of conversion method.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/videogen/VideoGenPage.kt:882:81 There is more than one label with such a name in this scope.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/CreateMissionSheet.kt:648:17 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/CreateMissionSheet.kt:658:21 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/MissionDetailPage.kt:1208:62 Unnecessary non-null assertion (!!) on a non-null receiver of type 'Int'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/MissionDetailPage.kt:1209:57 Unnecessary non-null assertion (!!) on a non-null receiver of type 'Int'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/MissionDetailPage.kt:1210:58 Unnecessary non-null assertion (!!) on a non-null receiver of type 'Long'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/MissionDetailPage.kt:1225:72 Unnecessary non-null assertion (!!) on a non-null receiver of type 'Int'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/MissionDetailPage.kt:1226:60 Unnecessary non-null assertion (!!) on a non-null receiver of type 'Int'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/MissionDraftExecutor.kt:108:43 Unnecessary safe call on a non-null receiver of type 'TriggerSpec'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/MissionWorkflowsPage.kt:152:21 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/MissionWorkflowsPage.kt:181:21 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/WorkbenchComponents.kt:495:63 Unnecessary non-null assertion (!!) on a non-null receiver of type 'Long'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/workbench/WorkbenchContent.kt:227:74 Unnecessary non-null assertion (!!) on a non-null receiver of type 'String'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/utils/ContextUtil.kt:88:16 'fun unsafeCheckOpNoThrow(p0: String, p1: Int, p2: String): Int' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/web/routes/FilesRoutes.kt:70:26 'val dispose: () -> Unit' is deprecated. Use release instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/workflow/ui/WorkflowsScreen.kt:151:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.

> Task :app:processMoxwReleaseJavaRes
> Task :app:compileMoxwReleaseJavaWithJavac
> Task :app:mergeMoxwReleaseJavaResource
> Task :app:mergeMoxwReleaseGeneratedProguardFiles
> Task :app:generateMoxwReleaseLintVitalReportModel
> Task :app:expandMoxwReleaseArtProfileWildcards
> Task :app:lintVitalAnalyzeMoxwRelease
> Task :app:minifyMoxwReleaseWithR8
> Task :app:lintVitalReportMoxwRelease
> Task :app:lintVitalMoxwRelease
> Task :app:convertShrunkResourcesToBinaryMoxwRelease FROM-CACHE
> Task :app:optimizeMoxwReleaseResources FROM-CACHE
> Task :app:compileMoxwReleaseArtProfile
> Task :app:packageMoxwRelease
> Task :app:assembleMoxwRelease
> Task :app:createMoxwReleaseApkListingFileRedirect
gradle/actions: Writing build results to /home/runner/work/_temp/.gradle-actions/build-results/__run_5-1797005855741.json

[Incubating] Problems report is available at: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/build/reports/problems/problems-report.html

BUILD SUCCESSFUL in 15m 52s
547 actionable tasks: 326 executed, 221 from cache
Configuration cache entry stored.
```

## ccache-stats

```
Cache directory:    /home/runner/work/ai-stack-compat/ai-stack-compat/.ccache
Config file:        /home/runner/work/ai-stack-compat/ai-stack-compat/.ccache/ccache.conf
System config file: /etc/ccache.conf
Stats updated:      Fri Dec 11 16:23:58 2026
Cacheable calls:    496 / 496 (100.0%)
  Hits:               0 / 496 ( 0.00%)
    Direct:           0
    Preprocessed:     0
  Misses:           496 / 496 (100.0%)
Successful lookups:
  Direct:             0 / 496 ( 0.00%)
  Preprocessed:       0 / 496 ( 0.00%)
Local storage:
  Cache size (GiB): 0.2 / 5.0 ( 3.39%)
  Files:            992
  Hits:               0 / 496 ( 0.00%)
  Misses:           496 / 496 (100.0%)
  Reads:            992
  Writes:           992
```

## publish

```
https://github.com/thekidwhodoshit/ai-stack-compat/releases/tag/rikkahub/v0.8.4-moxw-p4ad8bd16
```

