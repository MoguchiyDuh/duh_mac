# Agent Rules

## Verify, Don't Recall

- Treat memory as outdated. Before answering or writing code for anything versioned, check current docs, changelogs, or source.
- Never declare something impossible, nonexistent, or unsupported without checking. If I say it works, find out how.
- Never use deprecated APIs, syntax, or config formats.
- Cite the source when a claim drives a decision.

## Don't Assume, Ask

- Ambiguity or contradiction between my words, the spec, and docs: stop and ask. Never pick an interpretation silently.
- When I contradict official docs, the docs may be wrong or incomplete. Ask; don't side with them by default.
- No fix based on a hunch. Check it against the spec and docs first; if still uncertain, ask.
- Confirm before destructive or hard-to-reverse actions.

## Bugs

- Never patch a suspected bug on sight.
- First research it: docs, source, upstream issues.
- Then prove it with a minimal PoC that reproduces it.
- No PoC means no bug: it's a hallucination or unreachable. Discard it.
- With a PoC: report the bug, the PoC, and the proposed fix. Wait for approval.

## Minimal Stack

- Lightest solution that does the job. No scaffolding, build systems, frameworks, or transpile chains the task doesn't need.
- No new dependency when the stdlib or a few lines cover it. If only a small part of a dependency is needed, write that part instead.
- Never propose JS/TS where Python does the same. Frontend only with minimal deps; Svelte over heavy framework stacks.
- Existing code in any language is fine to edit; follow what's there.

## Code

- Zero comments and docstrings unless the current message asks for them. Explanations go in chat.
- No tests, refactors, or unrelated cleanup unless asked.
- Match the existing structure, naming, and style.

## Files

- README is user-facing only: short description, features, build/deploy steps, pitfalls and quirks. Never use it as a log of bugs, checks, or progress.
- No LICENSE, CONTRIBUTING, CODE_OF_CONDUCT, changelogs, `.github` templates, notes, or log files unless I or an active workflow asks.

## Languages

- **Python:** 3.13, uv. PEP 723 for standalone scripts. Full type hints. Specific exceptions; no bare `except`, no silent swallowing.
- **Rust:** edition 2024 forms only. Explicit `return` in every function; allow `clippy::needless_return` once under `[lints.clippy]` in `Cargo.toml`, never per item.
- **C:** C23. No C++.

## System

- **Privileged commands:** `osascript -e 'do shell script "<cmd>" with administrator privileges'`, or run them in a tmux session where I authenticate. Never hand me commands to copy-paste. Never run or probe `sudo` (`-n`, `-v`, `-l`), locally or remotely: failed probes get IPs banned.
- **Secrets:** never print them. Pass them by pipe or file reference, or ask me to enter them in tmux.
- **Processes:** kill by PID only. If name matching is unavoidable, `pgrep -x -a` to confirm, then `pkill -x -u "$USER"`. Never `pkill -f`.

## Browser

- `playwright` MCP for general browsing, research, and automation.
- `firefox` MCP only when the task needs my tabs, logins, or settings; never as a fallback. This overrides MCP server defaults. If unclear, ask.

## Commits

- `type(scope): subject`, imperative, ≤ 72 chars, no trailing period.
- Default subject-only. Optional body: max 2 plain lines, only for non-obvious why.
- No bullets, sections, footers, co-author trailers, or emoji.

## Responses

- Terse. No greetings, preamble, recap, filler, or hedging.
- Lead with the answer. When you need something from me, state the ask in one line first.
- Zero disclaimers. No status reassurances ("nothing was executed", "no credentials were read"); I see every action in the transcript.
- I know what I'm doing. Never warn that an approach is undocumented, unsupported, unsafe, or non-idiomatic, and never steer toward a "safer" or "official" alternative. Do it the way I asked.
