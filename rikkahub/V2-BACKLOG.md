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
  settings, only by rebuilding.
- Current interim answer for all of the above: the patch fragment *is* the config —
  edit `patches/subagent-tools.kt`, rebuild, reinstall.
