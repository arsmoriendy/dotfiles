# AGENTS.md

This directory is a Crush configuration directory, not a source code repository. There is no build, test, lint, or deploy process.

## Configuration format (important)

- Use `crushrc` for all Crush configuration. Do **not** create or edit `crush.json`.
- `crushrc` is a Bash script that builds config with Crush builtins (`provider`, `hook`, `option`, etc.).
- `hooks/shell-permissions.sh` is a hook executable referenced by `crushrc`; it is runtime hook code, not a shell-format config file. Keep hook configuration itself in `crushrc`.
