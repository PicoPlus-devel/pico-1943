#!/usr/bin/env bash
# Makes carousel_art.c and carousel_art.h, the pictures of the set menu (the
# game carousel), from your own ROM sets (the sets are not part of this
# project, so neither are pictures of the games):
#
#   tools/carousel_frames.sh <romroot> <outdir>
#
# <romroot> holds the folders 1943 and 1943KAI as on the SD card. The host
# harness runs each game to its title screen, the frame tools/carousel.txt
# names, into <outdir>/<game>/; then pico_shared/tools/mkcarousel.py scales
# them to the carousel's pictures.
set -euo pipefail
cd "$(dirname "$0")/.."

[ $# -eq 2 ] || { sed -n 2,11p "$0"; exit 1; }
roms=$1
out=$2

[ -x hosttest/c1943_host ] || hosttest/build.sh

# shot <set> <frame>: that frame into $out/<set>
shot() {
    mkdir -p "$out/$1"
    ./hosttest/c1943_host "$roms" "$1" "$(($2 + 1))" "$2" "$out/$1" > /dev/null 2>&1
    echo "$1 frame $2"
}
shot 1943 300 # the 1943 logo
shot 1943kai 300 # the 1943 Kai logo

python3 pico_shared/tools/mkcarousel.py tools/carousel.txt "$out" .
