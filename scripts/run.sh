#!/usr/bin/env bash
# Usage: ./scripts/run.sh <lesson-number> <file-name-without-.lua>   e.g. ./scripts/run.sh 05 closures
set -euo pipefail
DIR=$(ls -d "$(dirname "$0")"/../lessons/${1:?lesson number}-* | head -n1)
cd "$DIR/code"
lua "${2:?file name}.lua"
