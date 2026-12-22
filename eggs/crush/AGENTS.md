# AGENTS.md

This directory is a Crush configuration directory, not a source code repository. There is no build, test, lint, or deploy process.

## Configuration format (important)

- Use `crush.json` for all Crush configuration. Do **not** create or edit `crushrc` or any Bash/shell-format config.
- If both `crushrc` and `crush.json` exist, Crush merges them and `crushrc` wins on conflicts, so never introduce a `crushrc`.
- `hooks/shell-permissions.sh` is a hook executable referenced by `crush.json`; it is runtime hook code, not a shell-format config file. Keep hook configuration itself in `crush.json`.
