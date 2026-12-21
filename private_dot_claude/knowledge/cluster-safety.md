# Cluster safety

## Needs my explicit go-ahead in this conversation, naming the node
- `talosctl reset|reboot|shutdown|upgrade|apply-config`
- etcd member removal, snapshot restore, alarm disarm
- Ceph OSD removal, pool deletion, CRUSH rule or pool size changes

Read-only commands (`talosctl health`, `ceph status`, `etcdctl endpoint health`, `kubectl get`) are always fine.

## Flux owns the cluster
- Fix in git, then reconcile. A manual `kubectl` edit on a Flux-managed resource gets reverted and hides the real fix. Fine for read-only inspection and for deliberate, announced break-glass work.
- Before applying: build and diff (`flate` / `kustomize build`, `flux diff`). After: confirm the reconcile is Ready. "Applied" is not "working".

Node-level procedures: `talos-ops.md`, `ceph-rook.md`. Debugging order: `flux-debugging.md`.
