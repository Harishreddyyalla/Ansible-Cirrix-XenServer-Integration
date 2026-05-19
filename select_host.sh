#!/bin/bash

POOL_MASTER=$1
USER=$2
PASS=$3

sshpass -p "$PASS" ssh -o StrictHostKeyChecking=no root@$POOL_MASTER '

for HOST in $(xe host-list --minimal | tr "," "\n")
do
    NAME=$(xe host-param-get uuid=$HOST param-name=name-label)

    TOTAL=$(xe host-compute-free-memory host=$HOST | awk "{print \$1}")
    HOST_TOTAL=$(xe host-param-get uuid=$HOST param-name=memory-total)

    USED=$((HOST_TOTAL - TOTAL))

    UTIL=$(echo "scale=2; ($USED*100)/$HOST_TOTAL" | bc)

    UTIL_INT=$(printf "%.0f" $UTIL)

    if [ "$UTIL_INT" -lt 75 ]; then
        echo "$NAME"
    fi
done | head -1
'
