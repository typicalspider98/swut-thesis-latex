#!/bin/sh
# Some macOS releases reject the lipo arguments used by universal Biber.
# Prefer the installed tool. Only extract a temporary native copy on that error.
set -eu
tool=$(command -v biber) || { echo 'Biber not found in PATH' >&2; exit 127; }
if result=$("$tool" --version 2>&1); then
    exec "$tool" "$@"
fi
case "$result" in
    *'with lipo failed'*) ;;
    *) printf '%s\n' "$result" >&2; exit 1 ;;
esac
work=$(mktemp -d "${TMPDIR:-/tmp}/swut-biber.XXXXXXXX")
trap 'rm -f "$work/biber"; rmdir "$work"' EXIT
/usr/bin/lipo "$tool" -thin "$(uname -m)" -o "$work/biber"
chmod 700 "$work/biber"
"$work/biber" "$@"
