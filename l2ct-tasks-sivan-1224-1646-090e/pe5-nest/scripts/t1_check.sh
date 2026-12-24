#!/bin/sh
cat > /tmp/pe5r.sh <<'EOF'
n=$1
if [ "$n" -le 0 ]; then echo bottom; exit 1; fi
sh /tmp/pe5r.sh $((n-1))
exit $?
EOF
sh /tmp/pe5r.sh 150
