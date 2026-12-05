# Lab template

Template for CNCF Project Focus lab repositories. Click **Use this template** to start a new episode lab, then follow the checklist below.

## After creating a repo from this template

1. Replace this README with the episode README (see the structure below).
2. Rename `labs/01-example/` and fix its header. Delete the example manifests.
3. Put the carousel PDF in `carousel/`, named `cncf-project-focus-NN-<project>.pdf`.
4. Protect `main` with a ruleset: pull request required, no force push, no deletion.
5. Open a first pull request: CI runs the shared checks.

## Episode README structure

```markdown
# <Project> Learning Resources

> <One line: what the project does>

Part of **CNCF Project Focus** series, Episode #NN: <Project>.

## Labs

- [01-<name>](./labs/01-<name>): <what it shows>

## Carousel

[CNCF Project Focus #NN: <Project>](./carousel/cncf-project-focus-NN-<project>.pdf)

## Licenses

Code under Apache-2.0, content under CC BY-SA 4.0.
```

## What CI checks

The shared workflow in `christian-dussol-cloud-native/.github`: file names, em dashes, YAML, shell scripts, Markdown and Kubernetes manifests. Run the same checks locally with `make lint`.
