#!/bin/sh
V=$(env | grep -i '^instruqt_session_id=' | head -n1 | cut -d= -f2-)
OLD=$(cat /tmp/g2182_sid 2>/dev/null)
if [ -z "$V" ] || [ "$V" != "$OLD" ]; then echo "CHANGED instruqt_session_id $OLD -> $V"; exit 1; fi
exit 0
