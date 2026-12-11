# rikkahub-moxw

- run: 48810018203, attempt 1
- at: 2026-12-11T15:31:33Z
- upstream tag: v0.8.4-moxw
- result: success

## resolve

```
upstream tag: v0.8.4-moxw
release tag: rikkahub/v0.8.4-moxw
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
 .../rikkahub/data/db/ImportedDatabaseReconciler.kt |   9 +-
 .../me/rerere/rikkahub/data/sync/BackupManager.kt  |  20 ++-
 4 files changed, 185 insertions(+), 3 deletions(-)
```

## ccache

```
ccache version 4.12.3
```

## lockfile

```
bun.lock missing -> generating from the pnpm pins
bun install v1.4.5 (a7733435c)
[685.37ms] migrated lockfile from pnpm-lock.yaml
Saved lockfile

+ @react-router/dev@7.13.0 (v8.5.4 available)
+ @tailwindcss/vite@4.3.0 (v4.3.5 available)
+ @types/node@24.12.4 (v26.6.12 available)
+ @types/react@19.2.14 (v19.3.3 available)
+ @types/react-dom@19.2.3 (v19.3.0 available)
+ oxfmt@0.32.0 (v0.82.0 available)
+ oxlint@1.64.0 (v1.97.0 available)
+ tailwindcss@4.3.0 (v4.3.5 available)
+ tsx@4.21.0 (v4.23.15 available)
+ tw-animate-css@1.4.0
+ typescript@5.9.3 (v7.0.2 available)
+ vite@7.3.3 (v8.4.2 available)
+ vite-plugin-svgr@4.5.0 (v5.2.0 available)
+ vite-tsconfig-paths@5.1.4 (v6.1.1 available)
+ @react-router/node@7.13.0 (v8.5.4 available)
+ @react-router/serve@7.13.0 (v8.5.4 available)
+ @streamdown/cjk@1.0.3 (v1.0.6 available)
+ @tanstack/react-query@5.100.10 (v5.108.7 available)
+ class-variance-authority@0.7.1
+ clsx@2.1.1
+ dayjs@1.11.20 (v1.11.23 available)
+ file-type@21.3.4 (v22.3.0 available)
+ i18next@25.10.10 (v27.2.12 available)
+ immer@11.1.8 (v11.2.14 available)
+ isbot@5.1.40 (v5.2.5 available)
+ katex@0.16.45 (v0.19.1 available)
+ ky@1.14.3 (v2.3.0 available)
+ lucide-react@0.564.0 (v1.90.0 available)
+ motion@12.38.0 (v15.0.2 available)
+ radix-ui@1.4.3 (v1.8.4 available)
+ react@19.2.6 (v19.3.1 available)
+ react-dom@19.2.6 (v19.3.1 available)
+ react-i18next@16.6.6 (v18.0.3 available)
+ react-infinite-scroll-component@6.1.1 (v7.2.1 available)
+ react-resizable-panels@4.11.1 (v4.27.2 available)
+ react-router@7.13.0 (v8.5.4 available)
+ rehype-katex@7.0.1
+ rehype-raw@7.0.0
+ remark-gfm@4.0.1
+ remark-math@6.0.0
+ shiki@3.23.0 (v4.6.1 available)
+ sonner@2.0.7 (v2.0.8 available)
+ streamdown@2.5.0 (v2.8.2 available)
+ tailwind-merge@3.6.0 (v3.7.3 available)
+ use-stick-to-bottom@1.1.4 (v1.1.6 available)
+ uuid@13.0.2 (v14.0.3 available)
+ vaul@1.1.2
+ zod@4.4.3 (v4.6.7 available)
+ zustand@5.0.13 (v5.1.0 available)

607 packages installed [1.86s]
```

## signing

```
signing key restored
```

## assemble

```
> Task :common:mapReleaseSourceSetPaths
> Task :common:compileReleaseLibraryResources FROM-CACHE
> Task :document:mapReleaseSourceSetPaths
> Task :document:compileReleaseLibraryResources FROM-CACHE
> Task :highlight:mapReleaseSourceSetPaths
> Task :highlight:compileReleaseLibraryResources FROM-CACHE
> Task :llama-cpp:mapReleaseSourceSetPaths
> Task :llama-cpp:compileReleaseLibraryResources FROM-CACHE
> Task :local-llm:mapReleaseSourceSetPaths
> Task :local-llm:compileReleaseLibraryResources FROM-CACHE
> Task :material3:mapReleaseSourceSetPaths
> Task :material3:compileReleaseLibraryResources FROM-CACHE
> Task :oauth:mapReleaseSourceSetPaths
> Task :oauth:compileReleaseLibraryResources
> Task :runtime:mapReleaseSourceSetPaths
> Task :runtime:compileReleaseLibraryResources FROM-CACHE
> Task :search:mapReleaseSourceSetPaths
> Task :search:compileReleaseLibraryResources
> Task :speech:mapReleaseSourceSetPaths
> Task :speech:compileReleaseLibraryResources FROM-CACHE
> Task :web:mapReleaseSourceSetPaths
> Task :web:compileReleaseLibraryResources FROM-CACHE
> Task :workspace:mapReleaseSourceSetPaths
> Task :workspace:compileReleaseLibraryResources FROM-CACHE
> Task :app:processMoxwReleaseResources
> Task :common:bundleLibRuntimeToJarRelease
> Task :document:bundleLibRuntimeToJarRelease
> Task :highlight:bundleLibRuntimeToJarRelease
> Task :llama-cpp:bundleLibRuntimeToJarRelease
> Task :local-llm:bundleLibRuntimeToJarRelease
> Task :material3:bundleLibRuntimeToJarRelease
> Task :oauth:bundleLibRuntimeToJarRelease
> Task :runtime:bundleLibRuntimeToJarRelease
> Task :search:bundleLibRuntimeToJarRelease
> Task :speech:bundleLibRuntimeToJarRelease
> Task :web:bundleLibRuntimeToJarRelease
> Task :workspace:bundleLibRuntimeToJarRelease
> Task :app:extractProguardFiles
> Task :ai:processReleaseJavaRes
> Task :common:processReleaseJavaRes
> Task :document:processReleaseJavaRes
> Task :highlight:processReleaseJavaRes
> Task :llama-cpp:processReleaseJavaRes
> Task :local-llm:processReleaseJavaRes
> Task :material3:processReleaseJavaRes
> Task :oauth:processReleaseJavaRes
> Task :runtime:processReleaseJavaRes
> Task :search:processReleaseJavaRes
> Task :speech:processReleaseJavaRes
> Task :web:processReleaseJavaRes
> Task :workspace:processReleaseJavaRes
> Task :app:mergeMoxwReleaseStartupProfile
> Task :ai:generateReleaseAssets UP-TO-DATE
> Task :ai:mergeReleaseAssets
> Task :app:generateMoxwReleaseAssets UP-TO-DATE
> Task :common:generateReleaseAssets UP-TO-DATE
> Task :common:mergeReleaseAssets
> Task :document:generateReleaseAssets UP-TO-DATE
> Task :document:mergeReleaseAssets
> Task :highlight:generateReleaseAssets UP-TO-DATE
> Task :highlight:mergeReleaseAssets
> Task :llama-cpp:generateReleaseAssets UP-TO-DATE
> Task :llama-cpp:mergeReleaseAssets
> Task :local-llm:generateReleaseAssets UP-TO-DATE
> Task :local-llm:mergeReleaseAssets
> Task :material3:generateReleaseAssets UP-TO-DATE
> Task :material3:mergeReleaseAssets
> Task :oauth:generateReleaseAssets UP-TO-DATE
> Task :oauth:mergeReleaseAssets
> Task :runtime:generateReleaseAssets UP-TO-DATE
> Task :runtime:mergeReleaseAssets
> Task :search:generateReleaseAssets UP-TO-DATE
> Task :search:mergeReleaseAssets
> Task :speech:generateReleaseAssets UP-TO-DATE
> Task :speech:mergeReleaseAssets
> Task :web:generateReleaseAssets UP-TO-DATE
> Task :web:mergeReleaseAssets
> Task :workspace:generateReleaseAssets UP-TO-DATE
> Task :workspace:mergeReleaseAssets
> Task :app:mergeMoxwReleaseAssets
> Task :app:kspMoxwReleaseKotlin
> Task :app:compressMoxwReleaseAssets
> Task :app:extractMoxwReleaseVersionControlInfo
> Task :ai:extractProguardFiles
> Task :common:createFullJarRelease
> Task :common:extractProguardFiles
> Task :common:generateReleaseLintModel
> Task :common:prepareLintJarForPublish
> Task :ai:generateReleaseLintVitalModel
> Task :common:checkReleaseAarMetadata
> Task :common:extractDeepLinksForAarRelease
> Task :common:extractReleaseAnnotations
> Task :common:mergeReleaseConsumerProguardFiles
> Task :common:mergeReleaseJavaResource
> Task :common:syncReleaseLibJars
> Task :common:bundleReleaseLocalLintAar
> Task :common:writeReleaseLintModelMetadata
> Task :app:compileMoxwReleaseKotlin
> Task :ai:lintVitalAnalyzeRelease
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
> Task :runtime:extractReleaseAnnotations
> Task :runtime:mergeReleaseConsumerProguardFiles
> Task :runtime:mergeReleaseJavaResource
> Task :runtime:syncReleaseLibJars
> Task :runtime:bundleReleaseLocalLintAar
> Task :llama-cpp:checkReleaseAarMetadata
> Task :llama-cpp:extractDeepLinksForAarRelease FROM-CACHE
> Task :llama-cpp:extractReleaseAnnotations
> Task :llama-cpp:mergeReleaseConsumerProguardFiles
> Task :llama-cpp:mergeReleaseJavaResource
> Task :llama-cpp:syncReleaseLibJars
> Task :llama-cpp:bundleReleaseLocalLintAar
> Task :local-llm:checkReleaseAarMetadata
> Task :local-llm:extractDeepLinksForAarRelease FROM-CACHE
> Task :local-llm:extractReleaseAnnotations
> Task :local-llm:mergeReleaseConsumerProguardFiles
> Task :local-llm:mergeReleaseJavaResource
> Task :local-llm:syncReleaseLibJars
> Task :local-llm:bundleReleaseLocalLintAar
> Task :search:checkReleaseAarMetadata
> Task :search:extractDeepLinksForAarRelease FROM-CACHE
> Task :search:extractReleaseAnnotations
> Task :search:mergeReleaseConsumerProguardFiles
> Task :search:mergeReleaseJavaResource
> Task :search:syncReleaseLibJars
> Task :search:bundleReleaseLocalLintAar
> Task :ai:checkReleaseAarMetadata
> Task :ai:extractDeepLinksForAarRelease FROM-CACHE
> Task :ai:extractReleaseAnnotations
> Task :ai:mergeReleaseConsumerProguardFiles
> Task :ai:mergeReleaseJavaResource
> Task :ai:syncReleaseLibJars
> Task :ai:bundleReleaseLocalLintAar
> Task :web:checkReleaseAarMetadata
> Task :web:extractDeepLinksForAarRelease FROM-CACHE
> Task :web:extractReleaseAnnotations
> Task :web:mergeReleaseConsumerProguardFiles
> Task :web:mergeReleaseJavaResource
> Task :web:syncReleaseLibJars
> Task :web:bundleReleaseLocalLintAar
> Task :document:checkReleaseAarMetadata
> Task :document:extractDeepLinksForAarRelease FROM-CACHE
> Task :document:extractReleaseAnnotations
> Task :document:mergeReleaseConsumerProguardFiles
> Task :document:mergeReleaseJavaResource
> Task :document:syncReleaseLibJars
> Task :document:bundleReleaseLocalLintAar
> Task :highlight:checkReleaseAarMetadata
> Task :highlight:extractDeepLinksForAarRelease FROM-CACHE
> Task :highlight:extractReleaseAnnotations
> Task :highlight:mergeReleaseConsumerProguardFiles
> Task :highlight:mergeReleaseJavaResource
> Task :highlight:syncReleaseLibJars
> Task :highlight:bundleReleaseLocalLintAar
> Task :speech:checkReleaseAarMetadata
> Task :speech:extractDeepLinksForAarRelease FROM-CACHE
> Task :speech:extractReleaseAnnotations
> Task :speech:mergeReleaseConsumerProguardFiles
> Task :speech:mergeReleaseJavaResource
> Task :speech:syncReleaseLibJars
> Task :speech:bundleReleaseLocalLintAar
> Task :material3:checkReleaseAarMetadata
> Task :material3:extractDeepLinksForAarRelease FROM-CACHE
> Task :material3:extractReleaseAnnotations
> Task :material3:mergeReleaseConsumerProguardFiles
> Task :material3:mergeReleaseJavaResource
> Task :material3:syncReleaseLibJars
> Task :material3:bundleReleaseLocalLintAar
> Task :workspace:checkReleaseAarMetadata
> Task :workspace:extractDeepLinksForAarRelease FROM-CACHE
> Task :workspace:extractReleaseAnnotations
> Task :workspace:mergeReleaseConsumerProguardFiles
> Task :workspace:mergeReleaseJavaResource
> Task :workspace:syncReleaseLibJars
> Task :workspace:bundleReleaseLocalLintAar
> Task :oauth:checkReleaseAarMetadata
> Task :oauth:extractDeepLinksForAarRelease FROM-CACHE
> Task :oauth:extractReleaseAnnotations
> Task :oauth:mergeReleaseConsumerProguardFiles
> Task :oauth:mergeReleaseJavaResource
> Task :oauth:syncReleaseLibJars
> Task :oauth:bundleReleaseLocalLintAar
> Task :ai:writeReleaseLintModelMetadata
> Task :common:lintVitalAnalyzeRelease
> Task :document:lintVitalAnalyzeRelease
> Task :document:writeReleaseLintModelMetadata
> Task :highlight:lintVitalAnalyzeRelease
> Task :highlight:writeReleaseLintModelMetadata
> Task :local-llm:writeReleaseLintModelMetadata
> Task :llama-cpp:lintVitalAnalyzeRelease
> Task :llama-cpp:writeReleaseLintModelMetadata
> Task :local-llm:lintVitalAnalyzeRelease
> Task :material3:lintVitalAnalyzeRelease
> Task :material3:writeReleaseLintModelMetadata
> Task :oauth:lintVitalAnalyzeRelease
> Task :oauth:writeReleaseLintModelMetadata
> Task :runtime:lintVitalAnalyzeRelease
> Task :runtime:writeReleaseLintModelMetadata
> Task :search:lintVitalAnalyzeRelease
> Task :search:writeReleaseLintModelMetadata
> Task :speech:lintVitalAnalyzeRelease
> Task :speech:writeReleaseLintModelMetadata
> Task :web:lintVitalAnalyzeRelease
> Task :web:writeReleaseLintModelMetadata
> Task :workspace:lintVitalAnalyzeRelease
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
> Task :app:mergeMoxwReleaseJavaResource
> Task :app:compileMoxwReleaseJavaWithJavac
> Task :app:mergeMoxwReleaseGeneratedProguardFiles
> Task :app:expandMoxwReleaseArtProfileWildcards
> Task :app:generateMoxwReleaseLintVitalReportModel
> Task :app:minifyMoxwReleaseWithR8
> Task :app:lintVitalAnalyzeMoxwRelease
> Task :app:lintVitalReportMoxwRelease
> Task :app:lintVitalMoxwRelease
> Task :app:compileMoxwReleaseArtProfile
> Task :app:convertShrunkResourcesToBinaryMoxwRelease
> Task :app:optimizeMoxwReleaseResources
> Task :app:packageMoxwRelease
> Task :app:assembleMoxwRelease
> Task :app:createMoxwReleaseApkListingFileRedirect
gradle/actions: Writing build results to /home/runner/work/_temp/.gradle-actions/build-results/__run_5-1797001743733.json

[Incubating] Problems report is available at: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/build/reports/problems/problems-report.html

BUILD SUCCESSFUL in 22m 32s
547 actionable tasks: 461 executed, 86 from cache
Configuration cache entry stored.
```

## ccache-stats

```
Cache directory:    /home/runner/work/ai-stack-compat/ai-stack-compat/.ccache
Config file:        /home/runner/work/ai-stack-compat/ai-stack-compat/.ccache/ccache.conf
System config file: /etc/ccache.conf
Stats updated:      Fri Dec 11 15:18:26 2026
Cacheable calls:    248 / 248 (100.0%)
  Hits:               0 / 248 ( 0.00%)
    Direct:           0
    Preprocessed:     0
  Misses:           248 / 248 (100.0%)
Successful lookups:
  Direct:             0 / 248 ( 0.00%)
  Preprocessed:       0 / 248 ( 0.00%)
Local storage:
  Cache size (GiB): 0.1 / 5.0 ( 1.70%)
  Files:            496
  Hits:               0 / 248 ( 0.00%)
  Misses:           248 / 248 (100.0%)
  Reads:            496
  Writes:           496
```

## publish

```
https://github.com/thekidwhodoshit/ai-stack-compat/releases/tag/rikkahub/v0.8.4-moxw
```

