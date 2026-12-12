package me.rerere.rikkahub.data.ai.tools

import android.content.Context
import android.util.Log
import kotlinx.serialization.json.JsonObject
import kotlinx.serialization.json.buildJsonObject
import kotlinx.serialization.json.contentOrNull
import kotlinx.serialization.json.jsonArray
import kotlinx.serialization.json.jsonObject
import kotlinx.serialization.json.jsonPrimitive
import kotlinx.serialization.json.put
import me.rerere.ai.agent.AgentEvent
import me.rerere.ai.agent.AgentFinishReason
import me.rerere.ai.agent.AgentHooks
import me.rerere.ai.agent.AgentRequest
import me.rerere.ai.agent.RetryPolicy
import me.rerere.ai.agent.StepRequest
import me.rerere.ai.agent.runAgent
import me.rerere.ai.core.InputSchema
import me.rerere.ai.core.Tool
import me.rerere.ai.provider.Model
import me.rerere.ai.provider.ProviderManager
import me.rerere.ai.provider.ProviderSetting
import me.rerere.ai.provider.TextGenerationParams
import me.rerere.ai.ui.UIMessage
import me.rerere.ai.ui.UIMessagePart
import me.rerere.rikkahub.data.datastore.Settings
import me.rerere.rikkahub.data.datastore.findModelById
import me.rerere.rikkahub.data.datastore.findProvider
import me.rerere.rikkahub.data.files.FileFolders
import me.rerere.rikkahub.data.model.Assistant
import me.rerere.ai.util.CompatCapture
import me.rerere.ai.util.HttpException
import org.koin.core.component.KoinComponent
import org.koin.core.component.get
import java.io.File
import java.io.IOException
import kotlin.uuid.Uuid

private const val TAG = "SubAgentTools"
private const val DISPATCH_TOOL_NAME = "dispatch_subagent"
private val RETURN_SHAPES = setOf("answer", "verbatim", "full")

/**
 * Child request failure policy: streamed requests keep the connection alive (no idle
 * gateway timeout), and transient failures - transport drops, 5xx gateways, 429 rate
 * limits - retry twice with 1s/2s backoff. Permanent errors (400 schema, 401 auth)
 * burn the retries and then surface with their readable message.
 */
private val CHILD_RETRY = RetryPolicy(
    maxRetries = 2,
    retryOn = { it is IOException || it is HttpException },
)

/**
 * The sub-agent dispatch tool (rikkahub/SUBAGENTS.md §5).
 *
 * A dispatch runs a fresh AgentLoop in a child context: system prompt + brief, its own
 * toolset, its own worker model, its own reasoning level and step budget (assistant
 * settings). The child's tool results live and die inside that loop; only the child's
 * final message returns, shaped by the dispatch's `return` parameter. The full child
 * transcript is parked under /tool_outputs/ and its path is reported, so the
 * dispatching agent (or the operator) can audit exactly what the sub did without the
 * transcript ever entering the parent context.
 *
 * Tool pools: `grantedPool` is the parent's own tool list; `subOnlyPool` carries the
 * MCP tools from servers picked as sub-agent-only in assistant settings - those are
 * NOT declared to the main model, so the dispatch tool's description publishes their
 * names for granting. The union is the child's grant pool, minus this dispatch tool
 * itself (depth 1).
 *
 * Approval model (operator decision 1b, refined by the auto-approve toggle): by default
 * the dispatch call itself is the approval moment - this tool declares
 * needsApproval = { true }, so mainline's existing approval UI asks once per dispatch,
 * with the brief and the granted tool list visible in the call's input, and inside the
 * child every granted tool runs auto-approved. When the operator turns on
 * subAgentAutoApprove in assistant settings, dispatches run without the prompt - the
 * toolset configured in settings is then the only permission boundary, and receipts
 * plus transcripts are the audit layer. Worker model resolution: dispatch argument >
 * assistant's configured worker > fail; never a silent fallback to the parent's model.
 * Depth 1 (decision 3): the child never sees the dispatch tool, so it cannot spawn
 * subs. Creating the tool also arms CompatCapture (apply-compat.sh edit 4) with the
 * app's external files dir.
 */
internal fun createSubAgentDispatchTool(
    settings: Settings,
    assistant: Assistant,
    model: Model,
    grantedPool: List<Tool>,
    subOnlyPool: List<Tool>,
): Tool {
    // One-time: route failed-request captures to a file the operator can pull.
    // Release builds deliberately log neither request nor response bodies, so a
    // provider rejection like "Invalid request" carries no diagnosis without this.
    if (CompatCapture.directory == null) {
        CompatCapture.directory = SubAgentSupport.captureDirectory()
    }
    val subOnlyNames = subOnlyPool.map { it.name }
    return Tool(
        name = DISPATCH_TOOL_NAME,
        description = buildString {
            append(
                """
                Dispatch a sub-agent to do ONE job in a fresh context. Its tool results and
                iterations never enter this conversation; only the sub's final report returns.
                Use it when a task will pull large tool output - reading big files, many tool
                calls, write + test + fix loops. Do small things yourself instead; the dispatch
                overhead is larger than the work for tiny tasks.
                """.trimIndent()
            )
            if (subOnlyNames.isNotEmpty()) {
                appendLine()
                appendLine()
                append("Sub-agent-only tools you can grant (name them in `tools`): ")
                append(subOnlyNames.joinToString(", "))
            }
        },
        parameters = {
            // Built flat on purpose: each property is its own single-receiver builder, so no
            // lambda ever has two JSON builders in scope (this project compiles that as an
            // error, and receiver-lambda parameters cannot be named in Kotlin).
            //
            // The array's `items` is a SINGLE schema object - the tuple form
            // (items: [ ... ]) is legal draft-07 but gets rejected outright by strict
            // providers, which is exactly the "Invalid request" the first build hit.
            InputSchema.Obj(
                properties = buildJsonObject {
                    put(
                        "brief",
                        buildJsonObject {
                            put("type", "string")
                            put(
                                "description",
                                "The ONE job, stated small and self-contained. For writes: the exact " +
                                    "destination path and the content or requirements. The sub sees only " +
                                    "this and its own tools.",
                            )
                        },
                    )
                    put(
                        "model",
                        buildJsonObject {
                            put("type", "string")
                            put(
                                "description",
                                "Optional worker model: a model id or exact display name the user " +
                                    "configured, or \"self\" for this same model. Omit only when this " +
                                    "assistant has a worker model configured in its settings; otherwise " +
                                    "required - an unknown name fails with the list of configured models.",
                            )
                        },
                    )
                    put(
                        "tools",
                        buildJsonObject {
                            put("type", "array")
                            put(
                                "items",
                                buildJsonObject { put("type", "string") },
                            )
                            put(
                                "description",
                                "Exact tool names (from your own tool list, plus any sub-agent-only " +
                                    "tools named in this description) the sub may use. Omit to grant all " +
                                    "of them except this dispatch tool. Keep it narrow: the toolset is " +
                                    "the sub's permission boundary and its every-step cost.",
                            )
                        },
                    )
                    put(
                        "return",
                        buildJsonObject {
                            put("type", "string")
                            put(
                                "description",
                                "answer = answer with verbatim quotes per claim. " +
                                    "verbatim = located blocks with file path + line numbers, no interpretation. " +
                                    "full = the complete requested content, byte-for-byte, no commentary. " +
                                    "Omit to use this assistant's configured default.",
                            )
                        },
                    )
                },
                required = listOf("brief"),
            )
        },
        needsApproval = { !assistant.subAgentAutoApprove },
        execute = { input ->
            val obj = input.jsonObject
            val brief = obj["brief"]?.jsonPrimitive?.contentOrNull?.takeIf { it.isNotBlank() }
                ?: dispatchFail("brief is required and must be non-empty")
            val shape = obj["return"]?.jsonPrimitive?.contentOrNull
                ?: assistant.subAgentReturn.ifBlank { "answer" }
            if (shape !in RETURN_SHAPES) {
                dispatchFail("return must be one of ${RETURN_SHAPES.joinToString(", ")}; got \"$shape\"")
            }
            val requested = obj["tools"]?.jsonArray
                ?.mapNotNull { it.jsonPrimitive.contentOrNull }
                ?.toSet()
                .orEmpty()

            val childTools = (grantedPool + subOnlyPool)
                .filter { it.name != DISPATCH_TOOL_NAME }
                .filter { requested.isEmpty() || it.name in requested }
                .map { it.copy(needsApproval = { false }) }
            if (requested.isNotEmpty() && childTools.isEmpty()) {
                dispatchFail(
                    "none of the requested tool names matched; use exact names from your own tool list"
                )
            }

            val worker = resolveWorkerModel(settings, model, assistant.subAgentWorkerModelId, obj)
            Log.i(
                TAG,
                "dispatch: shape=$shape model=${worker.displayName} tools=${childTools.map { it.name }}",
            )

            val provider = SubAgentSupport.providerManager.getProviderByType(worker.providerSetting)
            val systemPrompt = assistant.subAgentSystemPrompt?.takeIf { it.isNotBlank() }
                ?: childSystemPrompt(shape)
            val messages = listOf(
                UIMessage.system(systemPrompt),
                UIMessage.user(brief),
            )
            var final: UIMessage? = null
            var reason: AgentFinishReason? = null
            // Streamed: chunks keep the connection alive, so gateways cannot time out
            // an idle non-streaming call (the 504 class). CHILD_RETRY absorbs the
            // transient rest.
            runAgent(
                AgentRequest(
                    provider = provider,
                    providerSetting = worker.providerSetting,
                    messages = messages,
                    tools = childTools,
                    stream = true,
                    maxSteps = assistant.subAgentMaxSteps.coerceIn(1, 256),
                    retry = CHILD_RETRY,
                ),
                object : AgentHooks {
                    override suspend fun prepareStep(stepMessages: List<UIMessage>): StepRequest =
                        StepRequest(
                            messages = stepMessages,
                            params = TextGenerationParams(
                                model = worker.model,
                                customHeaders = worker.model.customHeaders,
                                customBody = worker.model.customBodies,
                                reasoningLevel = assistant.subAgentReasoning,
                            ),
                        )
                },
            ).collect { event ->
                if (event is AgentEvent.Finished) {
                    final = event.message
                    reason = event.reason
                }
            }

            val finished = final
            val reportText = finished?.parts
                ?.filterIsInstance<UIMessagePart.Text>()
                ?.joinToString("\n") { it.text }
                ?.takeIf { it.isNotBlank() }
                ?: "(sub-agent produced no text)"
            val steps = finished?.stepCount ?: 0
            val transcriptPath = parkTranscript(
                context = SubAgentSupport.appContext,
                brief = brief,
                shape = shape,
                worker = worker.displayName,
                tools = childTools.map { it.name },
                reason = reason?.toString() ?: "unknown",
                messages = finished?.let { messages + it } ?: messages,
            )
            Log.i(TAG, "dispatch done: reason=$reason steps=$steps report=${reportText.length} chars")

            listOf(
                UIMessagePart.Text(
                    buildString {
                        appendLine("[sub-agent finished: $reason, steps=$steps, worker=${worker.displayName}]")
                        appendLine("[full transcript: $transcriptPath]")
                        appendLine()
                        append(reportText)
                    }
                )
            )
        },
    )
}

private class WorkerModel(
    val model: Model,
    val providerSetting: ProviderSetting,
) {
    val displayName: String get() = model.displayName.ifBlank { model.modelId }
}

/**
 * Worker resolution (operator decision 2, refined by the v2 UI): dispatch argument >
 * assistant's configured worker > fail. No silent fallback to the parent's model.
 * An unresolvable name fails with a readable list so the dispatching agent can retry.
 *
 * Note: the elvis chains live INSIDE each when branch - `branch -> { block } ?: x`
 * does not parse (the block closes the branch, and the parser then demands '->').
 */
private fun resolveWorkerModel(
    settings: Settings,
    fallback: Model,
    configuredWorker: Uuid?,
    input: JsonObject,
): WorkerModel {
    val configured = settings.providers
        .flatMap { it.models }
        .map { it.displayName }
        .filter { it.isNotBlank() }
        .distinct()
        .take(12)
        .joinToString(", ")
    val raw = input["model"]?.jsonPrimitive?.contentOrNull?.takeIf { it.isNotBlank() }
    val resolved = when {
        raw != null && raw.lowercase() == "self" -> fallback

        raw != null -> {
            val byId = runCatching { Uuid.parse(raw) }.getOrNull()?.let { settings.findModelById(it) }
            byId ?: settings.providers
                .flatMap { it.models }
                .firstOrNull { it.displayName.lowercase() == raw.lowercase() }
                ?: dispatchFail("worker model \"$raw\" not found. Configured models: $configured")
        }

        configuredWorker != null -> settings.findModelById(configuredWorker)
            ?: dispatchFail(
                "this assistant's configured worker model no longer exists; pick a new one in " +
                    "assistant settings or name a model in the dispatch"
            )

        else -> dispatchFail(
            "no worker model: this assistant has none configured (Assistant > Basic > Sub Agent) " +
                "and the dispatch didn't name one. Configured models: $configured"
        )
    }
    val providerSetting = resolved.findProvider(settings.providers)
        ?: dispatchFail("worker model \"${resolved.displayName}\" has no provider configured")
    if (!providerSetting.enabled) {
        dispatchFail("the provider of worker model \"${resolved.displayName}\" is disabled")
    }
    return WorkerModel(resolved, providerSetting)
}

/**
 * The built-in one-job playbook, used when the assistant has no override configured.
 * A custom prompt from assistant settings REPLACES this entirely - including the
 * return-shape line - so overrides should carry their own reporting rules.
 */
private fun childSystemPrompt(shape: String): String = buildString {
    appendLine("You are a sub-agent. You were dispatched with ONE job, stated in the user message. Do exactly that job and nothing else.")
    appendLine("Your final message is not conversation - it is the entire deliverable returned to the dispatching agent.")
    appendLine()
    appendLine("Return shape for this dispatch: $shape")
    when (shape) {
        "full" -> appendLine("- Return the complete requested content as your final message, exactly as it exists, with no commentary before or after it.")
        "verbatim" -> appendLine("- Quote the located block(s) exactly. Precede each quote with its file path and line range. Do not interpret, summarize, or fix anything.")
        else -> appendLine("- Answer the question. Every factual claim must carry the verbatim line(s) it came from, cited as file:line or tool name. No padding, no preamble.")
    }
    appendLine()
    appendLine("Rules:")
    appendLine("- If your tools include write or shell tools, perform writes exactly as the dispatch specifies; the destination path given there is fixed. End your final message with a receipt: the command(s) you ran and the content or diff you wrote.")
    appendLine("- If you cannot complete the job, say exactly what failed and why. Never invent content you did not actually read.")
    appendLine("- Do not ask questions; there is no one to answer them.")
}

private fun parkTranscript(
    context: Context,
    brief: String,
    shape: String,
    worker: String,
    tools: List<String>,
    reason: String,
    messages: List<UIMessage>,
): String {
    val dir = File(context.filesDir, FileFolders.TOOL_OUTPUTS).apply { mkdirs() }
    val file = File(dir, "subagent-${Uuid.random()}.md")
    val body = buildString {
        appendLine("# sub-agent transcript")
        appendLine()
        appendLine("- worker: $worker")
        appendLine("- return shape: $shape")
        appendLine("- finish: $reason")
        appendLine("- tools granted: ${tools.joinToString(", ").ifEmpty { "(none)" }}")
        appendLine()
        appendLine("## brief")
        appendLine()
        appendLine(brief)
        appendLine()
        appendLine("## messages")
        messages.forEach { message ->
            appendLine()
            appendLine("### ${message.role}")
            message.parts.forEach { part ->
                when (part) {
                    is UIMessagePart.Text -> appendLine(part.text)
                    is UIMessagePart.Tool -> {
                        appendLine("- tool call: ${part.toolName}(${part.input})")
                        part.output.filterIsInstance<UIMessagePart.Text>().forEach { o ->
                            appendLine("- output: ${o.text}")
                        }
                    }
                    else -> Unit
                }
            }
        }
    }
    file.writeText(body)
    return "/tool_outputs/${file.name}"
}

/**
 * Refusals from inside the dispatch (bad arguments, unknown worker model) become the
 * tool's error output via the agent loop's catch, which prefixes the message and keeps
 * it readable for the dispatching agent.
 */
private fun dispatchFail(message: String): Nothing = throw IllegalStateException(message)

private object SubAgentSupport : KoinComponent {
    val providerManager: ProviderManager by lazy { get() }
    val appContext: Context by lazy { get() }

    /**
     * Capture dir in the app's EXTERNAL files dir, so termux (with storage access)
     * can pull it without root: /sdcard/Android/data/dev.aistack/files/
     */
    fun captureDirectory(): String {
        val context = appContext
        val dir = File(context.getExternalFilesDir(null) ?: context.filesDir, "compat-capture")
        dir.mkdirs()
        return dir.absolutePath
    }
}
