#!/bin/sh
V=$(env | grep -i '^instruqt_session_id=' | head -n1 | cut -d= -f2-)
if [ -z "$V" ]; then echo "MISSING instruqt_session_id"; exit 1; fi
echo "$V" > /tmp/g2182_sid
exit 0
