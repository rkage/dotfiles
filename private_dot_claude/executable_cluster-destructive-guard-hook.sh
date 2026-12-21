#!/bin/bash
# PreToolUse hook (Bash matcher): forces a confirmation prompt for cluster commands
# that can lose data or take nodes down. Mirrors knowledge/cluster-safety.md and
# adds the Ceph operations that autoMode.soft_deny doesn't cover.
cmd=$(jq -r '.tool_input.command // empty')

talos='talosctl[[:space:]].*(reset|reboot|shutdown|upgrade|apply-config|etcd[[:space:]]+(remove-member|forfeit-leadership|alarm[[:space:]]+disarm|snapshot[[:space:]]+restore)|bootstrap)'
etcd='etcdctl[[:space:]].*(member[[:space:]]+remove|snapshot[[:space:]]+restore)'
ceph='ceph[[:space:]].*(osd[[:space:]]+(purge|rm|destroy|out|crush[[:space:]]+(remove|rm))|osd[[:space:]]+pool[[:space:]]+(rm|delete)|osd[[:space:]]+pool[[:space:]]+set[[:space:]]+[^[:space:]]+[[:space:]]+(size|min_size|crush_rule)|crush[[:space:]]+(rule|remove|rm|set))'

for re in "$talos" "$etcd" "$ceph"; do
  if [[ $cmd =~ $re ]]; then
    printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"Destructive cluster command. Confirm the target node/pool and that cluster health is OK first (see knowledge/cluster-safety.md)."}}'
    exit 0
  fi
done
