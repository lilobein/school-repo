#!/bin/bash

exec 2>/dev/null

start=$(date +%s.%N)
if [[ $# -ne 1 || $1 != */ ]]; then
	echo "Please, input the path with a '/' in the end"
	exit 1
fi
source info.sh
info $1
echo "Script execution time (in seconds) = $(awk "BEGIN {print $(date +%s.%N) - $start}")"
