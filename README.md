# container-base
- base container to pin down versions of ever changing upstreams
- every build upgrades the upstream image's packages, then adds git and ca-certificates

## Weekly rebuild
`container_cron.yml` runs Fridays 23:23 UTC. It tags the next patch version of `main` and builds it. Renovate offers it
on Saturday, so merge the `container-ansible` update before that repo rebuilds on Sunday 23:23 UTC, or it stays on last
week's base.

- Merged changes with no tag yet go out with it, as a patch. Tag a minor or major change by hand before Friday.
- It does not rebuild `latest`.
- If a build fails, use "Re-run failed jobs". Re-running all jobs tags another version.
- Renovate can offer a version whose build failed. Merge its update only once this repo's build is green.
