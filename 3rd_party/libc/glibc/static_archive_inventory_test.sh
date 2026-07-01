#!/usr/bin/env bash
set -euo pipefail

build_file="${1:?usage: static_archive_inventory_test.sh <glibc.BUILD.bazel>}"

required_patterns=(
  "Generated artifact inventory for the first static glibc tuple"
  "C-translit.h: generated from locale/C-translit.h.in"
  "trusted-dirs.h: normally generated from configured trusted system library"
  "tlsdesc.h: empty x86_64 placeholder"
  "cpu-features-offsets.h: generated x86 CPU feature offsets"
  "link-defines.h: generated x86_64 link-map register/vector offsets"
  "tcb-offsets.h: generated x86_64 NPTL TCB offsets"
  "plural-parser-stub.c: checkpoint replacement"
  "rtld-sizes.h: generated rtld structure sizes"
  "dl-mcount-stub.c: checkpoint replacement"
  "Initial libc.a checkpoint for GNU/Linux x86_64 glibc 2.36"
  "From csu/Makefile routines and aux."
  "From nptl/Makefile routines needed by merged-pthread libc."
  "From elf/Makefile static secure-mode/startup state."
  "The static archive deliberately preserves"
)

for pattern in "${required_patterns[@]}"; do
  if ! grep -Fq "${pattern}" "${build_file}"; then
    echo "missing static glibc inventory marker: ${pattern}" >&2
    exit 1
  fi
done
