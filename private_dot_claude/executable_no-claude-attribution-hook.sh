#!/bin/bash
# PreToolUse hook (Bash matcher): blocks git commits and GitHub PR/issue text that
# carry a Claude attribution trailer. Config toggles like attribution.commit only
# suppress the harness's own auto-injected trailer; they can't stop a model from
# typing the text itself, so this checks the literal command content, plus any
# message file passed with -F/--file.
cmd=$(jq -r '.tool_input.command // empty')

re_scope='git[[:space:]]+(-C[[:space:]]+[^[:space:]]+[[:space:]]+)?commit|gh[[:space:]]+(pr|issue)[[:space:]]+(create|edit|comment)'
[[ $cmd =~ $re_scope ]] || exit 0

text=$cmd
re_file='(-F|--file)[[:space:]=]+([^[:space:]]+)'
if [[ $cmd =~ $re_file ]]; then
  f=${BASH_REMATCH[2]//[\'\"]/}
  [[ -r $f ]] && text+=$'\n'$(cat "$f")
fi

if grep -qiE 'co-authored-by:[[:space:]]*claude|generated with \[?claude code' <<<"$text"; then
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Blocked: message contains a Claude attribution trailer (Co-Authored-By: Claude / Generated with Claude Code). Remove it and retry. This is never wanted unless a system-reminder explicitly supplies attribution text."}}'
fi
