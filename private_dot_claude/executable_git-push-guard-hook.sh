#!/bin/bash
# PreToolUse hook (Bash matcher): denies pushing to main/master in any repo whose
# origin is not under github.com/rkage. Those repos are PR-driven; only rkage/*
# ships straight to main.
input=$(cat)
cmd=$(jq -r '.tool_input.command // empty' <<<"$input")
cwd=$(jq -r '.cwd // empty' <<<"$input")

re='(^|[;&|[:space:]])git([[:space:]]+-C[[:space:]]+[^[:space:]]+)?[[:space:]]+push([[:space:]]|$)'
[[ $cmd =~ $re ]] || exit 0

dir=$cwd
re_c='git[[:space:]]+-C[[:space:]]+([^[:space:]]+)[[:space:]]+push'
[[ $cmd =~ $re_c ]] && dir=${BASH_REMATCH[1]/#\~/$HOME}

url=$(git -C "$dir" remote get-url origin 2>/dev/null) || exit 0
[[ $url =~ github\.com[:/]rkage/ ]] && exit 0

# Words after `push`, minus flags: remote and refspecs.
args=()
for w in ${cmd#*push}; do
  [[ $w == -* || $w == [\;\&\|]* ]] && { [[ $w == -* ]] && continue || break; }
  args+=("$w")
done

hits_main=false
if ((${#args[@]} <= 1)); then
  branch=$(git -C "$dir" symbolic-ref --short -q HEAD 2>/dev/null)
  [[ $branch == main || $branch == master ]] && hits_main=true
else
  for r in "${args[@]:1}"; do
    [[ $r =~ (^|:)(refs/heads/)?(main|master)$ ]] && hits_main=true
  done
fi

if $hits_main; then
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Blocked: this repo (%s) is not under github.com/rkage, so it ships by PR. Push a branch and open a PR instead of pushing to main."}}' "$url"
fi
