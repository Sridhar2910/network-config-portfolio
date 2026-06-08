#!/usr/bin/env bash

set -euo pipefail

if [ "$#" -lt 1 ]; then
  printf 'Usage: %s <config-file>\n' "$0"
  exit 1
fi

input_file="$1"

if [ ! -f "$input_file" ]; then
  printf 'File not found: %s\n' "$input_file"
  exit 1
fi

# Minimal example sanitizer. Review every result manually before publishing.
perl -pe 's/(secret\s+)\S+/${1}<redacted>/gi; s/(community\s+)\S+/${1}<redacted>/gi; s/(encrypted-password\s+")([^"]+)(")/${1}<redacted>${3}/gi' "$input_file"
