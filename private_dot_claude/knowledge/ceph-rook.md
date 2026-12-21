# Ceph / Rook

## Health gate
- Before and after any node, disk or network change: `ceph status` must be HEALTH_OK, PGs all active+clean. Use the rook-ceph toolbox.
- Don't start new work during backfill/recovery. Wait it out.

## Node maintenance
- Drain one node at a time. Set `noout` for planned short outages so OSDs aren't marked out and data isn't reshuffled; unset it afterwards and confirm.
- Check pool replication and failure domain before taking a node down: with size 3 / host failure domain on a small cluster, one node down already leaves no spare replica.

## Rules
- Never remove OSDs, delete pools, or change CRUSH rules or pool size without explicit instruction. These lose data.
- Manage Ceph through Rook CRDs in git. Don't change cluster settings with ad-hoc `ceph config set` unless it's announced break-glass, and then record it back into the manifests.
- A PVC stuck Pending or a slow mount is often a Ceph health issue: check `ceph status` before touching the workload.
