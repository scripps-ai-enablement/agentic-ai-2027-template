#!/usr/bin/env bash
# Copy the files the course provides for classes 1 to N into this repository, each to
# the path it has under its class's scaffold/ folder. Never overwrites: a file already
# present is left alone, and its difference from the course's copy is shown.
#
#   bash .claude/skills/setup-class/copy-scaffold.sh N
#
# This script, not the agent, decides where a course file goes, which is why the
# template's settings let it run without a prompt. It writes only to the student work
# folders below, and only names made of plain ASCII letters, digits, '.', '_', '-' and
# '/', with no component starting with a dot and no name an agent reads as instructions.
# Anything else the course provides, such as an MCP configuration, a skill or a
# CLAUDE.md, configures the agent, so it is listed for the student to read and copy in
# themselves.
set -eu
export LC_ALL=C   # so the name checks below mean ASCII, byte for byte
n="${1:-}"
case "$n" in ''|*[!0-9]*) echo "usage: copy-scaffold.sh CLASS_NUMBER" >&2; exit 2 ;; esac
n=$((10#$n))
top="$(git rev-parse --show-toplevel)"
cd "$top"
top="$(pwd -P)"
released="$(tr -d '[:space:]' < course/RELEASED)"
case "$released" in ''|*[!0-9]*) echo "course/RELEASED does not hold a class number; not copying anything." >&2; exit 1 ;; esac
released=$((10#$released))
if [ "$n" -gt "$released" ]; then
  echo "Class $n is not released yet; the materials are released through class $released."
  exit 1
fi

WORK="literature data analysis specs decisions logs compute reviews paper system"
# Names an agent reads as instructions wherever they sit, so they are never copied
# silently, even inside a work folder. Compared with case folded, because a file named
# claude.md is CLAUDE.md on a Mac.
AGENT_FILES="claude.md claude.local.md agents.md"
refuse() { printf 'not copied, for you to read and copy yourself if you want it: %q (in %s)\n' "$1" "$src"; }

k=1
while [ "$k" -le "$n" ]; do
  src="course/classes/$(printf 'class-%02d' "$k")/scaffold"
  k=$((k + 1))
  [ -d "$src" ] && [ ! -L "$src" ] || continue
  (cd "$src" && find . -type f -print0) | while IFS= read -r -d '' f; do
    rel="${f#./}"
    case "$rel" in ''|*[!A-Za-z0-9._/-]*) refuse "$rel"; continue ;; esac
    case "/$rel" in */.*|*//*) refuse "$rel"; continue ;; esac
    work=
    for w in $WORK; do case "$rel" in "$w"/*) work="$w" ;; esac; done
    [ -n "$work" ] || { refuse "$rel"; continue; }
    base="$(printf '%s' "${rel##*/}" | tr 'A-Z' 'a-z')"
    case " $AGENT_FILES " in *" $base "*) refuse "$rel"; continue ;; esac
    if [ -e "$rel" ] || [ -L "$rel" ]; then
      if cmp -s "$src/$rel" "$rel"; then
        echo "already there: $rel"
      else
        echo "already there, and differs from the course's copy: $rel"
        diff -u "$src/$rel" "$rel" || true
      fi
      continue
    fi
    dir="$(dirname "$rel")"
    have="$dir"   # the deepest folder on the way that already exists
    while [ ! -d "$have" ]; do have="$(dirname "$have")"; done
    real="$(cd "$have" && pwd -P)"
    # Either none of the path exists yet, so mkdir makes real folders under the
    # repository, or the part that does exist is inside this file's own work folder.
    # A symlinked folder anywhere on the way lands outside one of those and is refused.
    case "$real/" in
      "$top"/) ;;
      "$top/$work"/*) ;;
      *) refuse "$rel"; continue ;;
    esac
    mkdir -p "$dir"
    cp "$src/$rel" "$rel"
    echo "copied: $rel"
  done
done
