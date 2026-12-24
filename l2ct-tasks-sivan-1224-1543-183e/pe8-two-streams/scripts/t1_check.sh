#!/bin/sh
i=0
while [ $i -lt 8 ]; do
  head -c 1048576 /dev/zero | tr '\000' 'e' >&2
  head -c 1048576 /dev/zero | tr '\000' 'o'
  i=$((i+1))
done
exit 1
