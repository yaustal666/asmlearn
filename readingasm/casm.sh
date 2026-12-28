#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: casm <path/to/file.c> [extra gcc flags...]" >&2
  exit 1
fi

src="$1"
shift

dir="$(dirname "$src")"
base="$(basename "$src" .c)"
out="$dir/$base"

clean_flags=(
  -fcf-protection=none
  -fno-ident
  -finhibit-size-directive
)

strip_filter='^\s*\.(file|intel_syntax|type|p2align|align|section\s+\.note|cfi_)'

# 2. Clean output (unoptimized, directives stripped)
gcc -S -masm=intel -O0 "${clean_flags[@]}" "$@" "$src" -o - \
  | grep -vE "$strip_filter" > "${out}.clean.s"

# 3. Clean optimized output (-O2, directives stripped)
gcc -S -masm=intel -O1 "${clean_flags[@]}" "$@" "$src" -o - \
  | grep -vE "$strip_filter" > "${out}.O1.clean.s"

# 3. Clean optimized output (-O2, directives stripped)
gcc -S -masm=intel -O2 "${clean_flags[@]}" "$@" "$src" -o - \
  | grep -vE "$strip_filter" > "${out}.O2.clean.s"

# 4. Clean aggressively optimized output (-O3, directives stripped)
gcc -S -masm=intel -O3 "${clean_flags[@]}" "$@" "$src" -o - \
  | grep -vE "$strip_filter" > "${out}.O3.clean.s"
