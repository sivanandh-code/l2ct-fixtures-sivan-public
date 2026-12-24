#!/bin/bash
words=(a b c)
[[ ${#words[@]} -eq 3 ]] || exit 1
[[ "$BASH_VERSION" != "" ]] || exit 1
exit 0
