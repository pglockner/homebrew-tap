#!/usr/bin/env bash
# Point Formula/plim.rb at a plim release: URLs (which carry the version) and checksums.
# Usage: scripts/update-plim.sh 0.5.0
set -euo pipefail

version="${1:?usage: update-plim.sh VERSION}"
version="${version#v}"
if [[ ! "${version}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
then
  echo "not a version: ${version}" >&2
  exit 1
fi

formula="$(cd "$(dirname "$0")/.." && pwd)/Formula/plim.rb"
base="https://github.com/pglockner/plim/releases/download/v${version}"

tmp="$(mktemp -d)"
trap 'rm -rf "${tmp:?}"' EXIT
curl -fsSL --retry 3 -o "${tmp}/sums" "${base}/SHA256SUMS.txt"

# Reads the checksums, then the formula. Each url line names its target, and
# the sha256 line after it gets that file's checksum.
awk -v version="${version}" -v base="${base}" '
  NR == FNR { sha[$2] = $1; next }
  /^ *url "https:.*\.tar\.gz"/ {
    target = $0
    sub(/.*\/plim-v[0-9.]+-/, "", target)
    sub(/\.tar\.gz".*/, "", target)
    file = "plim-v" version "-" target ".tar.gz"
    if (length(sha[file]) != 64) { print "no checksum for " file > "/dev/stderr"; exit 1 }
    sub(/"[^"]*"/, "\"" base "/" file "\"")
  }
  /^ *sha256 "/ { sub(/"[^"]*"/, "\"" sha[file] "\"") }
  { print }
' "${tmp}/sums" "${formula}" >"${tmp}/plim.rb"

cat "${tmp}/plim.rb" >"${formula}"
echo "Formula/plim.rb is at ${version}"
