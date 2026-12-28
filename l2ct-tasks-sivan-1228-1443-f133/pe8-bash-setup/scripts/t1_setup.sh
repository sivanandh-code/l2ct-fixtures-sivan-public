#!/bin/bash
mapfile -t L < <(printf 'a\nb\n')
[[ ${#L[@]} -eq 2 ]] || exit 1
mkdir -p /tmp/pe8 && touch /tmp/pe8/s2
