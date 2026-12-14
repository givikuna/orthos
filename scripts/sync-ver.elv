#!/usr/bin/env elvish

use os

var pkg-file = package.json
var version-file = .version

if (not (os:exists $pkg-file)) {
  echo 'Error: '$pkg-file' not found. Run this script from the repository root.' >&2
  exit 1
}

var pkg = (from-json < $pkg-file)

if (not (has-key $pkg version)) {
  echo 'Error: no "version" field found in '$pkg-file >&2
  exit 1
}

var version = $pkg[version]
echo $version > $version-file
echo 'Updated '$version-file' to '$version
