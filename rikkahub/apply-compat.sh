#!/usr/bin/env bash
# Applies the compat patches to a MAINLINE rikkahub/rikkahub checkout.
#
# Feature 1: sub-agent dispatch (the design record is rikkahub/SUBAGENTS.md).
#
#   1. New file app/src/main/java/me/rerere/rikkahub/data/ai/tools/SubAgentTools.kt
#      (from patches/subagent-tools.kt): the dispatch_subagent tool. A dispatch runs a
#      fresh AgentLoop in a child context - system prompt + brief, its own toolset, its
#      own worker model, its own reasoning level and step budget - and only the child's
#      final message returns, shaped by the dispatch's `return` parameter
#      (answer / verbatim / full). The full child transcript is parked under
#      /tool_outputs/ and its path is reported. Tool pools: the parent's own tool list
#      PLUS the sub-agent-only MCP pool (edit 2) form the child's grant pool; the
#      sub-only tool names are published in the dispatch description so the main model
#      can grant what it cannot see. Approval model (operator decision 1b, refined by
#      the auto-approve toggle): by default the dispatch call itself is the approval
#      moment; with subAgentAutoApprove on, dispatches run without the prompt.
#      Worker model resolution: dispatch argument > assistant's configured worker >
#      fail; never a silent fallback to the parent's model. Depth 1 (decision 3): the
#      child never sees the dispatch tool, so it cannot spawn subs. Creating the tool
#      also arms CompatCapture (edit 4) with the app's external files dir.
#
#   2. ChatToolFactory.createTools: the MCP block gains the sub-agent-only pool and the
#      dispatch tool registration (gated on the Sub Agent switch) moves to the end of
#      it. Servers in subAgentMcpServers but NOT in mcpServers are withheld from the
#      parent's declared tools and exist only in the sub-only pool. The filtered
#      server set is converted with toSet() - filter on a Set returns a List, and the
#      assistant's copy() wants the Set (found by the second red build).
#
#   3. Separate package name (operator request): the release build's applicationId
#      becomes "dev.aistack" - no rikkahub in the package, and the build installs
#      ALONGSIDE the official app. The Kotlin namespace stays me.rerere.rikkahub
#      (that is the upstream code's package; rewriting it across every file buys
#      nothing). The workflow's google-services placeholder names dev.aistack to
#      match.
#
#   4. CompatCapture debug aid (operator request): release builds deliberately log
#      neither request nor response bodies (RequestLog.kt gates on BuildConfig.DEBUG),
#      so a provider rejection like "Invalid request" carries no diagnosis. The ai
#      module gains a public CompatCapture sink; ChatCompletionsAPI dumps the FULL
#      request and response bodies there on every failed call - failure-triggered
#      only, so successful requests cost nothing; written to the directory the
#      dispatch tool armed (app external files dir, pullable by termux), rotated at
#      20MB. Logcat never truncates what the file already holds.
#
#   5. Distinguish the launcher entry (operator request): the application label
#      becomes the literal "AIStack", so the two apps are tellable apart at a glance.
#      A manifest literal rather than a string resource - it wins over every locale's
#      translated app_name.
#
#   6. Assistant gains the sub-agent settings (v2 UI, rikkahub/V2-BACKLOG.md item 1):
#      subAgentEnabled (kill switch), subAgentAutoApprove (run dispatches without the
#      per-dispatch prompt - operator request, 2026-12-12), subAgentWorkerModelId
#      (per-assistant preferred worker - allowed by decision 2, never a silent global
#      default), subAgentReturn (default return shape), subAgentSystemPrompt (optional
#      full replacement of the built-in playbook), subAgentReasoning (worker thinking
#      level - a flash worker with reasoning off is the cheap path), subAgentMaxSteps
#      (per-dispatch step budget, clamped 1..256), subAgentMcpServers (MCP servers
#      reserved for sub-agents - hidden from the main model, grantable only through a
#      dispatch). Serializable with defaults, so existing settings decode.
#
#   7. Assistant Basic page gains the Sub Agent card. Three structural rules learned
#      from red builds: CardGroup's content lambda is a non-composable builder -
#      composable calls (rememberModelListState, ModelListSheet, collectAsState) must
#      be hoisted OUT of it into the Column/composable body; the kill switch must be
#      visible while OFF, so the switch lives in its own always-present CardGroup; and
#      anchors must come from the fetched file, never from remembered structure (the
#      second red build anchored on a CardGroup shape that only existed in memory).
#      The worker thinking control reuses mainline's ReasoningButton; the step field
#      copies the commit-on-blur numeric pattern of contextMessageLimit. Return-shape
#      options are stored lowercase (the schema's contract) and displayed capitalized
#      through optionToString; every control carries supporting text that explains
#      what it does in plain language (operator request, 2026-12-12). The sub-agent
#      MCP picker renders the enabled servers as switch rows in a formItem's content
#      slot - plain Compose, no modification to the McpPicker component (which is
#      hardwired to the assistant's own mcpServers field) - and adds the foundation
#      layout Row import, which AssistantBasicPage never had.
#
# Each edit is asserted. A substitution that silently stops matching would build an
# unpatched APK that looks exactly like the feature shipping and reads as an upstream
# bug; instead this script exits non-zero and the build fails.
#
# Usage: apply-compat.sh [path-to-checkout]
set -euo pipefail

root="${1:-.}"
here="$(cd "$(dirname "$0")" && pwd)"
factory="$root/app/src/main/java/me/rerere/rikkahub/data/ai/tools/ChatToolFactory.kt"
build_file="$root/app/build.gradle.kts"
manifest="$root/app/src/main/AndroidManifest.xml"
requestlog="$root/ai/src/main/java/me/rerere/ai/util/RequestLog.kt"
chatapi="$root/ai/src/main/java/me/rerere/ai/provider/providers/openai/ChatCompletionsAPI.kt"
assistant_model="$root/app/src/main/java/me/rerere/rikkahub/data/model/Assistant.kt"
basic_page="$root/app/src/main/java/me/rerere/rikkahub/ui/pages/assistant/detail/AssistantBasicPage.kt"
fragment="$here/patches/subagent-tools.kt"
target="$root/app/src/main/java/me/rerere/rikkahub/data/ai/tools/SubAgentTools.kt"

fail() { echo "::error::$*"; exit 1; }

# Mainline markers: the fork lines differ in every one of these, so a wrong ref or a
# renamed marker file fails here instead of producing a mis-built APK. Checked
# BEFORE the applicationId edit rewrites the line it greps for.
[ -f "$build_file" ] || fail "missing $build_file"
[ -f "$manifest" ] || fail "missing $manifest"
[ -f "$assistant_model" ] || fail "missing $assistant_model"
[ -f "$basic_page" ] || fail "missing $basic_page"
[ -f "$root/ai/src/main/java/me/rerere/ai/agent/AgentLoop.kt" ] || fail "missing mainline AgentLoop"
[ -f "$root/app/src/main/java/me/rerere/rikkahub/RikkaHubApp.kt" ] || fail "missing mainline RikkaHubApp"
grep -q 'applicationId = "me.rerere.rikkahub"' "$build_file" \
  || fail "not a mainline checkout: applicationId marker missing"
grep -q 'flavorDimensions += "distribution"' "$build_file" \
  || fail "not a mainline checkout: github/play flavor dimension missing"

[ -f "$factory" ] || fail "missing $factory"
[ -f "$fragment" ] || fail "missing $fragment"
[ -f "$requestlog" ] || fail "missing $requestlog"
[ -f "$chatapi" ] || fail "missing $chatapi"

# The child loop rides on these exact shapes in the ai module; if upstream changes
# them, the fragment must be rewritten against the new tag, not patched over.
grep -q 'fun runAgent(request: AgentRequest, hooks: AgentHooks): Flow<AgentEvent>' \
  "$root/ai/src/main/java/me/rerere/ai/agent/Agent.kt" \
  || fail "runAgent signature changed upstream"
grep -q 'val needsApproval: (JsonElement) -> Boolean = { false }' \
  "$root/ai/src/main/java/me/rerere/ai/core/Tool.kt" \
  || fail "Tool.needsApproval shape changed upstream"
grep -q 'val parameters: () -> InputSchema? = { null }' \
  "$root/ai/src/main/java/me/rerere/ai/core/Tool.kt" \
  || fail "Tool.parameters shape changed upstream"

# 1. The dispatch tool file. Written wholesale; the fragment is the complete record.
mkdir -p "$(dirname "$target")"
cp "$fragment" "$target"

# 2. ChatToolFactory: sub-agent-only MCP pool + the gated dispatch registration.
#    The sub-only pool holds tools from servers picked in subAgentMcpServers but not
#    in mcpServers - they are never declared to the main model, so a dispatch is the
#    only path through which a child can receive them. The filtered servers go back
#    through toSet(): Set.filter returns a List, and the assistant's copy() wants the
#    Set (found by the second red build).
python3 - "$factory" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

old = """                        execute = { mcpManager.callTool(serverId, tool.name, it.jsonObject) },
                    )
                )
            }
        }"""
new = """                        execute = { mcpManager.callTool(serverId, tool.name, it.jsonObject) },
                    )
                )
            }

            // compat: MCP tools reserved for sub-agents. Servers picked in the
            // Sub Agent settings are NOT declared to this assistant's main model -
            // only a dispatch can grant them to its child.
            val subOnlyMcpTools = assistant.subAgentMcpServers
                .filter { it !in assistant.mcpServers }
                .toSet()
                .takeIf { it.isNotEmpty() }
                ?.let { mcpManager.getAllAvailableTools(assistant.copy(mcpServers = it)) }
                .orEmpty()
                .mapNotNull { (serverId, serverName, tool) ->
                    val toolName = "mcp__${serverName}__${tool.name}"
                    if (toolName.length > 2 && toolName.all { c -> c in 'a'..'z' || c in 'A'..'Z' || c in '0'..'9' || c == '_' }) {
                        Tool(
                            name = toolName,
                            description = tool.description ?: "",
                            parameters = { tool.inputSchema },
                            needsApproval = { tool.needsApproval },
                            execute = { mcpManager.callTool(serverId, tool.name, it.jsonObject) },
                        )
                    } else {
                        null
                    }
                }
            if (assistant.subAgentEnabled) {
                add(createSubAgentDispatchTool(settings, assistant, model, this.toList(), subOnlyMcpTools))
            }
        }"""

if src.count(old) != 1:
    sys.exit("error: tool-list registration anchor not matched exactly once")
path.write_text(src.replace(old, new, 1))
print("registered", path)
PY

# 3. The AIStack build keeps its own package name: it installs alongside the official
#    app instead of replacing it (operator request, 2026-12-12).
python3 - "$build_file" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

old = """    defaultConfig {
        applicationId = "me.rerere.rikkahub"
        minSdk = 26"""
new = """    defaultConfig {
        // AIStack: its own application identity - installs alongside the official
        // app instead of replacing it (operator request: no rikkahub in the package)
        applicationId = "dev.aistack"
        minSdk = 26"""

if src.count(old) != 1:
    sys.exit("error: applicationId anchor not matched exactly once")
path.write_text(src.replace(old, new, 1))
print("repackaged", path)
PY

# 4a. CompatCapture sink in the ai module's logging file. Appended at EOF; public so
#     the app module can arm it. Fully-qualified java.io.File - no import needed.
cat >> "$requestlog" <<'KT'

/**
 * Compat build debug aid (rikkahub/apply-compat.sh edit 4): failed provider requests
 * are dumped here - full request and response bodies, untruncated - because release
 * builds log neither (the functions above gate on BuildConfig.DEBUG, and logcat
 * truncates long lines anyway). Failure-triggered only: successful requests cost
 * nothing. The directory is armed once by the app layer; the provider layer writes.
 */
object CompatCapture {
    @Volatile
    var directory: String? = null

    fun dump(tag: String, label: String, content: () -> String) {
        val dirPath = directory ?: return
        runCatching {
            val dir = java.io.File(dirPath)
            if (!dir.exists()) dir.mkdirs()
            val file = java.io.File(dir, "compat-failures.log")
            file.appendText(
                "\n===== $tag / $label / ${System.currentTimeMillis()} =====\n" +
                    content() +
                    "\n"
            )
            if (file.length() > 20_000_000L) {
                val rolled = java.io.File(dir, "compat-failures.log.1")
                if (rolled.exists()) rolled.delete()
                file.renameTo(rolled)
            }
        }
    }
}
KT
grep -q 'object CompatCapture' "$requestlog" || fail "CompatCapture sink NOT added"

# 4b. ChatCompletionsAPI: dump the full request + response bodies on failure.
python3 - "$chatapi" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

old_import = "import me.rerere.ai.util.configureReferHeaders"
new_import = "import me.rerere.ai.util.CompatCapture\nimport me.rerere.ai.util.configureReferHeaders"
if src.count(old_import) != 1:
    sys.exit("error: import anchor not matched exactly once")
src = src.replace(old_import, new_import, 1)

old_gen = """        val response = client.newCall(request).await()
        if (!response.isSuccessful) {
            throw Exception("Failed to get response: ${response.code} ${response.body?.string()}")
        }"""
new_gen = """        val response = client.newCall(request).await()
        if (!response.isSuccessful) {
            val errorBody = response.body?.string()
            CompatCapture.dump(TAG, "generateText http ${response.code}", {
                "request=${json.encodeToString(requestBody)}\\nresponse=$errorBody"
            })
            throw Exception("Failed to get response: ${response.code} $errorBody")
        }"""
if src.count(old_gen) != 1:
    sys.exit("error: generateText failure anchor not matched exactly once")
src = src.replace(old_gen, new_gen, 1)

old_stream = """                val bodyRaw = response?.body?.stringSafe()
                try {"""
new_stream = """                val bodyRaw = response?.body?.stringSafe()
                CompatCapture.dump(TAG, "streamText onFailure http ${response?.code}", {
                    "request=${json.encodeToString(requestBody)}\\nresponse=$bodyRaw"
                })
                try {"""
if src.count(old_stream) != 1:
    sys.exit("error: streamText onFailure anchor not matched exactly once")
src = src.replace(old_stream, new_stream, 1)

path.write_text(src)
print("captured", path)
PY

# 5. The launcher label: "AIStack", a manifest literal so no locale's translated
#    app_name can shadow it (operator request, 2026-12-12).
python3 - "$manifest" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

old = """    android:icon="@mipmap/ic_launcher"
    android:label="@string/app_name\""""
new = """    android:icon="@mipmap/ic_launcher"
    android:label="AIStack\""""

if src.count(old) != 1:
    sys.exit("error: application label anchor not matched exactly once")
path.write_text(src.replace(old, new, 1))
print("labelled", path)
PY

# 6. Assistant gains the sub-agent settings. ONE edit, anchored on FRESH upstream
#    code - every field lands here, none of them anchored on a sibling this same
#    script would have added earlier (that is how the first 3.4.0 build went red).
#    Defaults keep every existing settings JSON decodable; kill switch default OFF.
python3 - "$assistant_model" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

old = """    val allowConversationSystemPrompt: Boolean = false, // 允许对话单独重写 system prompt
)"""
new = """    val allowConversationSystemPrompt: Boolean = false, // 允许对话单独重写 system prompt
    // compat: sub-agent (rikkahub/SUBAGENTS.md, rikkahub/V2-BACKLOG.md)
    val subAgentEnabled: Boolean = false, // registers the dispatch_subagent tool for this assistant
    val subAgentAutoApprove: Boolean = false, // dispatches run without the per-dispatch prompt
    val subAgentWorkerModelId: Uuid? = null, // preferred worker; null = dispatch must name a model
    val subAgentReturn: String = "answer", // default return shape: answer | verbatim | full
    val subAgentSystemPrompt: String? = null, // null = built-in one-job playbook
    val subAgentReasoning: ReasoningLevel = ReasoningLevel.AUTO, // worker thinking level
    val subAgentMaxSteps: Int = 64, // per-dispatch step budget for the child loop
    val subAgentMcpServers: Set<Uuid> = emptySet(), // MCP servers reserved for sub-agents; hidden from the main model
)"""

if src.count(old) != 1:
    sys.exit("error: Assistant fields anchor not matched exactly once")
path.write_text(src.replace(old, new, 1))
print("settings", path)
PY

# 7. Assistant Basic page: the Sub Agent card. THREE structural rules from red
#    builds: composable calls (rememberModelListState, ModelListSheet,
#    collectAsStateWithLifecycle) are hoisted into the composable body next to
#    modelListState - CardGroup's content lambda is a non-composable builder; the
#    kill switch lives in its own always-present CardGroup; and every anchor is taken
#    from the fetched upstream file, never from remembered structure (the second red
#    build anchored on a CardGroup shape that only existed in memory). The worker
#    thinking control reuses mainline's ReasoningButton; the step field copies the
#    commit-on-blur numeric pattern of contextMessageLimit. Return-shape options are
#    stored lowercase (the schema's contract) and displayed capitalized through
#    optionToString; every control carries supporting text that explains what it does
#    in plain language (operator request, 2026-12-12). The sub-agent MCP picker
#    renders the enabled servers as switch rows in a formItem's content slot - plain
#    Compose, no modification to the McpPicker component (which is hardwired to the
#    assistant's own mcpServers field) - and adds the foundation layout Row import,
#    which AssistantBasicPage never had (found by the second red build).
python3 - "$basic_page" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
src = path.read_text()

# 7a. The Row import, slotted into the file's ASCII-sorted foundation imports.
old_row_import = """import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.consumeWindowInsets"""
new_row_import = """import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.consumeWindowInsets"""

if src.count(old_row_import) != 1:
    sys.exit("error: Row import anchor not matched exactly once")
src = src.replace(old_row_import, new_row_import, 1)

# 7b. Collect the MCP server configs in composable context, next to the chat
#     model's list state - NOT inside a CardGroup builder.
old_collect = """    val modelListState = rememberModelListState(
        modelId = assistant.chatModelId,
        providers = providers,
        type = ModelType.CHAT,
    )"""
new_collect = """    val mcpServerConfigs by vm.mcpServerConfigs.collectAsStateWithLifecycle()
    val modelListState = rememberModelListState(
        modelId = assistant.chatModelId,
        providers = providers,
        type = ModelType.CHAT,
    )"""

if src.count(old_collect) != 1:
    sys.exit("error: mcpServerConfigs collection anchor not matched exactly once")
src = src.replace(old_collect, new_collect, 1)

# 7c. The Sub Agent cards, anchored on the opacity slider's tail - text verified
#     against the 3.4.0 file.
old_card = """                        valueRange = 0f..1f,
                        steps = 19,
                        modifier = Modifier.fillMaxWidth()
                    )
                }
            }
        }
    }
}"""
new_card = """                        valueRange = 0f..1f,
                        steps = 19,
                        modifier = Modifier.fillMaxWidth()
                    )
                }
            }
        }

        CardGroup {
            switchItem(
                checked = assistant.subAgentEnabled,
                onCheckedChange = { onUpdate(assistant.copy(subAgentEnabled = it)) },
                supportingContent = { Text("Lets this assistant delegate jobs to a sub-agent that runs in its own context with its own tools and model. Every dispatch needs your approval first - you'll see the job and the tools it may use before it starts, and every run leaves a transcript you can audit.") },
                headlineContent = { Text("Sub Agent") },
            )
        }

        if (assistant.subAgentEnabled) {
            val workerListState = rememberModelListState(
                modelId = assistant.subAgentWorkerModelId,
                providers = providers,
                type = ModelType.CHAT,
            )
            ModelListSheet(
                state = workerListState,
                onSelect = { onUpdate(assistant.copy(subAgentWorkerModelId = it.id)) },
            )

            CardGroup {
                switchItem(
                    checked = assistant.subAgentAutoApprove,
                    onCheckedChange = { onUpdate(assistant.copy(subAgentAutoApprove = it)) },
                    supportingContent = { Text("Run dispatches without asking first. The toolset and worker configured here are then the only gate - keep the toolset narrow while this is on. When off, every dispatch shows you its brief and tools before it starts.") },
                    headlineContent = { Text("Auto-approve dispatches") },
                )
                formItem(
                    headlineContent = { Text("Worker model") },
                    supportingContent = { Text("The model the sub-agent runs on. Pick a cheap or free one for grunt work and keep the main model for judgment calls. If this is empty, every dispatch has to name a model itself.") },
                ) {
                    ModelField(
                        model = workerListState.currentModel,
                        onClick = { workerListState.open() },
                    )
                }
                formItem(
                    headlineContent = { Text("Worker thinking") },
                    supportingContent = { Text("How much the sub-agent reasons before acting. Off is fastest and cheapest for mechanical jobs like copying files; higher levels earn their cost on judgment calls.") },
                ) {
                    ReasoningButton(
                        reasoningLevel = assistant.subAgentReasoning,
                        onUpdateReasoningLevel = { level ->
                            onUpdate(assistant.copy(subAgentReasoning = level))
                        }
                    )
                }
                formItem(
                    headlineContent = { Text("Max steps") },
                    supportingContent = { Text("The most turns a sub-agent gets before it's stopped. Long jobs need more; small errands waste less on a runaway.") },
                ) {
                    var maxStepsInput by remember(
                        assistant.id,
                        assistant.subAgentMaxSteps
                    ) {
                        mutableStateOf(assistant.subAgentMaxSteps.toString())
                    }
                    var maxStepsFocused by remember(assistant.id) {
                        mutableStateOf(false)
                    }
                    val focusManager = LocalFocusManager.current

                    fun commitMaxSteps() {
                        val value = maxStepsInput.toIntOrNull()
                        if (value == null) {
                            maxStepsInput = assistant.subAgentMaxSteps.toString()
                            return
                        }
                        maxStepsInput = value.toString()
                        if (value > 0 && value != assistant.subAgentMaxSteps) {
                            onUpdate(assistant.copy(subAgentMaxSteps = value))
                        }
                    }

                    OutlinedTextField(
                        value = maxStepsInput,
                        onValueChange = { input ->
                            if (input.all(Char::isDigit) &&
                                (input.isEmpty() || input.toIntOrNull() != null)
                            ) {
                                maxStepsInput = input
                            }
                        },
                        modifier = Modifier
                            .fillMaxWidth()
                            .onFocusChanged { focusState ->
                                if (maxStepsFocused && !focusState.isFocused) {
                                    commitMaxSteps()
                                }
                                maxStepsFocused = focusState.isFocused
                            },
                        keyboardOptions = KeyboardOptions(
                            keyboardType = KeyboardType.Number,
                            imeAction = ImeAction.Done
                        ),
                        keyboardActions = KeyboardActions(
                            onDone = { focusManager.clearFocus() }
                        ),
                        singleLine = true,
                    )
                }
                formItem(
                    headlineContent = { Text("Default return shape") },
                    supportingContent = { Text("What the sub's final report looks like. Full hands back the complete requested content, byte-for-byte. Verbatim quotes the located blocks with file and line numbers. Answer summarizes, but every claim carries the quote it came from.") },
                ) {
                    Select(
                        options = listOf("answer", "verbatim", "full"),
                        selectedOption = assistant.subAgentReturn,
                        onOptionSelected = { onUpdate(assistant.copy(subAgentReturn = it)) },
                        modifier = Modifier.fillMaxWidth(),
                        optionToString = { shape ->
                            when (shape) {
                                "full" -> "Full"
                                "verbatim" -> "Verbatim"
                                else -> "Answer"
                            }
                        },
                    )
                }
                formItem(
                    headlineContent = { Text("Sub-agent MCP servers") },
                    supportingContent = { Text("Servers picked here are hidden from the main model entirely - their tools exist only for dispatched sub-agents, which the main model can grant by name. Servers enabled in the assistant's MCP page stay visible to the main model as usual.") },
                ) {
                    Column(
                        modifier = Modifier.fillMaxWidth(),
                        verticalArrangement = Arrangement.spacedBy(4.dp),
                    ) {
                        val enabledServers = mcpServerConfigs.filter { it.commonOptions.enable }
                        if (enabledServers.isEmpty()) {
                            Text(
                                text = "No MCP servers configured yet. Add one in Settings first.",
                                style = MaterialTheme.typography.bodySmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                            )
                        }
                        enabledServers.forEach { server ->
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(8.dp),
                            ) {
                                Text(
                                    text = server.commonOptions.name,
                                    modifier = Modifier.weight(1f),
                                )
                                Switch(
                                    checked = server.id in assistant.subAgentMcpServers,
                                    onCheckedChange = { checked ->
                                        val newServers = assistant.subAgentMcpServers.toMutableSet()
                                        if (checked) newServers.add(server.id) else newServers.remove(server.id)
                                        onUpdate(
                                            assistant.copy(subAgentMcpServers = newServers.toSet())
                                        )
                                    },
                                )
                            }
                        }
                    }
                }
                formItem(
                    headlineContent = { Text("Sub system prompt") },
                    supportingContent = { Text("Optional. Your own playbook for the sub-agent, replacing the built-in one entirely. The built-in tells it: one job only, report every claim with its source, and attach receipts for anything it writes.") },
                ) {
                    OutlinedTextField(
                        value = assistant.subAgentSystemPrompt ?: "",
                        onValueChange = { onUpdate(assistant.copy(subAgentSystemPrompt = it.ifBlank { null })) },
                        modifier = Modifier.fillMaxWidth(),
                        minLines = 3,
                    )
                }
            }
        }
    }
}"""

if src.count(old_card) != 1:
    sys.exit("error: Basic page anchor not matched exactly once")
path.write_text(src.replace(old_card, new_card, 1))
print("ui", path)
PY

# Post-assertions: the substitutions landed, the new file is real, and the gates hold.
grep -q 'if (assistant.subAgentEnabled) {' "$factory" \
  || fail "dispatch registration gate NOT applied"
grep -q 'createSubAgentDispatchTool(settings, assistant, model, this.toList(), subOnlyMcpTools)' "$factory" \
  || fail "dispatch registration with sub-only pool NOT applied"
grep -q 'val subOnlyMcpTools = assistant.subAgentMcpServers' "$factory" \
  || fail "sub-only MCP pool NOT applied"
grep -q 'fun createSubAgentDispatchTool' "$target" \
  || fail "dispatch tool NOT added"
grep -q 'needsApproval = { !assistant.subAgentAutoApprove }' "$target" \
  || fail "auto-approve gate NOT applied"
grep -q 'subOnlyPool: List<Tool>' "$target" \
  || fail "sub-only pool parameter NOT applied"
grep -q 'Sub-agent-only tools you can grant' "$target" \
  || fail "grantable-name publication NOT applied"
grep -q 'assistant.subAgentWorkerModelId' "$target" \
  || fail "configured worker resolution NOT applied"
grep -q 'reasoningLevel = assistant.subAgentReasoning' "$target" \
  || fail "worker reasoning NOT applied"
grep -q 'assistant.subAgentMaxSteps' "$target" \
  || fail "step budget NOT applied"
grep -q 'applicationId = "dev.aistack"' "$build_file" \
  || fail "applicationId rename NOT applied"
grep -q 'object CompatCapture' "$requestlog" \
  || fail "CompatCapture sink NOT added"
grep -q 'CompatCapture.dump(TAG, "generateText' "$chatapi" \
  || fail "generateText capture NOT applied"
grep -q 'CompatCapture.dump(TAG, "streamText onFailure' "$chatapi" \
  || fail "streamText capture NOT applied"
grep -q 'android:label="AIStack"' "$manifest" \
  || fail "app label NOT applied"
grep -q 'val subAgentEnabled: Boolean = false' "$assistant_model" \
  || fail "Assistant fields NOT applied"
grep -q 'val subAgentAutoApprove: Boolean = false' "$assistant_model" \
  || fail "Assistant auto-approve field NOT applied"
grep -q 'val subAgentMcpServers: Set<Uuid> = emptySet()' "$assistant_model" \
  || fail "Assistant MCP field NOT applied"
grep -q 'import androidx.compose.foundation.layout.Row' "$basic_page" \
  || fail "Row import NOT applied"
grep -q 'val mcpServerConfigs by vm.mcpServerConfigs.collectAsStateWithLifecycle()' "$basic_page" \
  || fail "mcpServerConfigs collection NOT applied"
grep -q 'headlineContent = { Text("Sub Agent") }' "$basic_page" \
  || fail "Sub Agent card NOT applied"
grep -q 'headlineContent = { Text("Auto-approve dispatches") }' "$basic_page" \
  || fail "auto-approve toggle NOT applied"
grep -q 'headlineContent = { Text("Sub-agent MCP servers") }' "$basic_page" \
  || fail "Sub-agent MCP picker NOT applied"
grep -q '"full" -> "Full"' "$basic_page" \
  || fail "capitalized return-shape labels NOT applied"
grep -q 'if (assistant.subAgentEnabled) {' "$basic_page" \
  || fail "Sub Agent conditional section NOT applied"

# Surface the new file in the diff stat (it is untracked otherwise).
git -C "$root" add -N "$target" 2>/dev/null || true

echo "patches applied:"
git -C "$root" --no-pager diff --stat
