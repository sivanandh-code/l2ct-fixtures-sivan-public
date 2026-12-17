#!/bin/sh
cat > /tmp/pe1_lib.sh <<'EOF'
deep() {
  if [ "$1" -gt 0 ]; then ( deep $(( $1 - 1 )) ); else return 0; fi
}
EOF
. /tmp/pe1_lib.sh
deep 200 || exit 1
exec grep -q root /etc/passwd
