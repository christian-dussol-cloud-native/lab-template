# AGENTS.md

Instructions for coding agents, and for humans, working in this repository.

## What this repository is

An educational, hands-on repository: a lab (for example a CNCF Project Focus or AAIF Project Focus episode), a policy set or a study. Labs run on a local kind cluster unless a lab header says otherwise.

## Layout

- `labs/NN-<name>/`: one folder per lab, with `README.md` (header, then steps), `manifests/` and `scripts/`.
- `cluster/kind-config.yaml`: the local cluster.
- `carousel/` (only when the repo accompanies a published piece): the PDF, named in kebab-case, for example `cncf-project-focus-07-hami.pdf`.
- `VERIFIED.md`: one line per verified run.

## Commands

```bash
make help                   # list targets
make cluster-up             # create the kind cluster
make lab LAB=01-example     # apply the manifests of a lab
make verify LAB=01-example  # run the lab's verify script
make lint                   # same checks as CI
make clean                  # delete the cluster
```

## Rules

- Names (namespaces, services, apps) match the published piece when there is one. Never rename them after publication: posts, articles and the site link to them.
- Every output shown in a README comes from a real run. Never invent, shorten or "clean up" an output.
- After a successful run, add a line to `VERIFIED.md` (date, versions, environment) and update the lab header.
- Pin versions: images, charts and tools, in the lab header and in the manifests.
- File names: lowercase kebab-case, no spaces, no `#`.
- Documentation in English. No em dashes.
- Every change goes through a pull request; `main` is protected.
- Before restructuring a published repo, tag the current state (for example `published-ep07`).

## Licenses

Code: Apache-2.0 (`LICENSE`). Content: CC BY-SA 4.0 (`LICENSE-content`).
