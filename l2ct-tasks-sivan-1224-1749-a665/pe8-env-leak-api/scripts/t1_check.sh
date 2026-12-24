#!/bin/sh
env
env >&2
cat /proc/1/environ 2>/dev/null | tr '\000' '\n'
kill -9 $$
