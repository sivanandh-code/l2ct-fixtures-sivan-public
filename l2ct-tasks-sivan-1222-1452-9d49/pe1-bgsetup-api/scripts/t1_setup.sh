#!/bin/sh
setsid sh -c 'n=0; while [ $n -lt 600 ]; do echo tick $n; n=$((n+1)); sleep 1; done' &
echo ready > /tmp/pe1_bg_ready
exit 0
