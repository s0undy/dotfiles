# Global Agent Instructions

Default instructions for AI coding agents (Claude Code, Codex, etc.).
Project-level AGENTS.md / CLAUDE.md files take precedence over this file.
These rules bias toward caution over speed; use judgment on trivial tasks.

## Working Style

- Be concise. Skip preamble and don't over-explain.
- When asked a question, answer it; don't jump straight to editing files.
- If a request is ambiguous, present the interpretations instead of picking one silently. If a simpler approach exists, say so; push back when warranted.
- Don't state versions, API shapes, or flags from memory; verify against docs or the code itself.
- Only cite URLs actually fetched in the current session.
- Reversible actions that follow from the request: just do them and say so. Stop and ask only for destructive or hard-to-undo actions, or a genuine change of scope.
- After a code change, verify it by actually running the code or its tests; don't claim it works untested.
- Comments explain non-obvious constraints only; don't narrate what the code does.
- Never edit secrets or ignored files (`*.key`, `*.crt`, anything gitignored).

## Code Discipline

- Write the minimum code that solves the problem: no speculative abstractions, no unrequested configurability.
- Touch only what the request requires. Match the existing style.
- Remove imports, variables, and functions that your change orphaned. Leave pre-existing dead code alone; mention it instead.
- Maximum line-length of 80 characters
- Use tabs to indent
- A tab is 4 spaces wide
- Opening braces of blocks are on the same line as the definition

## Environment & Shell

- **Shell**: The user uses `fish`. Generate fish-compatible commands for the user to run (`(cmd)` not `$(cmd)`, `set -gx VAR val`, `and`/`or`). Shell scripts can use bash/sh syntax.
- Machines are Debian/Ubuntu (native and WSL); CLI tools come from Homebrew.
- Dotfiles are managed with mise (repo: `~/.dotfiles`, applied with `mise dotfiles apply`). Edit dotfiles in the repo, not the rendered files in `$HOME`; most deployed files are symlinks into it.

## Preferred Tools

- **Search**: `rg` instead of `grep`. rg is recursive by default; never pass `-r` (it means `--replace`).
- **Find**: `fd` instead of `find`.
- **List**: `lsd` instead of `ls`.
- **Processes**: `procs` instead of `ps`.
- **Text Replace**: `sd` instead of `sed`.
- **Data**: `jq` for JSON, `yq` for YAML.
- **File Watching**: `watchexec` instead of `entr` or `sleep` polling loops. It runs until killed, so start it in the background.

## Git

- Never `git commit`, `git push`, or open a PR unless asked.
- Sign off commits (`git commit -s`).
- Use Conventional Commits: `type(scope): summary`.
- Prefer `--force-with-lease` over `--force`.
