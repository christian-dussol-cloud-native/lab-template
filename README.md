# Lab template

Template for the hands-on repositories of the organization: labs (including CNCF Project Focus and AAIF Project Focus episodes), policy sets and studies. Click **Use this template**, then follow the checklist below.

## After creating a repo from this template

1. Replace this README with the repo README (see the structure below).
2. Rename `labs/01-example/` and fix its header. Delete the example manifests. A repo that is not a lab (a policy set, a study) can replace `labs/` with its own layout and set the `manifests` input of the CI.
3. If the repo accompanies a published piece, put the PDF in `carousel/`, named in kebab-case. Otherwise delete `carousel/`.
4. Protect `main` with a ruleset: pull request required, no force push, no deletion.
5. Open a first pull request: CI runs the shared checks.

## README structure

```markdown
# <Project or topic>

> <One line: what this repo shows>

<Context, for example: Part of **CNCF Project Focus** series, Episode #NN: <Project>.>

## Labs

- [01-<name>](./labs/01-<name>): <what it shows>

## Licenses

Code under Apache-2.0, content under CC BY-SA 4.0.
```

## What CI checks

The shared workflow in `christian-dussol-cloud-native/.github`: file names, em dashes, YAML, shell scripts, Markdown and Kubernetes manifests (`labs/*/manifests/` by default, configurable with the `manifests` input). Run the same checks locally with `make lint`.
