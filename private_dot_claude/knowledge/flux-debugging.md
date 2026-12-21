# Flux debugging

Order of inspection for a stuck or failing resource:
1. `flux get ks -A` / `flux get hr -A`: find the first failing object, not the loudest.
2. `flux describe` / the resource's status conditions and events for the actual error.
3. Check `dependsOn` chains: a failing dependency makes dependents report "dependency not ready".
4. Source side: `flux get sources -A` (GitRepository, HelmRepository, OCI). Stale or failing sources explain many failures.
5. Controller logs only after the above.

## Rules
- Fix in git, then reconcile (`flux reconcile ... --with-source`). Don't patch live objects.
- `flux suspend` is allowed for debugging but always `resume` afterwards and confirm Ready; say when you suspend something.
- Failed Helm upgrades: read the HelmRelease status and Helm history before retrying or deleting the release. Deleting a release can delete its PVCs' consumers' data paths; ask first.
- Before merging a change: `flate` build and `flux diff` clean.
