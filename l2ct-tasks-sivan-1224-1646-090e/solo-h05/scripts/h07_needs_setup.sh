#!/bin/sh
if [ -f /tmp/l2ct_h07_setup ]; then echo 'h07 setup ran'; exit 0; fi
echo 'h07 setup missing'
exit 1
