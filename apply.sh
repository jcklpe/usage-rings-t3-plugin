#!/usr/bin/env bash
set -euo pipefail

plugin_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source_dir="${1:?Usage: bash apply.sh /path/to/t3-source}"

for patch in "$plugin_dir"/patches/*.patch; do
  if ! git -C "$source_dir" apply --whitespace=nowarn "$patch"; then
    printf 'Usage rings patch failed: %s\n' "$(basename "$patch")" >&2
    exit 1
  fi
done
