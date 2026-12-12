# rikkahub

- run: 48961891171, attempt 1
- at: 2026-12-12T10:23:44Z
- upstream tag: 3.3.4
- result: success

## resolve

```
upstream tag: 3.3.4
patch id:    p048d88f2
release tag: rikkahub/3.3.4-p048d88f2
```

## patch

```
registered upstream/app/src/main/java/me/rerere/rikkahub/data/ai/tools/ChatToolFactory.kt
suffixed upstream/app/build.gradle.kts
captured upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/ChatCompletionsAPI.kt
labelled upstream/app/src/main/AndroidManifest.xml
settings upstream/app/src/main/java/me/rerere/rikkahub/data/model/Assistant.kt
ui upstream/app/src/main/java/me/rerere/rikkahub/ui/pages/assistant/detail/AssistantBasicPage.kt
patches applied:
 .../providers/openai/ChatCompletionsAPI.kt         | 10 +++-
 ai/src/main/java/me/rerere/ai/util/RequestLog.kt   | 31 ++++++++++++
 app/build.gradle.kts                               |  2 +
 app/src/main/AndroidManifest.xml                   |  2 +-
 .../rikkahub/data/ai/tools/ChatToolFactory.kt      |  3 ++
 .../me/rerere/rikkahub/data/model/Assistant.kt     |  5 ++
 .../pages/assistant/detail/AssistantBasicPage.kt   | 55 ++++++++++++++++++++++
 7 files changed, 106 insertions(+), 2 deletions(-)
```

## signing

```
signing key restored
```

## gservices

```
placeholder written; package_name must match the patched applicationId (me.rerere.rikkahub.compat) or the google-services plugin fails
```

## assemble

```
> Task :app:compileGithubReleaseNavigationResources
> Task :app:checkGithubReleaseAarMetadata
> Task :app:createGithubReleaseCompatibleScreenManifests
> Task :ai:extractDeepLinksRelease
> Task :app:parseGithubReleaseLocalResources
> Task :app:generateGithubReleaseRFile
> Task :app:extractDeepLinksGithubRelease
> Task :common:extractDeepLinksRelease
> Task :common:processReleaseManifest
> Task :document:extractDeepLinksRelease
> Task :ai:processReleaseManifest
> Task :material3:extractDeepLinksRelease
> Task :document:processReleaseManifest
> Task :mediagen:extractDeepLinksRelease
> Task :mediagen:processReleaseManifest
> Task :material3:processReleaseManifest
> Task :oauth:extractDeepLinksRelease
> Task :search:extractDeepLinksRelease
> Task :oauth:processReleaseManifest
> Task :search:processReleaseManifest
> Task :speech:extractDeepLinksRelease
> Task :terminal:extractDeepLinksRelease
> Task :speech:processReleaseManifest
> Task :ui:extractDeepLinksRelease
> Task :ui:processReleaseManifest
> Task :web:extractDeepLinksRelease
> Task :terminal:processReleaseManifest
> Task :workspace:extractDeepLinksRelease
> Task :web:processReleaseManifest
> Task :common:mapReleaseSourceSetPaths
> Task :common:compileReleaseLibraryResources
> Task :document:mapReleaseSourceSetPaths
> Task :document:compileReleaseLibraryResources
> Task :workspace:processReleaseManifest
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
> Task :common:processReleaseJavaRes
> Task :document:processReleaseJavaRes
> Task :app:processGithubReleaseMainManifest
> Task :material3:processReleaseJavaRes
> Task :mediagen:processReleaseJavaRes
> Task :oauth:processReleaseJavaRes
> Task :speech:processReleaseJavaRes
> Task :terminal:processReleaseJavaRes NO-SOURCE
> Task :ui:processReleaseJavaRes
> Task :app:processGithubReleaseManifest
> Task :web:processReleaseJavaRes
> Task :app:processGithubReleaseManifestForPackage
> Task :workspace:processReleaseJavaRes
> Task :ai:generateReleaseAssets UP-TO-DATE
> Task :ai:mergeReleaseAssets
> Task :app:generateGithubReleaseAssets UP-TO-DATE
> Task :common:generateReleaseAssets UP-TO-DATE
> Task :common:mergeReleaseAssets
> Task :document:generateReleaseAssets UP-TO-DATE
> Task :document:mergeReleaseAssets
> Task :material3:generateReleaseAssets UP-TO-DATE
> Task :app:mergeGithubReleaseStartupProfile
> Task :mediagen:generateReleaseAssets UP-TO-DATE
> Task :material3:mergeReleaseAssets
> Task :oauth:generateReleaseAssets UP-TO-DATE
> Task :oauth:mergeReleaseAssets
> Task :search:generateReleaseAssets UP-TO-DATE
> Task :mediagen:mergeReleaseAssets
> Task :speech:generateReleaseAssets UP-TO-DATE
> Task :speech:mergeReleaseAssets
> Task :terminal:generateReleaseAssets UP-TO-DATE
> Task :search:mergeReleaseAssets
> Task :ui:generateReleaseAssets UP-TO-DATE
> Task :terminal:mergeReleaseAssets
> Task :web:generateReleaseAssets UP-TO-DATE
> Task :ui:mergeReleaseAssets
> Task :workspace:generateReleaseAssets UP-TO-DATE
> Task :workspace:mergeReleaseAssets
> Task :web:mergeReleaseAssets
> Task :ai:extractProguardFiles
> Task :common:createFullJarRelease
> Task :common:extractProguardFiles
> Task :app:mergeGithubReleaseAssets
> Task :app:compressGithubReleaseAssets
> Task :common:prepareLintJarForPublish
> Task :common:checkReleaseAarMetadata
> Task :common:extractDeepLinksForAarRelease
> Task :common:generateReleaseLintModel
> Task :common:mergeReleaseConsumerProguardFiles
> Task :common:extractReleaseAnnotations
> Task :common:writeReleaseLintModelMetadata
> Task :ai:prepareLintJarForPublish
> Task :document:createFullJarRelease
> Task :document:extractProguardFiles
> Task :document:generateReleaseLintModel
> Task :document:prepareLintJarForPublish

> Task :ai:compileReleaseKotlin
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/claude/ClaudeProvider.kt:257:78 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/claude/ClaudeProvider.kt:260:40 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/claude/ClaudeProvider.kt:313:86 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/claude/ClaudeProvider.kt:316:36 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/google/GoogleProvider.kt:152:41 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/google/GoogleProvider.kt:217:86 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/google/GoogleProvider.kt:220:36 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/ChatCompletionsAPI.kt:111:42 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/ChatCompletionsAPI.kt:118:36 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/OpenAIProvider.kt:73:78 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/OpenAIProvider.kt:76:40 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/OpenAIProvider.kt:163:82 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/OpenAIProvider.kt:166:36 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/OpenAIProvider.kt:211:60 Redundant call of conversion method.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/OpenAIProvider.kt:225:82 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/OpenAIProvider.kt:296:78 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/provider/providers/openai/OpenAIProvider.kt:350:74 Unnecessary safe call on a non-null receiver of type 'ResponseBody'.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/ui/Message.kt:303:30 'data class ToolCall : UIMessagePart' is deprecated. Use UIMessagePart.Tool instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/ui/Message.kt:304:30 'data class ToolResult : UIMessagePart' is deprecated. Use UIMessagePart.Tool instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/ui/Message.kt:305:30 'data object Search : UIMessagePart' is deprecated. Deprecated.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/ui/UIMessagePart.kt:140:26 'data class ToolCall : UIMessagePart' is deprecated. Use UIMessagePart.Tool instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/ui/UIMessagePart.kt:140:37 'data class ToolCall : UIMessagePart' is deprecated. Use UIMessagePart.Tool instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/ui/UIMessagePart.kt:141:20 'constructor(toolCallId: String, toolName: String, arguments: String, approvalState: ToolApprovalState = ..., metadata: JsonObject? = ...): UIMessagePart.ToolCall' is deprecated. Use UIMessagePart.Tool instead.
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/ai/src/main/java/me/rerere/ai/util/ErrorParser.kt:46:9 'when' is exhaustive so 'else' is redundant here.

> Task :material3:createFullJarRelease
> Task :material3:extractProguardFiles
> Task :common:mergeReleaseJavaResource
> Task :common:syncReleaseLibJars
> Task :common:bundleReleaseLocalLintAar
> Task :material3:generateReleaseLintModel
> Task :material3:prepareLintJarForPublish
> Task :mediagen:extractProguardFiles
> Task :mediagen:createFullJarRelease
> Task :mediagen:prepareLintJarForPublish
> Task :oauth:createFullJarRelease
> Task :oauth:extractProguardFiles
> Task :oauth:generateReleaseLintModel
> Task :oauth:prepareLintJarForPublish
> Task :mediagen:generateReleaseLintModel
> Task :search:extractProguardFiles
> Task :speech:createFullJarRelease
> Task :speech:extractProguardFiles
> Task :search:prepareLintJarForPublish
> Task :speech:prepareLintJarForPublish
> Task :terminal:createFullJarRelease
> Task :terminal:extractProguardFiles
> Task :terminal:generateReleaseLintModel
> Task :ai:processReleaseJavaRes
> Task :terminal:prepareLintJarForPublish
> Task :speech:generateReleaseLintModel
> Task :ui:createFullJarRelease
> Task :ui:prepareLintJarForPublish
> Task :ui:extractProguardFiles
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
> Task :ai:checkReleaseAarMetadata
> Task :ai:extractDeepLinksForAarRelease
> Task :ai:extractReleaseAnnotations
> Task :ai:mergeReleaseJavaResource
> Task :web:checkReleaseAarMetadata
> Task :web:extractDeepLinksForAarRelease
> Task :web:extractReleaseAnnotations
> Task :web:mergeReleaseConsumerProguardFiles
> Task :ui:generateReleaseLintModel
> Task :web:mergeReleaseJavaResource
> Task :web:syncReleaseLibJars
> Task :web:bundleReleaseLocalLintAar
> Task :ai:compileReleaseJavaWithJavac
> Task :document:checkReleaseAarMetadata
> Task :ai:mergeReleaseGeneratedProguardFiles
> Task :ai:bundleLibCompileToJarRelease
> Task :ai:exportReleaseConsumerProguardFiles
> Task :ai:bundleLibRuntimeToJarRelease
> Task :ai:generateReleaseLintVitalModel
> Task :ai:createFullJarRelease
> Task :ai:generateReleaseLintModel
> Task :search:extractReleaseAnnotations
> Task :ai:mergeReleaseConsumerProguardFiles
> Task :app:mergeGithubReleaseResources
> Task :ai:syncReleaseLibJars
> Task :ai:bundleReleaseLocalLintAar
> Task :document:extractDeepLinksForAarRelease
> Task :document:extractReleaseAnnotations
> Task :document:mergeReleaseConsumerProguardFiles
> Task :document:mergeReleaseJavaResource
> Task :document:syncReleaseLibJars
> Task :document:bundleReleaseLocalLintAar
> Task :speech:checkReleaseAarMetadata
> Task :speech:extractDeepLinksForAarRelease
> Task :speech:extractReleaseAnnotations
> Task :speech:mergeReleaseConsumerProguardFiles
> Task :speech:mergeReleaseJavaResource
> Task :speech:syncReleaseLibJars
> Task :speech:bundleReleaseLocalLintAar
> Task :mediagen:checkReleaseAarMetadata
> Task :mediagen:extractDeepLinksForAarRelease
> Task :mediagen:extractReleaseAnnotations
> Task :mediagen:mergeReleaseConsumerProguardFiles
> Task :mediagen:mergeReleaseJavaResource
> Task :mediagen:syncReleaseLibJars
> Task :mediagen:bundleReleaseLocalLintAar
> Task :material3:checkReleaseAarMetadata
> Task :material3:extractDeepLinksForAarRelease
> Task :material3:extractReleaseAnnotations
> Task :material3:mergeReleaseConsumerProguardFiles
> Task :material3:mergeReleaseJavaResource
> Task :material3:syncReleaseLibJars
> Task :material3:bundleReleaseLocalLintAar
> Task :ui:checkReleaseAarMetadata
> Task :ui:extractDeepLinksForAarRelease
> Task :ui:extractReleaseAnnotations
> Task :ui:mergeReleaseConsumerProguardFiles
> Task :ui:mergeReleaseJavaResource
> Task :ui:syncReleaseLibJars
> Task :ui:bundleReleaseLocalLintAar
> Task :workspace:checkReleaseAarMetadata
> Task :workspace:extractDeepLinksForAarRelease
> Task :workspace:extractReleaseAnnotations
> Task :workspace:mergeReleaseConsumerProguardFiles
> Task :workspace:mergeReleaseJavaResource
> Task :workspace:syncReleaseLibJars
> Task :workspace:bundleReleaseLocalLintAar
> Task :terminal:checkReleaseAarMetadata
> Task :terminal:extractDeepLinksForAarRelease
> Task :terminal:extractReleaseAnnotations
> Task :terminal:mergeReleaseConsumerProguardFiles
> Task :terminal:mergeReleaseJavaResource
> Task :terminal:syncReleaseLibJars
> Task :terminal:bundleReleaseLocalLintAar
> Task :oauth:checkReleaseAarMetadata
> Task :oauth:extractDeepLinksForAarRelease
> Task :oauth:extractReleaseAnnotations
> Task :oauth:mergeReleaseConsumerProguardFiles
> Task :oauth:mergeReleaseJavaResource
> Task :oauth:syncReleaseLibJars
> Task :oauth:bundleReleaseLocalLintAar
> Task :ai:writeReleaseLintModelMetadata
> Task :app:processGithubReleaseResources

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
> Task :search:bundleLibCompileToJarRelease
> Task :common:lintVitalAnalyzeRelease
> Task :search:bundleLibRuntimeToJarRelease
> Task :search:processReleaseJavaRes
> Task :search:createFullJarRelease
> Task :search:generateReleaseLintModel
> Task :search:mergeReleaseConsumerProguardFiles
> Task :search:mergeReleaseJavaResource
> Task :search:syncReleaseLibJars
> Task :search:bundleReleaseLocalLintAar
> Task :document:writeReleaseLintModelMetadata
> Task :ai:lintVitalAnalyzeRelease
> Task :document:lintVitalAnalyzeRelease
> Task :material3:writeReleaseLintModelMetadata
> Task :material3:lintVitalAnalyzeRelease
> Task :mediagen:writeReleaseLintModelMetadata
> Task :mediagen:lintVitalAnalyzeRelease
> Task :oauth:writeReleaseLintModelMetadata
> Task :app:kspGithubReleaseKotlin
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
w: file:///home/runner/work/ai-stack-compat/ai-stack-compat/upstream/app/src/main/java/me/rerere/rikkahub/data/ai/tools/SubAgentTools.kt:201:54 The corresponding parameter in the supertype 'AgentHooks' is named 'messages'. This may cause problems when calling this function with named arguments.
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

BUILD SUCCESSFUL in 9m 54s
512 actionable tasks: 512 executed
Configuration cache entry stored.
```

## publish

```
https://github.com/thekidwhodoshit/ai-stack-compat/releases/tag/rikkahub/3.3.4-p048d88f2
```

