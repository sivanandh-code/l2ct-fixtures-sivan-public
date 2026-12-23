#!/bin/sh
[ -f /tmp/pe7-ready ] || { echo 'setup ran before the start script finished'; exit 1; }
exit 0
