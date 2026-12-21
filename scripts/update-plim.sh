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
# curl can exit 0 after a failed download when it retries.
if [[ ! -s "${tmp}/sums" ]]
then
  echo "no checksum file for ${version}" >&2
  exit 1
fi

# Reads the checksums (one "hash file" per line, each file once), then the
# formula. Each url line names its target, and the next sha256 line gets that
# file's checksum. Exactly 4 of each must be rewritten.
LC_ALL=C awk -v version="${version}" -v base="${base}" '
  NR == FNR {
    if (NF != 2 || $2 in sha) { print "bad checksum file, line " FNR > "/dev/stderr"; failed = 1; exit 1 }
    sha[$2] = $1; next
  }
  /^ *url "https:.*\.tar\.gz"/ {
    target = $0
    sub(/.*\/plim-v[0-9.]+-/, "", target)
    sub(/\.tar\.gz".*/, "", target)
    file = "plim-v" version "-" target ".tar.gz"
    if (length(sha[file]) != 64 || sha[file] ~ /[^0-9a-f]/) {
      print "no valid checksum for " file > "/dev/stderr"; failed = 1; exit 1
    }
    urls += sub(/"[^"]*"/, "\"" base "/" file "\"")
  }
  /^ *sha256 "/ && file != "" { shas += sub(/"[^"]*"/, "\"" sha[file] "\""); file = "" }
  { print }
  END {
    if (!failed && (urls != 4 || shas != 4)) {
      print "rewrote " (urls + 0) " url and " (shas + 0) " sha256 lines, not 4 and 4" > "/dev/stderr"; exit 1
    }
  }
' "${tmp}/sums" "${formula}" >"${tmp}/plim.rb"

cat "${tmp}/plim.rb" >"${formula}"
echo "Formula/plim.rb is at ${version}"
