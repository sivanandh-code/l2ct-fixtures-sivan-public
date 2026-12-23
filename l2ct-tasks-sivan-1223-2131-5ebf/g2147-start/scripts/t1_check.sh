#!/bin/sh
test -f /tmp/g2147-started || { echo 'marker from the start script is missing'; exit 1; }
exit 0
