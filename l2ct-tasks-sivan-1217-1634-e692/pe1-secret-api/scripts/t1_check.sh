#!/bin/sh
export INSTRUQT_PE1_TOKEN=pe1-secret-7731
set -x
env
echo "token is $INSTRUQT_PE1_TOKEN" >&2
exit 1
