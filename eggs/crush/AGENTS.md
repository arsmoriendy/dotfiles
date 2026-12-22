# AGENTS.md

This directory is a Crush configuration directory, not a source code repository. There is no build, test, lint, or deploy process.

## Configuration format (important)

- Use `crush.json` for all Crush configuration. Do **not** create or edit `crushrc` or any Bash/shell-format config.
- If both `crushrc` and `crush.json` exist, Crush merges them and `crushrc` wins on conflicts, so never introduce a `crushrc`.
- `hooks/shell-permissions.sh` is a hook executable referenced by `crush.json`; it is runtime hook code, not a shell-format config file. Keep hook configuration itself in `crush.json`.

## Layout

- `crush.json`: schema `https://charm.land/crush.json`. Defines the `PreToolUse` hook, an empty `mcp` object, and `providers` with most built-in providers explicitly set to `"disable": true`.
- `commands/`: empty directory.
- `hooks/shell-permissions.sh`: permission policy invoked by the `PreToolUse` hook.

## Hook policy gotchas

- The `PreToolUse` hook matches `^(bash|terminal|task|agent_dispatch|agent_send)$` with a 5 second timeout.
- In `shell-permissions.sh`, every tool other than `bash` is denied immediately (exit 2). This includes `terminal`, `task`, `agent_dispatch`, and `agent_send`.
- Bash commands default to deny. Rules are evaluated in order and the last matching pattern wins.
- Allowed commands are read-only utilities and git inspection (`ls`, `pwd`, `cat`, `head`, `tail`, `grep`, `rg`, `which`, `find`, `sed --sandbox`, `git status`, `git diff`, `git log`), with explicit denies for destructive `find` flags and git mutations such as `add`, `commit`, `push`, `reset --hard`, `clean`, and `-c`.
- Even when a command matches an allow rule, any shell metacharacter (`;`, `|`, `&`, backtick, `>`, `<`, `$`, `(`, `)`) or newline causes denial. Avoid chaining commands in a single bash call.
- The script reads `CRUSH_TOOL_NAME` and `CRUSH_TOOL_INPUT_COMMAND`, printing `{"decision":"allow"}` on success or a deny reason to stderr with exit code 2.
