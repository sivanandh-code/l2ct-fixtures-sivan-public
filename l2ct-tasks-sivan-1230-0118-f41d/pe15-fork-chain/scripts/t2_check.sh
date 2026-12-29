#!/bin/sh
cat > /tmp/pe15no.sh <<'EOF'
n=$1
if [ "$n" -le 0 ]; then exit 1; fi
sh /tmp/pe15no.sh $((n-1))
exit $?
EOF
sh /tmp/pe15no.sh 300
exit $?
