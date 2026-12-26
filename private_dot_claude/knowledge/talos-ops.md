# Talos operations

Applies to any node-level change. All mutating `talosctl` commands need my explicit go-ahead naming the node (see CLAUDE.md).

## Before any change
1. `talosctl health` and `talosctl etcd status` clean on all control-plane nodes. Stop if etcd is degraded or missing a member.
2. `ceph status` is HEALTH_OK with all PGs active+clean (see `ceph-rook.md`). Don't take a node down while Ceph is rebalancing or degraded.
3. Working tree is clean and the config is rendered from the layers in `talos/` (`cluster.yaml`, the machine type, `nodes/<node>.yaml`) by `talos.nu`, not hand-edited.

## Rules
- One node at a time. Wait for the node Ready, etcd healthy and Ceph back to HEALTH_OK before the next.
- Control-plane nodes: never take down more than one; losing quorum is the failure that matters here.
- Config changes: run `talosctl apply-config --dry-run` first and read the diff. Prefer the least disruptive mode (`--mode=no-reboot` or `auto`) and say which applies.
- Upgrades: confirm the Talos and Kubernetes version pairing from the Talos release notes; upgrade Talos first, Kubernetes after. Check release notes for CNI/CSI cross-impacts.
- Take an etcd snapshot before upgrades or control-plane changes.
- Verify via `talosctl` and the API, not by assuming the node came back.

## Never without explicit instruction
`talosctl reset`, `etcd remove-member`, etcd snapshot restore, `etcd alarm disarm`.
