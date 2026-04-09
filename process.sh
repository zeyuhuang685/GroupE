#!/bin/bash

set -e

inputpath=$1
filename=$(basename "$inputpath")

export LC_ALL=C

cat "$filename" \
    | tr '[:upper:]' '[:lower:]' \
    | sed 's/[[:punct:]]/ /g' \
    | sed 's/[[:space:]]/\n/g' \
    | grep -v '^[[:space:]]*$' \
    | sort > "${filename}.sorted"
