#!/usr/bin/env elvish

use os
use path
use str

var src-dir = src
var dist-dir = dist

if (not (os:exists $src-dir)) {
  echo 'Error: src/ directory not found. Run this script from the repository root.' >&2
  exit 1
}

if (os:exists $dist-dir) {
  os:remove-all $dist-dir
}
os:mkdir-all $dist-dir

for file [$src-dir'/'**.ls] {
  var rel = (str:trim-prefix $file $src-dir'/')
  var out-dir = (path:dir (path:join $dist-dir $rel))
  os:mkdir-all $out-dir
  lsc -c -o $out-dir $file
}

if (os:exists index.ls) {
  lsc -c -o . index.ls
}

echo 'Build complete: '$src-dir' -> '$dist-dir
