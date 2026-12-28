#!/usr/bin/env bash
set -e

if [[ -z "$1" ]]; then
    echo "Usage: %0 <name>"
    exit 1
fi

as "$1/$1.s" -o "$1/$1.o"
ld "$1/$1.o" -o "$1/$1.x"

set +e

./"$1/$1.x"
echo $?
rm "$1/$1.o"
rm "$1/$1.x"