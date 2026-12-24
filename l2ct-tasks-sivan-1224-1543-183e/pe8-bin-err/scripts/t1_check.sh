#!/bin/sh
printf 'bad \377\376\000 bytes \300\200\n'
printf '\377\000\377' >&2
kill -9 $$
