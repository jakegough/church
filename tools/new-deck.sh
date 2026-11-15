#!/usr/bin/env bash
# Scaffold a new deck from templates/<engine>/ into <YYYY>/<NAME>/.
# Usage (from repo root): make new ENGINE=slidev NAME=2026-12-06-sacrament-talk
set -euo pipefail

engine="${1:-}"
name="${2:-}"
root="$(cd "$(dirname "$0")/.." && pwd)"

engines="$(cd "$root/templates" && ls -d */ | tr -d /)"
if [[ -z "$engine" || -z "$name" ]]; then
  echo "usage: make new ENGINE=<$(echo $engines | tr ' ' '|')> NAME=YYYY-MM-DD-slug" >&2
  exit 2
fi
if [[ ! -d "$root/templates/$engine" ]]; then
  echo "unknown ENGINE '$engine' (have: $(echo $engines))" >&2
  exit 2
fi
if [[ ! "$name" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}-[a-z0-9][a-z0-9-]*$ ]]; then
  echo "NAME must look like YYYY-MM-DD-lowercase-slug (got '$name')" >&2
  exit 2
fi

dest="$root/${name:0:4}/$name"
if [[ -e "$dest" ]]; then
  echo "$dest already exists" >&2
  exit 1
fi

# Title: slug words after the date, capitalised. Edit afterwards.
title="$(echo "${name:11}" | tr - ' ' | sed -E 's/(^| )([a-z])/\1\u\2/g')"

mkdir -p "$dest"
cp -R "$root/templates/$engine/." "$dest/"
find "$dest" -type f \( -name '*.md' -o -name '*.qmd' -o -name Makefile \) -print0 |
  xargs -0 sed -i -e "s/__NAME__/$name/g" -e "s/__TITLE__/$title/g" -e "s/__DATE__/${name:0:10}/g"

echo "Created ${name:0:4}/$name ($engine)"
echo "  cd ${name:0:4}/$name && make serve"
