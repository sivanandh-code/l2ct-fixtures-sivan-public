#!/bin/sh
cat > /tmp/pe15ok.sh <<'EOF'
n=$1
if [ "$n" -le 0 ]; then exit 0; fi
sh /tmp/pe15ok.sh $((n-1))
exit $?
EOF
sh /tmp/pe15ok.sh 300
exit $?
