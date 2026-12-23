#!/bin/sh
for i in 1 2 3 4; do echo ". /tmp/pe5s$((i+1)).sh" > /tmp/pe5s$i.sh; done
echo '( ( ( true ) ) )' > /tmp/pe5s5.sh
. /tmp/pe5s1.sh
