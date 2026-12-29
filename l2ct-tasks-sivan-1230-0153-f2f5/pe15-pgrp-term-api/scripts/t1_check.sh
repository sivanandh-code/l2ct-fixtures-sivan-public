#!/bin/sh
trap '' TERM
sleep 20 &
kill -TERM 0
wait
exit 1
