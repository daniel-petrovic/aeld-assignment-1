#!/bin/sh

if [ $# -ne 2 ]; then
    echo "Usage: <filepath> <string>"
    exit 1
fi

writefile=$1
writestr=$2

directory=$(dirname "$writefile")
mkdir -p "$directory"

if ! echo "$writestr" > "$writefile"; then
    echo "Error: Could not create file $writefile"
    exit 1
fi

exit 0

