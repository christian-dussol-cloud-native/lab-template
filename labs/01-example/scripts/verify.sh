#!/usr/bin/env bash
# Checks that the example namespace exists.
set -euo pipefail

kubectl get namespace lab-example -o jsonpath='{.metadata.name}{"\n"}'
