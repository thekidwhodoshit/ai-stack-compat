# searchmob

- run: 48990370328, attempt 1
- at: 2026-12-12T15:18:57Z
- upstream tag: v26.11.02
- result: success

## resolve

```
upstream tag: v26.11.02
upstream commit: e9ee5a414f4781a0b95b153bb3347bed1d9ba5a2
```

## patch

```
patch applied:
 app/src/main/java/org/searchmob/server/SearchResult.kt | 1 +
 app/src/main/java/org/searchmob/server/SearchServer.kt | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)
```

## signing

```
signing keystore restored
```

## assemble

```
yes: standard output: Broken pipe
Loading package information...                                                  Loading local repository...                                                     [                                       ] 3% Loading local repository...        [                                       ] 3% Fetch remote repository...         [=                                      ] 3% Fetch remote repository...         [=                                      ] 4% Fetch remote repository...         [=                                      ] 5% Fetch remote repository...         [==                                     ] 5% Fetch remote repository...         [==                                     ] 6% Fetch remote repository...         [==                                     ] 7% Fetch remote repository...         [==                                     ] 7% Computing updates...               [===                                    ] 8% Computing updates...               [===                                    ] 10% Computing updates...              [=======================================] 100% Computing updates...             

Fetching distribution.
Downloading https://services.gradle.org/distributions/gradle-9.8.2-bin.zip
..............10%..............20%...............30%..............40%...............50%..............60%...............70%..............80%...............90%..............100%
To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/9.8.2/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 
Calculating task graph as no cached configuration is available for tasks: assembleDebug

> Configure project :app
WARNING: The option setting 'android.builtInKotlin=false' is deprecated.
The current default is 'true'.
It will be removed in version 10.0 of the Android Gradle plugin.
Add android.sync.suppressAgpWarnings=UNSUPPORTED_PROJECT_OPTION_USE to the gradle.properties file to suppress this warning.
WARNING: The option setting 'android.newDsl=false' is deprecated.
The current default is 'true'.
It will be removed in version 10.0 of the Android Gradle plugin.
Add android.sync.suppressAgpWarnings=UNSUPPORTED_PROJECT_OPTION_USE to the gradle.properties file to suppress this warning.
WARNING: API 'applicationVariants' is obsolete and has been replaced with 'AndroidComponentsExtension'.
It will be removed in version 10.0 of the Android Gradle plugin.
The legacy variant API is disabled by default in AGP 9.0, but can be re-enabled by adding 
    android.newDsl=false
to this project's gradle.properties file.
For more information, see http://developer.android.com/build/r/new-dsl.

To determine what is calling applicationVariants, use -Pandroid.debug.obsoleteApi=true on the command line to display more information.
Add android.sync.suppressAgpWarnings=DEPRECATED_DSL to the gradle.properties file to suppress this warning.
WARNING: API 'testVariants' is obsolete and has been replaced with 'AndroidComponentsExtension'.
It will be removed in version 10.0 of the Android Gradle plugin.
The legacy variant API is disabled by default in AGP 9.0, but can be re-enabled by adding 
    android.newDsl=false
to this project's gradle.properties file.
For more information, see http://developer.android.com/build/r/new-dsl.

To determine what is calling testVariants, use -Pandroid.debug.obsoleteApi=true on the command line to display more information.
Add android.sync.suppressAgpWarnings=DEPRECATED_DSL to the gradle.properties file to suppress this warning.
WARNING: API 'unitTestVariants' is obsolete and has been replaced with 'AndroidComponentsExtension'.
It will be removed in version 10.0 of the Android Gradle plugin.
The legacy variant API is disabled by default in AGP 9.0, but can be re-enabled by adding 
    android.newDsl=false
to this project's gradle.properties file.
For more information, see http://developer.android.com/build/r/new-dsl.

To determine what is calling unitTestVariants, use -Pandroid.debug.obsoleteApi=true on the command line to display more information.
Add android.sync.suppressAgpWarnings=DEPRECATED_DSL to the gradle.properties file to suppress this warning.
w: file:///home/runner/work/ai-stack/ai-stack/upstream/app/build.gradle.kts:62:1: 'fun Project.android(configure: Action<BaseAppModuleExtension>): Unit' is deprecated. Replaced by com.android.build.api.dsl.ApplicationExtension.
This class is not used for the public extensions in AGP when android.newDsl=true, which is the default in AGP 9.0, and will be removed in AGP 10.0.
w: ⚠️ Deprecated 'org.jetbrains.kotlin.android' plugin usage
The 'org.jetbrains.kotlin.android' plugin in project ':app' is no longer required for Kotlin support since AGP 9.0.
Solution: Remove both `android.builtInKotlin=true` and `android.newDsl=false` from `gradle.properties`, then migrate to built-in Kotlin.
See https://kotl.in/gradle/agp-built-in-kotlin for more details.


> Task :app:generateDebugAssets UP-TO-DATE
> Task :app:preBuild UP-TO-DATE
> Task :app:checkKotlinGradlePluginConfigurationErrors SKIPPED
> Task :app:preDebugBuild UP-TO-DATE
> Task :app:mergeDebugNativeDebugMetadata NO-SOURCE
> Task :app:generateDebugResources
> Task :app:packageDebugResources
> Task :app:processDebugNavigationResources
> Task :app:javaPreCompileDebug
> Task :app:mergeDebugAssets
> Task :app:generateDebugGlobalSynthetics
> Task :app:desugarDebugFileDependencies
> Task :app:parseDebugLocalResources
> Task :app:checkDebugAarMetadata
> Task :app:mapDebugSourceSetPaths
> Task :app:generateDebugRFile
> Task :app:compileDebugNavigationResources
> Task :app:compressDebugAssets
> Task :app:createDebugCompatibleScreenManifests
> Task :app:extractDeepLinksDebug
> Task :app:checkDebugDuplicateClasses
> Task :app:processDebugMainManifest

> Task :app:mergeDebugResources
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-pt/strings.xml:193:4: Multiple substitutions specified in non-positional format of string resource string/setup_chrome_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-pt/strings.xml:189:4: Multiple substitutions specified in non-positional format of string resource string/setup_firefox_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-zh-rCN/strings.xml:195:4: Multiple substitutions specified in non-positional format of string resource string/setup_chrome_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-zh-rCN/strings.xml:191:4: Multiple substitutions specified in non-positional format of string resource string/setup_firefox_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-bn/strings.xml:195:4: Multiple substitutions specified in non-positional format of string resource string/setup_chrome_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-bn/strings.xml:191:4: Multiple substitutions specified in non-positional format of string resource string/setup_firefox_step2. Did you mean to add the formatted="false" attribute?

> Task :app:mergeLibDexDebug
> Task :app:processDebugManifest

> Task :app:mergeDebugResources
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-ur/strings.xml:193:4: Multiple substitutions specified in non-positional format of string resource string/setup_chrome_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-fr/strings.xml:189:4: Multiple substitutions specified in non-positional format of string resource string/setup_chrome_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-fr/strings.xml:185:4: Multiple substitutions specified in non-positional format of string resource string/setup_firefox_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values/strings.xml:242:4: Multiple substitutions specified in non-positional format of string resource string/setup_chrome_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values/strings.xml:237:4: Multiple substitutions specified in non-positional format of string resource string/setup_firefox_step2. Did you mean to add the formatted="false" attribute?

> Task :app:kspDebugKotlin
> Task :app:mergeExtDexDebug
> Task :app:processDebugManifestForPackage

> Task :app:mergeDebugResources
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-hi/strings.xml:195:4: Multiple substitutions specified in non-positional format of string resource string/setup_chrome_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-hi/strings.xml:191:4: Multiple substitutions specified in non-positional format of string resource string/setup_firefox_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-b+id/strings.xml:194:4: Multiple substitutions specified in non-positional format of string resource string/setup_chrome_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-b+id/strings.xml:190:4: Multiple substitutions specified in non-positional format of string resource string/setup_firefox_step2. Did you mean to add the formatted="false" attribute?

> Task :app:mergeDebugJniLibFolders
> Task :app:mergeDebugNativeLibs

> Task :app:stripDebugDebugSymbols
Unable to strip the following libraries, packaging them as they are: libandroidx.graphics.path.so, libargon2jni.so, libargon2native.so, libdatastore_shared_counter.so, libsqlcipher.so. Run with --info option to learn more.

> Task :app:mergeDebugResources
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-ar/strings.xml:195:4: Multiple substitutions specified in non-positional format of string resource string/setup_chrome_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-ar/strings.xml:191:4: Multiple substitutions specified in non-positional format of string resource string/setup_firefox_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-es/strings.xml:194:4: Multiple substitutions specified in non-positional format of string resource string/setup_chrome_step2. Did you mean to add the formatted="false" attribute?
/home/runner/work/ai-stack/ai-stack/upstream/app/src/main/res/values-es/strings.xml:190:4: Multiple substitutions specified in non-positional format of string resource string/setup_firefox_step2. Did you mean to add the formatted="false" attribute?

> Task :app:compileDebugKotlin
> Task :app:validateSigningDebug
> Task :app:writeDebugAppMetadata
> Task :app:writeDebugSigningConfigVersions
> Task :app:processDebugResources

> Task :app:compileDebugKotlin
w: file:///home/runner/work/ai-stack/ai-stack/upstream/app/src/main/java/org/searchmob/ui/onboarding/OnboardingWizard.kt:107:21 'val LocalClipboardManager: ProvidableCompositionLocal<ClipboardManager>' is deprecated. Use LocalClipboard instead which supports suspend functions.
w: file:///home/runner/work/ai-stack/ai-stack/upstream/app/src/main/java/org/searchmob/ui/settings/SettingsScreen.kt:121:21 'val LocalClipboardManager: ProvidableCompositionLocal<ClipboardManager>' is deprecated. Use LocalClipboard instead which supports suspend functions.
w: file:///home/runner/work/ai-stack/ai-stack/upstream/app/src/main/java/org/searchmob/ui/settings/SettingsScreen.kt:885:25 'val LocalClipboardManager: ProvidableCompositionLocal<ClipboardManager>' is deprecated. Use LocalClipboard instead which supports suspend functions.
w: file:///home/runner/work/ai-stack/ai-stack/upstream/app/src/main/java/org/searchmob/ui/setup/BrowserSetupScreen.kt:88:16 'interface ClipboardManager : Any' is deprecated. Use Clipboard instead, which supports suspend functions.
w: file:///home/runner/work/ai-stack/ai-stack/upstream/app/src/main/java/org/searchmob/ui/setup/BrowserSetupScreen.kt:88:35 'val LocalClipboardManager: ProvidableCompositionLocal<ClipboardManager>' is deprecated. Use LocalClipboard instead which supports suspend functions.

> Task :app:compileDebugJavaWithJavac NO-SOURCE
> Task :app:compressDebugJavaRes
> Task :app:mergeDebugJavaResource
> Task :app:dexBuilderDebug
> Task :app:mergeProjectDexDebug
> Task :app:packageDebug
> Task :app:assembleDebug
> Task :app:createDebugApkListingFileRedirect
gradle/actions: Writing build results to /home/runner/work/_temp/.gradle-actions/build-results/__run_3-1797088612379.json

[Incubating] Problems report is available at: file:///home/runner/work/ai-stack/ai-stack/upstream/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 10.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/9.8.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 2m 7s
37 actionable tasks: 37 executed
Configuration cache entry stored.
```

## publish

```
https://github.com/thekidwhodoshit/ai-stack/releases/tag/v26.11.02
```

