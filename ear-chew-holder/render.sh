#!/usr/bin/env nix-shell
#!nix-shell ../shell.nix -i bash
set -euo pipefail
cd "$(dirname "$0")"
xvfb-run -a openscad -q -D 'part="on_ear"' --camera=470,-330,110,85,-15,-70 --projection=p --imgsize=1200,1200 -o on-ear.png ear-chew-holder.scad
xvfb-run -a openscad -q -D 'part="scaled"' --camera=0,0,0,0,0,0,300 --viewall --autocenter --projection=o --imgsize=1000,1200 -o scaled.png ear-chew-holder.scad
