#!/usr/bin/env bash
set -euo pipefail

tool="${CRUSH_TOOL_NAME:-bash}"

case "$tool" in
  agent|agent_dispatch|agent_send|agent_status|agent_stop|task)
    printf '{"decision":"allow"}\n'
    exit 0
    ;;
esac

if [[ "$tool" != "bash" ]]; then
  printf 'Tool %s is denied by shell permissions policy\n' "$tool" >&2
  exit 2
fi

cmd="${CRUSH_TOOL_INPUT_COMMAND:-}"

rules=(
  "deny:*"

  "allow:ls"
  "allow:ls *"
  "allow:pwd"
  "allow:cat *"
  "allow:head *"
  "allow:tail *"
  "allow:grep *"
  "allow:rg *"
  "allow:which *"
  "allow:find *"
  "deny:find *-delete*"
  "deny:find *-exec*"
  "deny:find *-ok*"
  "deny:find *-fprint*"
  "deny:find *-fls*"
  "allow:sed --sandbox *"

  "allow:git status"
  "allow:git status *"
  "allow:git diff"
  "allow:git diff *"
  "allow:git log *"
  "deny:git add *"
  "deny:git commit *"
  "deny:git push *"
  "deny:git reset --hard *"
  "deny:git clean *"
  "deny:git -c *"

  "deny:rg *--pre*"
  "deny:sudo *"
  "deny:rm *"
  "deny:curl *"
  "deny:wget *"
)

decision="deny"
matched="*"
for rule in "${rules[@]}"; do
  effect="${rule%%:*}"
  pattern="${rule#*:}"
  if [[ "$cmd" == $pattern ]]; then
    decision="$effect"
    matched="$pattern"
  fi
done

if [[ "$decision" == "allow" ]]; then
  if [[ "$cmd" =~ [\;\|\&\`\>\<\$\(\)] ]] || [[ "$cmd" == *$'\n'* ]] || [[ "$cmd" == *$'\r'* ]]; then
    decision="deny"
    matched="shell metacharacters"
  fi
fi

if [[ "$decision" == "allow" ]]; then
  printf '{"decision":"allow"}\n'
else
  printf 'Command denied by shell permissions policy (matched: %s)\n' "$matched" >&2
  exit 2
fi
