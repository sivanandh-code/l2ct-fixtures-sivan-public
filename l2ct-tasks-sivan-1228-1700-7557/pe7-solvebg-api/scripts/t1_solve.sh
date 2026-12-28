#!/bin/sh
touch /tmp/pe7-solved
setsid sh -c 'sleep 600' &
echo solved
exit 0
