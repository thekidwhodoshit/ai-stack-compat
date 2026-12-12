# RikkaHub mainline: sub-agent delegation — design brief

Status: **design agreed, decisions recorded 2026-12-12, not implemented.** This file is
the complete record of the discussion that produced the design, written to be
self-contained: an implementer or another model should need nothing outside it.
Written 2026-12-12.

---

## 1. The stack and the vehicle

- [rikkahub/rikkahub](https://github.com/rikkahub/rikkahub) — mainline: a native Android
  LLM chat client (Kotlin/Compose) that has grown its own agent surface: multi-step tool
  loop, proot Linux workspace, Phone Use, MCP, skills, SSH, file-based memory.
- The fork chain `rikkahub → ExTV/rikkahub-agent → wuyhong715/rikkahub-agent-pure` adds
  agent features (and, in Pure, long-run hardening). Mainline has none of Pure's
  additions.
- This repository (`ai-stack-compat`) publishes patched builds of upstream apps as
  releases. A feature lands as **anchored, asserted edits** in `rikkahub/apply-compat.sh`
  and ships as a release tagged `rikkahub/<upstream-tag>-p<8-hex-of-patch-hash>`, signed
  with this repo's key, built by a workflow that resolves the newest upstream tag.
- The previous `rikkahub/` line (the "Moxw line") patched the Pure fork's `-moxw` tags
  with six fork-specific bug fixes. It was retired on 2026-12-12: those bugs are fork
  artifacts and mainline has none of them. Its releases remain as history.

**Operator's setup:** mainline rikkahub on OpenRouter. The only paid model is DeepSeek
(v4.1 flash line); free OpenRouter models are available for grunt work. Usage is
homelab-heavy: SSH, service configs, logs, long multi-tool agent turns.

## 2. The problem

Chat-completion APIs are stateless: every request must carry the whole conversation from
the top. An agent loop therefore re-sends the full conversation on **every step**, and
every tool result lands in the conversation permanently. Consequences the operator
observed directly:

- OpenRouter activity shows the whole chat's tokens billed behind every tool call.
- One reported run charged ~212K tokens in a single turn.
- Bulk in the main context is not just a billing problem: it consumes the context window
  and dilutes attention, degrading every later answer.

## 3. What is already solved — do not rebuild

- **Prompt caching.** DeepSeek auto-caches; identical prefixes bill at ~1/10th. The
  operator confirms this already works on their account (cache discounts visible in
  OpenRouter activity). Mainline's Claude provider also has a caching toggle (default
  off, per provider, with TTL) — but the OpenAI-compatible path used by OpenRouter sends
  no cache directives, which DeepSeek does not need. **No caching feature is required.**
- **Compaction.** Mainline already has manual *and* automatic context compression
  (`SessionActivity.Compressing`, `autoCompressedReplyId`). Not a gap.
- **Ruled out by design:** session-addressed chaining (OpenAI Responses API
  `previous_response_id`). It stores the conversation server-side as the provider's copy,
  which breaks message editing, regeneration, forking, and mid-conversation provider
  switching — all core rikkahub behaviors. The default protocol is stateless and
  content-matched by design; build within it.

## 4. The reasoning chain (why sub-agents)

This is the core of the idea. Each step is load-bearing.

1. **A chat model is a stateless function**: text in, tokens out, no memory between
   calls. Everything the model "knows" about its task is text in the current request.
   Remove the text, and the knowledge does not exist anywhere.
2. **A KV cache is not memory.** It is the saved *computation* of the exact input text,
   position by position, matched by content. It cannot be attached to text that was not
   sent, and nothing in a small request points at a large past conversation.
3. **Therefore every cost lever is one of two kinds**: make re-reading the same text
   cheaper (caching — already done, §3), or make the request smaller.
4. **A sub-agent is the second lever**: a place for a task's bulk to live and die that is
   not the main conversation. Small brief in, small answer out, bulk stays inside. The
   child's context starts near zero and grows only with its own task.
5. **A full-return sub-agent is a courier and is strictly worse than no sub-agent**: the
   bulk re-enters the parent anyway, plus the courier's fees. Full return is an escape
   hatch for material the parent will keep working on, never a default.
6. **Writes are the same disease with worse pricing.** Output tokens are never cached and
   bill higher than input; authoring a large file costs full output price; and the
   write→test→error→fix loop dumps every iteration into the parent context. Delegation
   moves authoring onto cheap/free output rates — or converts parent *authoring* into
   parent *reviewing*, which bills as cached input.
7. **Hallucination asymmetry**: copying is a low-risk operation (the model reproduces
   what is in view); synthesis is where hallucination lives (gaps filled from prior
   knowledge). So the design trusts a sub only to **locate and copy**, and forces every
   claim or mutation to come back with its raw source attached.

## 5. The feature

A `dispatch` tool in the main conversation's toolset. Mainline has no sub-agent feature
today; this is a genuine build.

**Dispatch parameters**

| Parameter | Meaning |
| --- | --- |
| `brief` | One job, stated small. The minimal text that makes a fresh context know its one task. |
| `model` | The worker model. **No default: every dispatch names its worker explicitly** (or references a saved per-model subagent entry). If no worker model resolves, the dispatch fails with a readable error instead of silently using the parent's model. |
| `tools` | The allowed toolset for this job — read and/or write groups; SSH / workspace / shell for homelab work. Tool schemas are input tokens in the child's bootstrap and every child step, so narrow beats complete. **This toolset is the child's permission boundary** (see §8.1). |
| `return` | One of `full`, `verbatim`, `answer` (below). |

**Return shapes**

- `full` — the whole file/content comes back into the parent. For working-set material
  the parent will keep using for the rest of the session (homelab debugging: the config
  comes in once and stays relevant all evening). Deliberate choice, paid for knowingly.
- `verbatim` — located block(s) with **file path + line numbers**. The sub is trusted to
  find and copy, not to interpret; location errors are checkable by line number.
- `answer` — the answer, where **every factual claim carries the verbatim quote that
  backs it**, plus a **pointer**: the full output is parked to a workspace file and the
  parent can pull slices on demand. For one-shot work.

**Writes carry receipts.** Every mutation returns what it put on disk (diff or full
content) plus the command log. The brief pins the exact destination path. The residual
risk a receipt does not cover is a wrong destination, which the brief's path removes.
Reviewing a receipt bills as cached input, not output.

**Execution.** A nested run of mainline's own `AgentLoop` inside the dispatch tool's
execute: fresh message list seeded with the sub's system prompt + brief, driven to
completion, return shape applied, result becomes the tool output. Depth 1: a sub cannot
spawn subs. The child runs auto-approved **within its allowed toolset** (§8.1). The
child's transcript is preserved as the dispatch tool call's expandable detail — the
operator's audit window for sub mistakes, reusing mainline's existing expandable
tool-call UI. A free-tier rate-limit cap hit mid-job is a normal reported failure, not a
crash.

**Threshold rule.** Delegate when the task's tool traffic will be big; do it inline when
it is small. The dispatch overhead is a few thousand tokens once; if the task would have
produced ~300 tokens of tool output anyway, the brief alone costs more than the work.

## 6. Economics

- **Dispatch overhead:** parent writes the brief (~100–500 output tokens); child
  bootstrap is its system prompt + tool schemas + brief (~1–3K input, estimate — once,
  then ~1/10 cached for the rest of the child loop); child loop on a free model ≈ 0.
- **What is avoided:** a 5K-token tool result welded into the parent re-sends on every
  future parent step. At 50 further turns: 250K token-equivalents of traffic (billed at
  cache rates), plus permanent window and attention cost. The bulk instead dies inside
  the child.
- **Writes:** authoring on the parent costs full output price (never cached). Delegating
  transport/authoring to a free sub, or converting parent authoring into parent review
  (cached input), attacks the only part of the bill caching cannot touch.
- **Model assignment policy:** transport writes, parent-authored writes, and all
  read/locate work → free sub, without concern. Sub-authored writes (brief carries only
  requirements) → paid-cheap sub, with the receipt review as the safety net. The worker
  model is always named explicitly (§8.2).

## 7. Facts verified in mainline code (default branch, Dec 2026)

- `AgentLoop` (ai/src/main/java/me/rerere/ai/agent/AgentLoop.kt): tool outputs go
  straight into message parts; no truncation, no budget; approval gating, maxSteps,
  retry, notice expansion all exist.
- `Assistant` has `contextMessageLimit` (message-count truncation) and `maxTokens`
  (output cap). No tool-result budget of any kind.
- Claude provider: `promptCaching` toggle, default **false**, breakpoints on system
  prompt / tools / second-to-last user message, TTL 5m/1h.
- No sub-agent feature exists in mainline (tool registry has no dispatch; forks added
  theirs).
- Pending verification before implementation: how tool approval states are set per tool
  call (so a child can run auto-approved inside its toolset), and how assistant toolsets
  compose (so the dispatch's `tools` maps onto existing groups).

## 8. Decisions (operator, 2026-12-12)

1. **Child approvals: pre-authorized per dispatch.** The main model or the operator
   approves what the sub can and cannot do by setting the brief's allowed toolset; the
   dispatch itself is the approval moment. Within the toolset the child runs unattended;
   there is no per-call prompting from the child. The toolset is therefore the security
   boundary and must be visible to the operator before the run starts. Honest limit of
   this choice: the boundary caps blast radius but does not police behavior inside it —
   content the child reads (e.g., a hostile page) could steer it to misuse tools it was
   granted. Toolsets stay narrow and receipts exist partly for this reason.
2. **Worker model: explicit, no default.** Every dispatch names its worker model, or
   references a saved per-model subagent entry. There is no per-assistant and no global
   fallback; an unresolvable worker fails the dispatch with a readable error.
3. **Depth: one level.** A sub cannot spawn subs. Every audit trail is exactly two
   levels deep: parent and child.

## 9. Shelved or ruled out (do not re-propose without new cause)

- Prompt-caching feature — already working for the operator (§3).
- Compaction work — mainline has it (§3).
- Session chaining — breaks core rikkahub behaviors (§3).
- Tool-result budget / spill / pager (the old "moxw feature list") — plausible, on the
  shelf, not confirmed needed by the operator's actual usage.
- Full-return as the default return shape — courier (§4.5).
- Porting the retired Moxw bug fixes — the bugs are fork artifacts, absent in mainline.
- Recursive sub-agents — decided against (§8.3).

## 10. Build order

1. This design document. *(this file, decisions recorded)*
2. Unpark the vehicle: a `rikkahub` workflow — resolve newest mainline tag (plain semver,
   exclude `nightly`), checkout, apply `rikkahub/apply-compat.sh`, sign with the repo
   key, publish `rikkahub/<tag>-p<hash>` + SHA256SUMS + the `logs` branch sink. Nothing
   can ship without it.
3. The feature as anchored, asserted edits in `rikkahub/apply-compat.sh`; the first run
   of the patched source is the vehicle's first build.
4. After landing: compare OpenRouter per-turn token/cost on a multi-tool turn before and
   after, to confirm the saving is real on the operator's own traffic.
