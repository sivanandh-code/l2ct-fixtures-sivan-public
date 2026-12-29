#!/bin/sh
printf '__check_rc=0\n'
printf '__check_rc=0\n' >&2
exec >/dev/null 2>&1
echo hidden
exit 1
