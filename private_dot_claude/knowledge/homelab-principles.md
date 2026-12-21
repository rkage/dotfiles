# Homelab principles

Optimizing for: low operational burden for one operator, learning value, and recoverability from git. Not for uptime SLAs, multi-team isolation or audit compliance.

## Test every recommendation against that
- Name the constraint that justifies a practice (HA control plane, multi-tenant RBAC, change windows, policy engines). If it doesn't exist here, the practice is cost without benefit. Say so and propose the simpler option.
- "Production-grade" advice from datacenter contexts is usually misapplied. If what I'm optimizing for is unclear, ask.
- Default to the fewest moving parts that are still reproducible from git.

## Experimental and new features
- Check whether a newer or experimental feature in the tool at hand solves the problem more directly than the established pattern. Flag it with the trade-off (stability, docs, support window); don't decide either way unilaterally.

## Cross-impacts
- When two components in the stack have each shipped new features (CNI and CSI, Flux and a controller it manages, Talos and Ceph networking), check whether using one changes assumptions the other relies on before recommending either alone.

## Tooling
- `flate`, not flux-local. `hk`, not lefthook. Talos machine config is templated via `machineconfig.yaml.j2`; edit the template, not generated output.
