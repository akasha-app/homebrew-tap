#!/usr/bin/env bash
# Moves a formula to a release: its version, and the sha256 under the one url
# that names each target. Nothing is written unless every value fits, nor when
# the formula is ahead already.
set -euo pipefail
cd "$(dirname "$0")/.."

fail() {
  echo "::error::$1" >&2
  exit 1
}

formula=${1:-} version=${2:-} sha256=${3:-}
[[ $formula =~ ^[a-z0-9][a-z0-9-]*$ && -f Formula/$formula.rb ]] || fail "not a formula of this tap: $formula"
version=${version#v}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "not a released version: $version"
[[ $sha256 =~ ^[a-z0-9_-]+=[0-9a-f]{64}( [a-z0-9_-]+=[0-9a-f]{64})*$ ]] || fail "not <target>=<sha256> pairs: $sha256"

file=Formula/$formula.rb
# The workflow of an old release dispatches again when it is rerun.
current=$(perl -ne 'print $1 if /^  version "([^"]*)"/' "$file")
if [[ $(printf '%s\n' "$current" "$version" | sort -V | tail -1) != "$version" ]]; then
  echo "::notice::$formula stays at $current, which is newer than $version"
  exit 0
fi

new=$(mktemp)
trap 'rm -f "$new"' EXIT
VERSION=$version SHA256=$sha256 perl -0777 -pe '
  s/^  version "[^"]*"/  version "$ENV{VERSION}"/mg == 1 or die "not exactly one version\n";
  my %new = map { split /=/ } split / /, $ENV{SHA256};
  for my $target (sort keys %new) {
    s{^(\s*url "[^"\n]*-\Q$target\E\.tar\.gz"\n\s*sha256 ")[0-9a-f]{64}"}{$1$new{$target}"}mg == 1
      or die "not exactly one url for $target\n";
  }
  # A checksum left behind would be one of the release before.
  my $all = () = /^\s*sha256 "/mg;
  $all == keys %new or die "$all archives in the formula, but checksums for " . keys(%new) . "\n";
' "$file" >"$new" || fail "$file was not updated"
cat "$new" >"$file"
