#!/usr/bin/env bash
# Create a new draft post and open it in $EDITOR.
# Usage: ./new-post.sh "Post title" [tag1 tag2 ...]
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "usage: $0 \"Post title\" [tag ...]" >&2
  exit 1
fi

title="$1"; shift
slug=$(printf '%s' "$title" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')
file="content/blog/${slug}.md"

if [[ -e "$file" ]]; then
  echo "already exists: $file" >&2
  exit 1
fi

tags=""
for t in "$@"; do tags+="\"$t\", "; done
tags="${tags%, }"

cat > "$file" <<EOF
+++
title = "${title//\"/\\\"}"
date = $(date +%F)
description = ""
draft = true

[taxonomies]
tags = [${tags}]
+++

EOF

echo "created $file"
"${EDITOR:-nvim}" "$file"
