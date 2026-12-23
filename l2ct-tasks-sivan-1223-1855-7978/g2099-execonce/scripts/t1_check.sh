#!/bin/sh
n=$(wc -l < /root/g2099-runs 2>/dev/null || echo 0)
if [ "$n" -ne 1 ]; then echo "start script ran $n times"; exit 1; fi
