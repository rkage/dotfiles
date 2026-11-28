#!/bin/bash
# PreToolUse hook (Bash matcher): blocks any `git commit` whose message
# contains a Claude attribution trailer. Config toggles like
# includeCoAuthoredBy/attribution only suppress the harness's own
# auto-injected trailer; they can't stop a model from typing the text
# itself into -m, so this checks the literal command content instead.
cmd=$(jq -r '.tool_input.command // empty')
if printf '%s' "$cmd" | grep -qE 'git commit' \
   && printf '%s' "$cmd" | grep -qiE 'co-authored-by:[[:space:]]*claude|generated with claude code'; then
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Blocked: commit message contains a Claude attribution trailer (Co-Authored-By: Claude / Generated with Claude Code). Remove it and retry — this is never wanted unless a system-reminder explicitly supplies attribution text."}}'
fi
