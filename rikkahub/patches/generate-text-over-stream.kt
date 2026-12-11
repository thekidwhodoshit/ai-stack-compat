// Spliced into ai/src/main/java/me/rerere/ai/provider/providers/openai/ResponseAPI.kt
// by rikkahub/apply-compat.sh, replacing the original `generateText` and adding the
// streaming helper beside it. Not compiled on its own.

    override suspend fun generateText(
        providerSetting: ProviderSetting.OpenAI,
        messages: List<UIMessage>,
        params: TextGenerationParams
    ): TextGenerationResult = withContext(Dispatchers.IO) {
        // Some Responses endpoints refuse a non-streaming request outright - the Codex
        // backend answers 400 "Stream must be set to true" - so for those hosts the
        // non-streaming call is issued as a stream and the terminal response.completed
        // payload goes to the same parser the JSON path uses. One result either way.
        if (resolveResponseProviderCapabilities(providerSetting.baseUrl.toHttpUrl().host).requiresStreaming) {
            return@withContext generateTextOverStream(providerSetting, messages, params)
        }

        val requestBody = buildRequestBody(
            providerSetting = providerSetting,
            messages = messages,
            params = params,
            stream = false,
        )
        val request = Request.Builder()
            .url("${providerSetting.baseUrl}${providerSetting.responsesPath}")
            .headers(providerSetting.mergeCustomHeaders(params.customHeaders))
            .post(json.encodeToString(requestBody).toRequestBody("application/json".toMediaType()))
            .addHeader(
                "Authorization",
                "Bearer ${keyRoulette.next(providerSetting.apiKey, providerSetting.id.toString())}"
            )
            .addHeader("Content-Type", "application/json")
            .configureReferHeaders(providerSetting.baseUrl)
            .configureSessionHeaders(providerSetting.baseUrl, params.sessionId)
            .build()

        if (Logging.isDebugLoggingEnabled()) {
            Log.i(TAG, "generateText: ${json.encodeToString(redactSecrets(requestBody))}")
        }

        // await() waits for the response headers; reading the body can still block.
        client.newCall(request).await().use { response ->
            if (!response.isSuccessful) {
                throw Exception("Failed to get response: ${response.code} ${response.body.string()}")
            }

            val bodyStr = response.body.string()
            Log.i(TAG, "generateText: $bodyStr")
            val bodyJson = json.parseToJsonElement(bodyStr).jsonObject
            parseResponseOutput(bodyJson)
        }
    }

    /**
     * [generateText] for a host that only accepts a stream: open the SSE connection, ignore
     * the deltas, and hand the `response.completed` object to [parseResponseOutput]. The
     * result has the same shape as the JSON path because it is parsed by the same function,
     * so a caller cannot tell which transport ran.
     */
    private suspend fun generateTextOverStream(
        providerSetting: ProviderSetting.OpenAI,
        messages: List<UIMessage>,
        params: TextGenerationParams
    ): TextGenerationResult {
        val requestBody = buildRequestBody(
            providerSetting = providerSetting,
            messages = messages,
            params = params,
            stream = true,
        )
        val request = Request.Builder()
            .url("${providerSetting.baseUrl}${providerSetting.responsesPath}")
            .headers(providerSetting.mergeCustomHeaders(params.customHeaders))
            .post(json.encodeToString(requestBody).toRequestBody("application/json".toMediaType()))
            .addHeader(
                "Authorization",
                "Bearer ${keyRoulette.next(providerSetting.apiKey, providerSetting.id.toString())}"
            )
            .addHeader("Content-Type", "application/json")
            .addHeader("Accept", "text/event-stream")
            .configureReferHeaders(providerSetting.baseUrl)
            .configureSessionHeaders(providerSetting.baseUrl, params.sessionId)
            .build()

        if (Logging.isDebugLoggingEnabled()) {
            Log.i(TAG, "generateText(stream): ${json.encodeToString(redactSecrets(requestBody))}")
        }

        val terminal = CompletableDeferred<JsonObject>()

        fun fail(error: Throwable) {
            if (!terminal.isCompleted) terminal.completeExceptionally(error)
        }

        val listener = object : EventSourceListener() {
            override fun onEvent(
                eventSource: EventSource,
                id: String?,
                type: String?,
                data: String
            ) {
                if (terminal.isCompleted) return
                if (data.trim() == "[DONE]") {
                    fail(IOException("Response stream ended without response.completed"))
                    return
                }
                val payload = runCatching {
                    json.parseToJsonElement(data).jsonObject
                }.getOrElse { error ->
                    fail(
                        ResponseStreamFailureException(
                            receivedMeaningfulOutput = false,
                            message = "Response stream contained invalid JSON: ${error.message.orEmpty()}",
                            cause = error,
                        )
                    )
                    return
                }
                when (payload["type"]?.jsonPrimitive?.contentOrNull ?: type) {
                    "response.completed", "response.incomplete" -> {
                        val response = payload["response"]?.jsonObject
                        if (response == null) {
                            fail(
                                ResponseStreamFailureException(
                                    receivedMeaningfulOutput = false,
                                    message = "Terminal event carried no response object",
                                )
                            )
                        } else {
                            terminal.complete(response)
                        }
                    }

                    "response.failed", "error" -> fail(parseResponseStreamError(payload, type))
                }
            }

            override fun onFailure(eventSource: EventSource, t: Throwable?, response: Response?) {
                if (terminal.isCompleted) return
                val body = response?.body?.stringSafe()
                val detail = runCatching {
                    body?.takeIf { it.isNotBlank() }?.let {
                        json.parseToJsonElement(it).parseErrorDetail()
                    }
                }.getOrNull()
                fail(
                    detail ?: (t ?: IOException(
                        "Response stream failed${response?.code?.let { " (HTTP $it)" }.orEmpty()}"
                    ))
                )
            }

            override fun onClosed(eventSource: EventSource) {
                fail(
                    ResponseStreamFailureException(
                        receivedMeaningfulOutput = false,
                        message = "Response stream closed before response.completed",
                    )
                )
            }
        }

        val eventSource = EventSources.createFactory(client).newEventSource(request, listener)
        try {
            return parseResponseOutput(terminal.await())
        } finally {
            eventSource.cancel()
        }
    }
