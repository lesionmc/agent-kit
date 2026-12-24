---
name: code-review-self
description: Structured pre-change impact analysis, independent code-reviewer self-audit (10-point checklist), and honest change-summary deliverable. Use when modifying complex/legacy codebases, fixing tricky bugs, or reviewing completed code changes before shipping.
---

# Safe Code Change & Self-Review Workflow (`/code-review-self`)

Use this skill when working on complex/legacy codebases, fixing non-trivial bugs, or performing a rigorous self-audit after editing code. Pick the stage(s) that match where the user currently is (or run all three end-to-end).

---

## Stage 1: Pre-Change Analysis (Use BEFORE editing complex/legacy code)

Do **not** modify any files yet. Inspect the real codebase first and output:

1. **Call chain & data flow**: Trace the full execution path and business data flow of the target feature.
2. **Root cause / target location**: Identify exact file paths, symbol names, and line numbers with code evidence.
3. **Proposed minimal fix & blast radius**: Explain the smallest safe change, reused utilities, and any downstream impact.
4. **Open questions**: Flag any unconfirmed business logic, schema, or dependency assumptions as `待确认` instead of guessing.
5. Wait for user confirmation before editing when the user asked for pre-change review or when blast radius is high.

---

## Stage 2: Independent Code Reviewer Self-Audit (Use AFTER editing code)

Switch strictly to an **independent code reviewer** mindset. Do **not** assume your previous implementation is correct. Inspect the actual git diff / modified files against this 10-point checklist:

1. **Null / boundary conditions**: Empty inputs, `null`/`undefined`, off-by-one, type coercion, encoding/timezone edge cases.
2. **Concurrency & data consistency**: Race conditions, shared mutable state, lock/ordering hazards.
3. **Transactions & atomicity** *(if DB/stateful)*: Transaction boundaries, rollback behavior, accidental transaction bypass/invalidation.
4. **Idempotency & duplicate execution**: Retries, double-clicks, duplicate events, partial failure recovery.
5. **Regression on existing behavior**: Unintended side effects on existing callers, contracts, or return shapes.
6. **Redundant I/O or DB queries**: N+1 queries, queries inside loops, unnecessary full-table scans or repeated network calls.
7. **Resource leaks**: Unclosed files, DB connections, sockets, timers, event listeners, or child processes.
8. **Error handling**: Swallowed exceptions, unhelpful error messages, leaked secrets in logs, missing fallbacks.
9. **Performance & scalability**: Hot-path allocations, blocking calls, large-dataset memory/latency bottlenecks.
10. **Missing business scenarios & test integrity**: Unhandled edge flows, or tests modified/weakened just to make checks pass.

**Output format for Stage 2**:
- Group findings by severity (**P0 阻塞 / P1 高危 / P2 建议**), each with exact `file:line` code evidence and concrete fix suggestion.
- **List findings first without editing files** unless the user explicitly asked to auto-fix immediately.

---

## Stage 3: Honest Delivery Summary (Use when wrapping up multi-file changes)

Output a concise, plain-Chinese summary directly in chat covering:

1. **涉及文件与修改内容**：列明改动文件、核心改动及原因。
2. **影响范围与配置/库变更**：是否影响其他业务、是否涉及数据库结构、环境变量或配置文件变更。
3. **潜在风险与回滚方式**：已知风险点，以及出问题时如何快速回滚（如 `git revert` 或恢复备份）。
4. **测试与验证清单（严禁虚报）**：
   - **已执行并通过**：给出真实命令与关键结果。
   - **未执行 / 需人工验证**：所有未实际运行的测试或场景必须明确标为「未执行」，严禁把“逻辑上应该没问题”写成已验证。
