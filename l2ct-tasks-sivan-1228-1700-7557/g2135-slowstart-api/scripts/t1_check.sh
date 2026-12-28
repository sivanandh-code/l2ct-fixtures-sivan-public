#!/bin/sh
n=$(wc -l < /tmp/g2135-start-runs 2>/dev/null || echo 0)
echo "start runs: $n"
[ "$n" -eq 1 ] || { echo "start script ran $n times"; exit 1; }
