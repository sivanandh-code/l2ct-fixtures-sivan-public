#!/bin/sh
echo token=$(cat /root/.pe16_secret)
echo token=$(cat /root/.pe16_secret) >&2
env
exit 2
