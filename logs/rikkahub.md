# rikkahub

- run: 48946056037, attempt 1
- at: 2026-12-12T07:27:38Z
- upstream tag: 3.3.4
- result: success

## resolve

```
upstream tag: 3.3.4
patch id:    p3539c7a6
release tag: rikkahub/3.3.4-p3539c7a6
```

## patch

```
patches applied: none (vehicle only; checkout asserted as mainline)
```

## signing

```
signing key restored
```

## gservices

```
placeholder written; package_name must match applicationId or the google-services plugin fails
```

## assemble

```
> Task :app:packageGithubReleaseResources
> Task :ai:mergeReleaseGeneratedProguardFiles
> Task :ai:exportReleaseConsumerProguardFiles
> Task :app:javaPreCompileGithubRelease
> Task :ai:bundleLibRuntimeToJarRelease
> Task :ai:prepareReleaseArtProfile
> Task :common:prepareReleaseArtProfile
> Task :document:prepareReleaseArtProfile
> Task :material3:prepareReleaseArtProfile
> Task :mediagen:prepareReleaseArtProfile
> Task :oauth:prepareReleaseArtProfile
> Task :search:prepareReleaseArtProfile
> Task :speech:prepareReleaseArtProfile
> Task :terminal:prepareReleaseArtProfile
> Task :ui:prepareReleaseArtProfile
> Task :web:prepareReleaseArtProfile
> Task :workspace:prepareReleaseArtProfile
> Task :app:parseGithubReleaseLocalResources
> Task :app:generateGithubReleaseRFile
> Task :ai:mapReleaseSourceSetPaths
> Task :ai:compileReleaseLibraryResources
> Task :ai:writeReleaseAarMetadata
> Task :common:writeReleaseAarMetadata
> Task :document:writeReleaseAarMetadata
> Task :material3:writeReleaseAarMetadata
> Task :mediagen:writeReleaseAarMetadata
> Task :oauth:writeReleaseAarMetadata
> Task :search:writeReleaseAarMetadata
> Task :speech:writeReleaseAarMetadata
> Task :terminal:writeReleaseAarMetadata
> Task :ui:writeReleaseAarMetadata
> Task :web:writeReleaseAarMetadata
> Task :workspace:writeReleaseAarMetadata
> Task :app:mergeGithubReleaseArtProfile
> Task :app:compileGithubReleaseNavigationResources
> Task :app:checkGithubReleaseAarMetadata
> Task :app:createGithubReleaseCompatibleScreenManifests
> Task :ai:extractDeepLinksRelease
> Task :ai:processReleaseManifest
> Task :app:extractDeepLinksGithubRelease
> Task :common:extractDeepLinksRelease
> Task :common:processReleaseManifest
> Task :document:extractDeepLinksRelease
> Task :document:processReleaseManifest
> Task :material3:extractDeepLinksRelease
> Task :material3:processReleaseManifest
> Task :mediagen:extractDeepLinksRelease
> Task :mediagen:processReleaseManifest
> Task :oauth:extractDeepLinksRelease
> Task :oauth:processReleaseManifest
> Task :search:extractDeepLinksRelease
> Task :search:processReleaseManifest
> Task :speech:extractDeepLinksRelease
> Task :speech:processReleaseManifest
> Task :terminal:extractDeepLinksRelease
> Task :app:checkGithubReleaseDuplicateClasses
> Task :terminal:processReleaseManifest
> Task :ui:extractDeepLinksRelease
> Task :web:extractDeepLinksRelease
> Task :ui:processReleaseManifest
> Task :workspace:extractDeepLinksRelease
> Task :web:processReleaseManifest
> Task :common:mapReleaseSourceSetPaths
> Task :common:compileReleaseLibraryResources
> Task :workspace:processReleaseManifest
> Task :document:mapReleaseSourceSetPaths
> Task :document:compileReleaseLibraryResources
> Task :material3:mapReleaseSourceSetPaths
> Task :material3:compileReleaseLibraryResources
> Task :mediagen:mapReleaseSourceSetPaths
> Task :mediagen:compileReleaseLibraryResources
> Task :oauth:mapReleaseSourceSetPaths
> Task :oauth:compileReleaseLibraryResources
> Task :search:mapReleaseSourceSetPaths
> Task :search:compileReleaseLibraryResources
> Task :speech:mapReleaseSourceSetPaths
> Task :speech:compileReleaseLibraryResources
> Task :terminal:mapReleaseSourceSetPaths
> Task :terminal:compileReleaseLibraryResources
> Task :ui:mapReleaseSourceSetPaths
> Task :ui:compileReleaseLibraryResources
> Task :web:mapReleaseSourceSetPaths
> Task :web:compileReleaseLibraryResources
> Task :workspace:mapReleaseSourceSetPaths
> Task :workspace:compileReleaseLibraryResources
> Task :common:bundleLibRuntimeToJarRelease
> Task :document:bundleLibRuntimeToJarRelease
> Task :material3:bundleLibRuntimeToJarRelease
> Task :mediagen:bundleLibRuntimeToJarRelease
> Task :oauth:bundleLibRuntimeToJarRelease
> Task :speech:bundleLibRuntimeToJarRelease
> Task :terminal:bundleLibRuntimeToJarRelease
> Task :ui:bundleLibRuntimeToJarRelease
> Task :web:bundleLibRuntimeToJarRelease
> Task :workspace:bundleLibRuntimeToJarRelease
> Task :app:extractProguardFiles
> Task :ai:processReleaseJavaRes
> Task :common:processReleaseJavaRes
> Task :document:processReleaseJavaRes
> Task :material3:processReleaseJavaRes
> Task :app:processGithubReleaseMainManifest
> Task :mediagen:processReleaseJavaRes
> Task :oauth:processReleaseJavaRes
> Task :speech:processReleaseJavaRes
> Task :terminal:processReleaseJavaRes NO-SOURCE
> Task :ui:processReleaseJavaRes
> Task :web:processReleaseJavaRes
> Task :workspace:processReleaseJavaRes
> Task :app:processGithubReleaseManifest
> Task :app:mergeGithubReleaseStartupProfile
> Task :ai:generateReleaseAssets UP-TO-DATE
> Task :ai:mergeReleaseAssets
> Task :app:generateGithubReleaseAssets UP-TO-DATE
> Task :common:generateReleaseAssets UP-TO-DATE
> Task :app:processGithubReleaseManifestForPackage
> Task :document:generateReleaseAssets UP-TO-DATE
> Task :common:mergeReleaseAssets
> Task :material3:generateReleaseAssets UP-TO-DATE
> Task :document:mergeReleaseAssets
> Task :mediagen:generateReleaseAssets UP-TO-DATE
> Task :material3:mergeReleaseAssets
> Task :oauth:generateReleaseAssets UP-TO-DATE
> Task :mediagen:mergeReleaseAssets
> Task :search:generateReleaseAssets UP-TO-DATE
> Task :oauth:mergeReleaseAssets
> Task :speech:generateReleaseAssets UP-TO-DATE
> Task :search:mergeReleaseAssets
> Task :terminal:generateReleaseAssets UP-TO-DATE
> Task :speech:mergeReleaseAssets
> Task :ui:generateReleaseAssets UP-TO-DATE
> Task :terminal:mergeReleaseAssets
> Task :web:generateReleaseAssets UP-TO-DATE
> Task :ui:mergeReleaseAssets
> Task :workspace:generateReleaseAssets UP-TO-DATE
> Task :web:mergeReleaseAssets
> Task :ai:extractProguardFiles
> Task :workspace:mergeReleaseAssets
> Task :common:createFullJarRelease
> Task :common:extractProguardFiles
> Task :app:mergeGithubReleaseAssets
> Task :app:compressGithubReleaseAssets
> Task :common:prepareLintJarForPublish
> Task :common:checkReleaseAarMetadata
> Task :common:extractDeepLinksForAarRelease
> Task :app:mergeGithubReleaseResources
> Task :common:generateReleaseLintModel

> Task :search:compileReleaseKotlin
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/search/src/main/java/me/rerere/search/GrokSearchService.kt:136:74 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/search/src/main/java/me/rerere/search/LinkUpService.kt:107:74 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/search/src/main/java/me/rerere/search/LinkUpService.kt:151:74 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/search/src/main/java/me/rerere/search/MetasoSearchService.kt:76:44 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/search/src/main/java/me/rerere/search/MetasoSearchService.kt:97:46 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/search/src/main/java/me/rerere/search/PerplexitySearchService.kt:117:74 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/search/src/main/java/me/rerere/search/RikkaHubSearchService.kt:85:74 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/search/src/main/java/me/rerere/search/SearXNGService.kt:114:46 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/search/src/main/java/me/rerere/search/ZhipuSearchService.kt:75:44 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/search/src/main/java/me/rerere/search/ZhipuSearchService.kt:95:38 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.

> Task :search:compileReleaseJavaWithJavac NO-SOURCE
> Task :search:mergeReleaseGeneratedProguardFiles
> Task :search:exportReleaseConsumerProguardFiles
> Task :ai:generateReleaseLintVitalModel
> Task :search:bundleLibCompileToJarRelease
> Task :search:bundleLibRuntimeToJarRelease
> Task :search:processReleaseJavaRes
> Task :common:mergeReleaseConsumerProguardFiles
> Task :common:mergeReleaseJavaResource
> Task :common:writeReleaseLintModelMetadata
> Task :ai:prepareLintJarForPublish
> Task :ai:createFullJarRelease
> Task :ai:generateReleaseLintModel
> Task :document:createFullJarRelease
> Task :document:extractProguardFiles
> Task :document:generateReleaseLintModel
> Task :document:prepareLintJarForPublish
> Task :material3:createFullJarRelease
> Task :material3:extractProguardFiles
> Task :material3:generateReleaseLintModel
> Task :material3:prepareLintJarForPublish
> Task :mediagen:createFullJarRelease
> Task :mediagen:extractProguardFiles
> Task :mediagen:generateReleaseLintModel
> Task :mediagen:prepareLintJarForPublish
> Task :oauth:createFullJarRelease
> Task :oauth:extractProguardFiles
> Task :oauth:generateReleaseLintModel
> Task :oauth:prepareLintJarForPublish
> Task :search:createFullJarRelease
> Task :search:extractProguardFiles
> Task :search:generateReleaseLintModel
> Task :search:prepareLintJarForPublish
> Task :speech:createFullJarRelease
> Task :speech:extractProguardFiles
> Task :common:extractReleaseAnnotations
> Task :common:syncReleaseLibJars
> Task :common:bundleReleaseLocalLintAar
> Task :speech:generateReleaseLintModel
> Task :speech:prepareLintJarForPublish
> Task :terminal:createFullJarRelease
> Task :terminal:extractProguardFiles
> Task :terminal:generateReleaseLintModel
> Task :terminal:prepareLintJarForPublish
> Task :ui:createFullJarRelease
> Task :ui:extractProguardFiles
> Task :ui:generateReleaseLintModel
> Task :ui:prepareLintJarForPublish
> Task :web:createFullJarRelease
> Task :web:extractProguardFiles
> Task :web:generateReleaseLintModel
> Task :web:prepareLintJarForPublish
> Task :workspace:createFullJarRelease
> Task :workspace:extractProguardFiles
> Task :workspace:generateReleaseLintModel
> Task :workspace:prepareLintJarForPublish
> Task :search:checkReleaseAarMetadata
> Task :search:extractDeepLinksForAarRelease
> Task :search:extractReleaseAnnotations
> Task :search:mergeReleaseConsumerProguardFiles
> Task :search:mergeReleaseJavaResource
> Task :app:processGithubReleaseResources
> Task :ai:checkReleaseAarMetadata
> Task :ai:extractDeepLinksForAarRelease
> Task :search:syncReleaseLibJars
> Task :ai:extractReleaseAnnotations
> Task :ai:mergeReleaseConsumerProguardFiles
> Task :search:bundleReleaseLocalLintAar
> Task :ai:mergeReleaseJavaResource
> Task :web:checkReleaseAarMetadata
> Task :web:extractDeepLinksForAarRelease
> Task :ai:syncReleaseLibJars
> Task :ai:bundleReleaseLocalLintAar
> Task :web:mergeReleaseConsumerProguardFiles
> Task :web:extractReleaseAnnotations
> Task :document:checkReleaseAarMetadata
> Task :document:extractDeepLinksForAarRelease
> Task :document:extractReleaseAnnotations
> Task :document:mergeReleaseConsumerProguardFiles
> Task :web:mergeReleaseJavaResource
> Task :document:mergeReleaseJavaResource
> Task :web:syncReleaseLibJars
> Task :web:bundleReleaseLocalLintAar
> Task :document:syncReleaseLibJars
> Task :document:bundleReleaseLocalLintAar
> Task :speech:extractDeepLinksForAarRelease
> Task :speech:extractReleaseAnnotations
> Task :speech:mergeReleaseConsumerProguardFiles
> Task :speech:checkReleaseAarMetadata
> Task :speech:mergeReleaseJavaResource
> Task :mediagen:checkReleaseAarMetadata
> Task :mediagen:extractDeepLinksForAarRelease
> Task :mediagen:extractReleaseAnnotations
> Task :mediagen:mergeReleaseConsumerProguardFiles
> Task :speech:syncReleaseLibJars
> Task :mediagen:mergeReleaseJavaResource
> Task :speech:bundleReleaseLocalLintAar
> Task :mediagen:syncReleaseLibJars
> Task :mediagen:bundleReleaseLocalLintAar
> Task :material3:checkReleaseAarMetadata
> Task :material3:extractDeepLinksForAarRelease
> Task :material3:mergeReleaseConsumerProguardFiles
> Task :material3:extractReleaseAnnotations
> Task :material3:mergeReleaseJavaResource
> Task :ui:checkReleaseAarMetadata
> Task :ui:extractDeepLinksForAarRelease
> Task :material3:syncReleaseLibJars
> Task :material3:bundleReleaseLocalLintAar
> Task :ui:mergeReleaseConsumerProguardFiles
> Task :ui:mergeReleaseJavaResource
> Task :workspace:checkReleaseAarMetadata
> Task :workspace:extractDeepLinksForAarRelease
> Task :ui:extractReleaseAnnotations
> Task :ui:syncReleaseLibJars
> Task :ui:bundleReleaseLocalLintAar
> Task :workspace:extractReleaseAnnotations
> Task :workspace:mergeReleaseConsumerProguardFiles
> Task :workspace:mergeReleaseJavaResource
> Task :terminal:checkReleaseAarMetadata
> Task :terminal:extractDeepLinksForAarRelease
> Task :workspace:syncReleaseLibJars
> Task :terminal:extractReleaseAnnotations
> Task :terminal:mergeReleaseConsumerProguardFiles
> Task :workspace:bundleReleaseLocalLintAar
> Task :terminal:mergeReleaseJavaResource
> Task :terminal:syncReleaseLibJars
> Task :oauth:checkReleaseAarMetadata
> Task :terminal:bundleReleaseLocalLintAar
> Task :oauth:extractDeepLinksForAarRelease
> Task :oauth:mergeReleaseConsumerProguardFiles
> Task :oauth:extractReleaseAnnotations
> Task :oauth:mergeReleaseJavaResource
> Task :ai:writeReleaseLintModelMetadata
> Task :oauth:syncReleaseLibJars
> Task :oauth:bundleReleaseLocalLintAar
> Task :common:lintVitalAnalyzeRelease
> Task :document:writeReleaseLintModelMetadata
> Task :app:kspGithubReleaseKotlin
> Task :ai:lintVitalAnalyzeRelease
> Task :document:lintVitalAnalyzeRelease
> Task :material3:writeReleaseLintModelMetadata
> Task :material3:lintVitalAnalyzeRelease
> Task :mediagen:writeReleaseLintModelMetadata
> Task :mediagen:lintVitalAnalyzeRelease
> Task :oauth:writeReleaseLintModelMetadata
> Task :oauth:lintVitalAnalyzeRelease
> Task :search:writeReleaseLintModelMetadata
> Task :speech:writeReleaseLintModelMetadata
> Task :terminal:lintVitalAnalyzeRelease
> Task :terminal:writeReleaseLintModelMetadata
> Task :search:lintVitalAnalyzeRelease
> Task :ui:writeReleaseLintModelMetadata
> Task :web:lintVitalAnalyzeRelease
> Task :web:writeReleaseLintModelMetadata
> Task :speech:lintVitalAnalyzeRelease
> Task :workspace:writeReleaseLintModelMetadata
> Task :common:generateReleaseLintVitalModel
> Task :document:generateReleaseLintVitalModel
> Task :material3:generateReleaseLintVitalModel
> Task :mediagen:generateReleaseLintVitalModel
> Task :oauth:generateReleaseLintVitalModel
> Task :search:generateReleaseLintVitalModel
> Task :speech:generateReleaseLintVitalModel
> Task :terminal:generateReleaseLintVitalModel
> Task :ui:generateReleaseLintVitalModel
> Task :web:generateReleaseLintVitalModel
> Task :workspace:generateReleaseLintVitalModel
> Task :app:collectGithubReleaseDependencies
> Task :app:sdkGithubReleaseDependencyData
> Task :app:validateSigningGithubRelease
> Task :app:writeGithubReleaseAppMetadata
> Task :app:writeGithubReleaseSigningConfigVersions
> Task :workspace:lintVitalAnalyzeRelease
> Task :ui:lintVitalAnalyzeRelease
> Task :app:compileGithubReleaseKotlin
w: Opt-in requirement marker 'androidx.navigation3.runtime.ExperimentalNavigation3Api' is unresolved. Make sure it's present in the module dependencies.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/github/java/me/rerere/rikkahub/phoneuse/PhoneUseAccessibilityService.kt:116:62 'var isChecked: Boolean' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/RouteActivity.kt:203:33 This declaration needs opt-in. Its usage should be marked with '@coil3.annotation.ExperimentalCoilApi' or '@OptIn(coil3.annotation.ExperimentalCoilApi::class)'
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/RouteActivity.kt:205:55 This declaration needs opt-in. Its usage should be marked with '@coil3.annotation.ExperimentalCoilApi' or '@OptIn(coil3.annotation.ExperimentalCoilApi::class)'
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/datastore/SettingsExt.kt:65:33 Unnecessary safe call on a non-null receiver of type 'Uuid'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/db/migrations/MigrationUtils.kt:85:45 Cast is redundant.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/db/migrations/Migration_11_12.kt:74:33 Type argument for reified type parameter 'T' was inferred to the intersection of ['Comparable<*>' & 'Serializable']. Reification of an intersection type results in the common supertype being used. This may lead to subtle issues and an explicit type argument is encouraged. This will become an error in language version 2.6. See https://youtrack.jetbrains.com/issue/KTLC-399.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/sync/webdav/WebDavClient.kt:377:43 Unnecessary non-null assertion (!!) on a non-null receiver of type 'String'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/sync/webdav/WebDavClient.kt:381:51 Unnecessary non-null assertion (!!) on a non-null receiver of type 'String'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/AssistantPicker.kt:218:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/BackgroundTasksSheet.kt:96:22 'fun rememberModalBottomSheetState(skipPartiallyExpanded: Boolean = ..., confirmValueChange: (SheetValue) -> Boolean = ...): SheetState' is deprecated. Use rememberBottomSheetState with Hidden initial value.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/FilesPicker.kt:272:87 Unnecessary safe call on a non-null receiver of type 'WorkspaceEntity'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/ModelList.kt:722:14 This declaration is in a preview state and can be changed in a backwards-incompatible manner with a best-effort migration. Its usage should be marked with '@kotlinx.coroutines.FlowPreview' or '@OptIn(kotlinx.coroutines.FlowPreview::class)' if you accept the drawback of relying on preview API
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/WorkspaceCwdPicker.kt:128:21 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/WorkspaceSelectSheet.kt:90:13 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ai/WorkspaceSelectSheet.kt:120:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/message/ChatMessageReasoning.kt:219:53 Unnecessary non-null assertion (!!) on a non-null receiver of type 'String'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/CardGroup.kt:294:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/components/ui/UpdateCard.kt:165:29 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/assistant/detail/AssistantBasicPage.kt:494:21 'fun Slider(value: Float, onValueChange: (Float) -> Unit, modifier: Modifier = ..., enabled: Boolean = ..., valueRange: ClosedFloatingPointRange<Float> = ..., steps: Int = ..., onValueChangeFinished: (() -> Unit)? = ..., colors: SliderColors = ..., interactionSource: MutableInteractionSource = ...): Unit' is deprecated. Use the Slider overload that accepts SliderState, onValueChange, and onValueChangeFinished instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/chat/ChatPage.kt:152:30 'fun currentWindowDpSize(): DpSize' is deprecated. Going to be removed in the next version. Prefer LocalWindowInfo instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/extensions/workspace/WorkspaceTerminalSession.kt:186:71 'static field SHOW_IMPLICIT: Int' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/history/HistoryPage.kt:294:9 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/imggen/ImgGenPage.kt:548:28 'val LocalClipboardManager: ProvidableCompositionLocal<ClipboardManager>' is deprecated. Use LocalClipboard instead which supports suspend functions.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingPreferencesGeneralPage.kt:116:29 'fun Slider(value: Float, onValueChange: (Float) -> Unit, modifier: Modifier = ..., enabled: Boolean = ..., valueRange: ClosedFloatingPointRange<Float> = ..., steps: Int = ..., onValueChangeFinished: (() -> Unit)? = ..., colors: SliderColors = ..., interactionSource: MutableInteractionSource = ...): Unit' is deprecated. Use the Slider overload that accepts SliderState, onValueChange, and onValueChangeFinished instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingPreferencesGeneralPage.kt:226:29 'fun Slider(value: Float, onValueChange: (Float) -> Unit, modifier: Modifier = ..., enabled: Boolean = ..., valueRange: ClosedFloatingPointRange<Float> = ..., steps: Int = ..., onValueChangeFinished: (() -> Unit)? = ..., colors: SliderColors = ..., interactionSource: MutableInteractionSource = ...): Unit' is deprecated. Use the Slider overload that accepts SliderState, onValueChange, and onValueChangeFinished instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingPreferencesGeneralPage.kt:252:29 'fun Slider(value: Float, onValueChange: (Float) -> Unit, modifier: Modifier = ..., enabled: Boolean = ..., valueRange: ClosedFloatingPointRange<Float> = ..., steps: Int = ..., onValueChangeFinished: (() -> Unit)? = ..., colors: SliderColors = ..., interactionSource: MutableInteractionSource = ...): Unit' is deprecated. Use the Slider overload that accepts SliderState, onValueChange, and onValueChangeFinished instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingPreferencesGeneralPage.kt:275:25 'fun Slider(value: Float, onValueChange: (Float) -> Unit, modifier: Modifier = ..., enabled: Boolean = ..., valueRange: ClosedFloatingPointRange<Float> = ..., steps: Int = ..., onValueChangeFinished: (() -> Unit)? = ..., colors: SliderColors = ..., interactionSource: MutableInteractionSource = ...): Unit' is deprecated. Use the Slider overload that accepts SliderState, onValueChange, and onValueChangeFinished instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingPreferencesUIPage.kt:162:25 'fun Slider(value: Float, onValueChange: (Float) -> Unit, modifier: Modifier = ..., enabled: Boolean = ..., valueRange: ClosedFloatingPointRange<Float> = ..., steps: Int = ..., onValueChangeFinished: (() -> Unit)? = ..., colors: SliderColors = ..., interactionSource: MutableInteractionSource = ...): Unit' is deprecated. Use the Slider overload that accepts SliderState, onValueChange, and onValueChangeFinished instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingPreferencesUIPage.kt:320:25 'fun Slider(value: Float, onValueChange: (Float) -> Unit, modifier: Modifier = ..., enabled: Boolean = ..., valueRange: ClosedFloatingPointRange<Float> = ..., steps: Int = ..., onValueChangeFinished: (() -> Unit)? = ..., colors: SliderColors = ..., interactionSource: MutableInteractionSource = ...): Unit' is deprecated. Use the Slider overload that accepts SliderState, onValueChange, and onValueChangeFinished instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingThemePage.kt:323:5 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingThemePage.kt:590:21 'fun Slider(value: Float, onValueChange: (Float) -> Unit, modifier: Modifier = ..., enabled: Boolean = ..., valueRange: ClosedFloatingPointRange<Float> = ..., steps: Int = ..., onValueChangeFinished: (() -> Unit)? = ..., colors: SliderColors = ..., interactionSource: MutableInteractionSource = ...): Unit' is deprecated. Use the Slider overload that accepts SliderState, onValueChange, and onValueChangeFinished instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingThemePage.kt:601:21 'fun Slider(value: Float, onValueChange: (Float) -> Unit, modifier: Modifier = ..., enabled: Boolean = ..., valueRange: ClosedFloatingPointRange<Float> = ..., steps: Int = ..., onValueChangeFinished: (() -> Unit)? = ..., colors: SliderColors = ..., interactionSource: MutableInteractionSource = ...): Unit' is deprecated. Use the Slider overload that accepts SliderState, onValueChange, and onValueChangeFinished instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingThemePage.kt:612:21 'fun Slider(value: Float, onValueChange: (Float) -> Unit, modifier: Modifier = ..., enabled: Boolean = ..., valueRange: ClosedFloatingPointRange<Float> = ..., steps: Int = ..., onValueChangeFinished: (() -> Unit)? = ..., colors: SliderColors = ..., interactionSource: MutableInteractionSource = ...): Unit' is deprecated. Use the Slider overload that accepts SliderState, onValueChange, and onValueChangeFinished instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/SettingWebPage.kt:79:28 'val LocalClipboardManager: ProvidableCompositionLocal<ClipboardManager>' is deprecated. Use LocalClipboard instead which supports suspend functions.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/setting/components/QuotaQueryOption.kt:176:95 Cast is redundant.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/share/handler/ShareHandlerPage.kt:98:21 'fun ListItem(headlineContent: ComposableFunction0<Unit>, modifier: Modifier = ..., overlineContent: ComposableFunction0<Unit>? = ..., supportingContent: ComposableFunction0<Unit>? = ..., leadingContent: ComposableFunction0<Unit>? = ..., trailingContent: ComposableFunction0<Unit>? = ..., colors: ListItemColors = ..., tonalElevation: Dp = ..., shadowElevation: Dp = ...): Unit' is deprecated. Use the overload where `headlineContent` is now a trailing `content` lambda.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/utils/ContextUtil.kt:85:16 'fun unsafeCheckOpNoThrow(p0: String, p1: Int, p2: String): Int' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/utils/ContextUtil.kt:203:49 'static field ACTION_MEDIA_SCANNER_SCAN_FILE: String' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/utils/ContextUtil.kt:256:49 'static field ACTION_MEDIA_SCANNER_SCAN_FILE: String' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/web/NsdServiceRegistrar.kt:118:41 'val connectionInfo: WifiInfo!' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/web/NsdServiceRegistrar.kt:119:35 'val ipAddress: Int' is deprecated. Deprecated in Java.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/web/routes/FilesRoutes.kt:69:26 'val dispose: () -> Unit' is deprecated. Use release instead.

> Task :app:processGithubReleaseJavaRes
> Task :app:mergeGithubReleaseJavaResource
> Task :app:compileGithubReleaseJavaWithJavac
> Task :app:mergeGithubReleaseGeneratedProguardFiles
> Task :app:generateGithubReleaseLintVitalReportModel
> Task :app:expandGithubReleaseArtProfileWildcards
> Task :app:lintVitalAnalyzeGithubRelease
> Task :app:minifyGithubReleaseWithR8
> Task :app:lintVitalReportGithubRelease
> Task :app:lintVitalGithubRelease
> Task :app:convertShrunkResourcesToBinaryGithubRelease
> Task :app:optimizeGithubReleaseResources
> Task :app:compileGithubReleaseArtProfile
> Task :app:packageGithubRelease
> Task :app:assembleGithubRelease
> Task :app:createGithubReleaseApkListingFileRedirect

[Incubating] Problems report is available at: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/build/reports/problems/problems-report.html

BUILD SUCCESSFUL in 10m 24s
512 actionable tasks: 512 executed
Configuration cache entry stored.
```

## publish

```
https://github.com/thekidwhodoshit/ai-stack-compat/releases/tag/rikkahub/3.3.4-p3539c7a6
```

