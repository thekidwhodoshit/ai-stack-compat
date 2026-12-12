# Sub-agent line — v2 backlog

Small record of agreed-but-not-built work, newest thinking at the bottom.

## 1. Sub-agent configuration UI (operator request, 2026-12-12)

v1 has no settings surface: the dispatch tool is unconditional, the sub's system prompt
is code, and the worker model must be named on every dispatch. What the UI version
should cover, modeled on patterns rikkahub already has (assistant detail pages, model
pickers, the Local Tools toggles):

- **Worker model profiles** — named entries: model + system prompt + toolset preset +
  default return shape. Decision 2 (no default worker) stays: profiles make naming cheap
  without adding a fallback. Per-assistant "preferred profile" is fine; a silent global
  default is not.
- **Visible, editable sub system prompt** — today it lives only in
  `rikkahub/patches/subagent-tools.kt` (`childSystemPrompt(shape)`), alongside the
  dispatch tool's own description. The operator should be able to read and adjust both
  without rebuilding.
- **Toolset presets** — reuse the per-group / per-tool toggle UI so approving a dispatch
  isn't the first time the operator sees what the sub would get.
- **Kill switch** — enable/disable the dispatch tool per assistant. Flagged as a gap
  during the first Invalid-request debugging: there was no way to A/B the tool from
  settings, only by rebuilding. *(SHIPPED 2026-12-12: subAgentEnabled + the Sub Agent
  card on the Basic page, along with worker picker, thinking level, step budget, return
  shape, prompt override, and the auto-approve toggle.)*
- Current interim answer for all of the above: the patch fragment *is* the config —
  edit `patches/subagent-tools.kt`, rebuild, reinstall.

## 2. Sub-agent-only MCP servers (operator request, 2026-12-12)

**Want:** MCP servers whose tools the MAIN model never sees — only dispatched subs can
be granted them — selected per assistant. The operator's use case: repo-touching MCP
tools available to the crew, invisible to the front office.

**Design (worked out, ready to implement):**

- Field: `subAgentMcpServers: Set<Uuid> = emptySet()` on Assistant.
- Semantics: a server in `mcpServers` stays main-facing (main + subs can use it). A
  server in `subAgentMcpServers` but NOT in `mcpServers` is **sub-only**: excluded from
  the parent's declared tools, grantable only through a dispatch.
- `ChatToolFactory.createTools`: split the MCP block — parent list keeps
  `assistant.mcpServers` tools as-is; `subOnlyMcpTools =
  mcpManager.getAllAvailableTools(assistant.copy(mcpServers = subAgentMcpServers -
  mcpServers))` builds the sub-only pool (name-validate like mainline does). The
  dispatch factory gains a `subOnlyPool` parameter; the child's grant pool is
  `grantedPool + subOnlyPool`.
- **Discoverability:** the main model can't see sub-only tool names (they're not
  declared to it), so the dispatch tool's `description` — rebuilt per request —
  appends the grantable sub-only tool names. The model grants them by name in `tools`.
- **UI:** `McpPicker` is hardwired to `assistant.mcpServers` (reads and toggles that
  exact field), so it needs a variant taking the selected set + toggle callbacks, or an
  inline picker composable in the fragment. Server list source: `AssistantBasicContent`
  has no `McpServerConfig` list — plumb it through `AssistantDetailVM` (add a flow) or
  read from the settings store.
- **Known v1 acceptance:** sub-only MCP tools bypass the parent's 32KB output-truncation
  wrapper (the wrapper wraps the parent list; the sub-only pool is passed unwrapped).
  Flooding stays contained to the child context; the return shape caps what reaches the
  parent. Wrapping the sub-only pool the same way is a follow-up line, not a blocker.
- **Status quo note:** without this, subs already inherit the assistant's MCP selection
  exactly (grant pool = parent list), and the MCP server's own token scoping remains the
  repo-access boundary. The gap this closes is specifically "subs have MCP, main model
  does not".
