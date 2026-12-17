#!/bin/sh
test -f /tmp/pe1_solve_runs || exit 1
test "$(wc -l < /tmp/pe1_solve_runs)" -eq 1 || exit 1
exit 0
