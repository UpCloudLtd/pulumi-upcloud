#!/usr/bin/env bash

set -euo pipefail

# Pulumi CLI v3.269.0 and later do not bundle the Java language plugin. Older CLIs bundle it and reject installing it.
version=$(pulumi version)
if printf '%s\n' "$version" | awk -F '[.-]' '{ sub(/^v/, "", $1); exit !($1 > 3 || ($1 == 3 && ($2 > 269 || ($2 == 269 && $3 >= 0)))) }'; then
  pulumi plugin install language java
fi
