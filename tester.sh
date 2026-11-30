#!/usr/bin/env bash
# Runs every .cor file of the current directory against every level binary.
# Usage: ./tester.sh [corewar-<method>-N]

set -euo pipefail

if [ $# -ge 1 ]; then
	BINARIES=("$1")
else
	mapfile -t BINARIES < <(find . -maxdepth 1 -type f -name 'corewar-*' -printf '%f\n' | sort -V)
fi

if [ ${#BINARIES[@]} -eq 0 ]; then
	echo "No corewar-* binary found in the current directory." >&2
	exit 1
fi

COR_FILES=()
for f in *.cor; do
	[ -f "$f" ] && COR_FILES+=("$f")
done

if [ ${#COR_FILES[@]} -eq 0 ]; then
	echo "No .cor file found in the current directory (build one with ./asm <champion>.s)." >&2
	exit 1
fi

for bin in "${BINARIES[@]}"; do
	if [ ! -f "./$bin" ]; then
		echo "Binary './$bin' not found, skipped." >&2
		continue
	fi
	if [ ! -x "./$bin" ] && ! chmod +x "./$bin" 2>/dev/null; then
		echo "Cannot make './$bin' executable, skipped." >&2
		continue
	fi

	printf '== %s ==\n' "$bin"
	for cor in "${COR_FILES[@]}"; do
		printf '%s ==> ' "$cor"
		./"$bin" "$cor" 2>&1 | tail -n 2 || true
	done
	echo
done
