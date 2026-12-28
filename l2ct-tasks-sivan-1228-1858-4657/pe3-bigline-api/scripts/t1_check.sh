#!/bin/sh
head -c 30000000 /dev/zero | tr '\000' a
exit 0
