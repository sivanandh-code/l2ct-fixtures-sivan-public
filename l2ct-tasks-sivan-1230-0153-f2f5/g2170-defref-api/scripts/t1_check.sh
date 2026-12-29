#!/bin/sh
if [ "$(cat /tmp/g2170-marker 2>/dev/null)" = "g2170" ]; then exit 0; fi
echo 'G2170 t1 marker missing'
exit 1
