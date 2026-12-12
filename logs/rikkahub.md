# rikkahub-moxw

- run: 48904877565, attempt 1
- at: 2026-12-12T00:34:37Z
- upstream tag: v0.8.4-moxw
- result: success

## resolve

```
upstream tag: v0.8.4-moxw
patch id:    pd7b41a69
release tag: rikkahub/v0.8.4-moxw-pd7b41a69
```

## patch

```
spliced upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/ResponseAPI.kt
guarded upstream/app/src/main/java/me/rerere/rikkahub/data/db/ImportedDatabaseReconciler.kt
migrated upstream/app/src/main/java/me/rerere/rikkahub/data/datastore/migration/SettingsJsonMigrator.kt
remapped upstream/app/src/main/java/me/rerere/rikkahub/data/sync/BackupManager.kt
multilined upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ChatInput.kt
patches applied:
 .../ai/provider/providers/openai/ResponseAPI.kt    | 135 ++++++++++++++++++++-
 .../datastore/migration/SettingsJsonMigrator.kt    |  24 ++++
 .../rikkahub/data/db/ImportedDatabaseReconciler.kt |  29 ++++-
 .../me/rerere/rikkahub/data/sync/BackupManager.kt  |  20 ++-
 .../rerere/rikkahub/ui/components/ai/ChatInput.kt  |   3 +-
 5 files changed, 206 insertions(+), 5 deletions(-)
```

## ccache

```
ccache version 4.12.3
```

## lockfile

```
bun.lock missing -> generating from the pnpm pins
bun install v1.4.5 (a7733435c)
[599.89ms] migrated lockfile from pnpm-lock.yaml
Saved lockfile

Checked 622 installs across 715 packages (no changes) [612.00ms]
```

## signing

```
signing key restored
```

## assemble

```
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
[32m✓ built in 8.71s[39m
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
[32m✓ built in 705ms[39m
📦 Starting build output copy...
   Source: ./build/client
   Target: ../web/src/main/resources/static
🧹 Cleaned target directory
✅ Build output copied successfully!

> Task :web:preBuild
> Task :web:preReleaseBuild
> Task :web:mergeReleaseJniLibFolders
> Task :web:mergeReleaseNativeLibs NO-SOURCE
> Task :web:copyReleaseJniLibsProjectOnly
> Task :common:mergeReleaseJavaResource
> Task :web:generateReleaseResources FROM-CACHE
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
> Task :common:syncReleaseLibJars FROM-CACHE
> Task :common:bundleReleaseLocalLintAar
> Task :common:writeReleaseLintModelMetadata
> Task :ai:lintVitalAnalyzeRelease FROM-CACHE
> Task :ai:prepareLintJarForPublish
> Task :ai:createFullJarRelease
> Task :ai:generateReleaseLintModel
> Task :document:createFullJarRelease
> Task :document:extractProguardFiles
> Task :document:generateReleaseLintModel
> Task :document:prepareLintJarForPublish
> Task :highlight:createFullJarRelease
> Task :highlight:extractProguardFiles
> Task :highlight:generateReleaseLintModel
> Task :highlight:prepareLintJarForPublish
> Task :llama-cpp:createFullJarRelease
> Task :llama-cpp:extractProguardFiles
> Task :local-llm:createFullJarRelease
> Task :local-llm:extractProguardFiles
> Task :local-llm:generateReleaseLintModel
> Task :local-llm:prepareLintJarForPublish
> Task :llama-cpp:generateReleaseLintModel
> Task :llama-cpp:prepareLintJarForPublish
> Task :material3:createFullJarRelease
> Task :material3:extractProguardFiles
> Task :material3:generateReleaseLintModel
> Task :material3:prepareLintJarForPublish
> Task :oauth:createFullJarRelease
> Task :oauth:extractProguardFiles
> Task :oauth:generateReleaseLintModel
> Task :oauth:prepareLintJarForPublish
> Task :runtime:createFullJarRelease
> Task :runtime:extractProguardFiles
> Task :runtime:generateReleaseLintModel
> Task :runtime:prepareLintJarForPublish
> Task :search:createFullJarRelease
> Task :search:extractProguardFiles
> Task :search:generateReleaseLintModel
> Task :search:prepareLintJarForPublish
> Task :speech:createFullJarRelease
> Task :speech:extractProguardFiles
> Task :speech:generateReleaseLintModel
> Task :speech:prepareLintJarForPublish
> Task :web:createFullJarRelease
> Task :web:extractProguardFiles
> Task :web:generateReleaseLintModel
> Task :web:prepareLintJarForPublish
> Task :workspace:createFullJarRelease
> Task :workspace:extractProguardFiles
> Task :workspace:generateReleaseLintModel
> Task :workspace:prepareLintJarForPublish
> Task :runtime:checkReleaseAarMetadata
> Task :runtime:extractDeepLinksForAarRelease FROM-CACHE
> Task :runtime:extractReleaseAnnotations FROM-CACHE
> Task :runtime:mergeReleaseConsumerProguardFiles
> Task :runtime:mergeReleaseJavaResource
> Task :runtime:syncReleaseLibJars FROM-CACHE
> Task :runtime:bundleReleaseLocalLintAar
> Task :llama-cpp:checkReleaseAarMetadata
> Task :llama-cpp:extractDeepLinksForAarRelease FROM-CACHE
> Task :llama-cpp:extractReleaseAnnotations FROM-CACHE
> Task :llama-cpp:mergeReleaseConsumerProguardFiles
> Task :llama-cpp:mergeReleaseJavaResource
> Task :llama-cpp:syncReleaseLibJars FROM-CACHE
> Task :llama-cpp:bundleReleaseLocalLintAar
> Task :local-llm:checkReleaseAarMetadata
> Task :local-llm:extractDeepLinksForAarRelease FROM-CACHE
> Task :local-llm:extractReleaseAnnotations FROM-CACHE
> Task :local-llm:mergeReleaseConsumerProguardFiles
> Task :local-llm:mergeReleaseJavaResource
> Task :local-llm:syncReleaseLibJars FROM-CACHE
> Task :local-llm:bundleReleaseLocalLintAar
> Task :search:checkReleaseAarMetadata
> Task :search:extractDeepLinksForAarRelease FROM-CACHE
> Task :search:extractReleaseAnnotations FROM-CACHE
> Task :search:mergeReleaseConsumerProguardFiles
> Task :search:mergeReleaseJavaResource
> Task :search:syncReleaseLibJars FROM-CACHE
> Task :search:bundleReleaseLocalLintAar
> Task :ai:checkReleaseAarMetadata
> Task :ai:extractDeepLinksForAarRelease FROM-CACHE
> Task :ai:extractReleaseAnnotations FROM-CACHE
> Task :ai:mergeReleaseConsumerProguardFiles
> Task :ai:mergeReleaseJavaResource
> Task :ai:syncReleaseLibJars FROM-CACHE
> Task :ai:bundleReleaseLocalLintAar
> Task :web:checkReleaseAarMetadata
> Task :web:extractDeepLinksForAarRelease FROM-CACHE
> Task :web:extractReleaseAnnotations FROM-CACHE
> Task :web:mergeReleaseConsumerProguardFiles
> Task :web:mergeReleaseJavaResource
> Task :web:syncReleaseLibJars FROM-CACHE
> Task :web:bundleReleaseLocalLintAar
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
> Task :highlight:mergeReleaseJavaResource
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
gradle/actions: Writing build results to /home/runner/work/_temp/.gradle-actions/build-results/__run_5-1797034844057.json

[Incubating] Problems report is available at: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/build/reports/problems/problems-report.html

BUILD SUCCESSFUL in 13m 46s
547 actionable tasks: 326 executed, 221 from cache
Configuration cache entry stored.
```

## ccache-stats

```
Cache directory:    /home/runner/work/ai-stack-compat/ai-stack-compat/.ccache
Config file:        /home/runner/work/ai-stack-compat/ai-stack-compat/.ccache/ccache.conf
System config file: /etc/ccache.conf
Stats updated:      Sat Dec 12 00:25:23 2026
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
https://github.com/thekidwhodoshit/ai-stack-compat/releases/tag/rikkahub/v0.8.4-moxw-pd7b41a69
```

