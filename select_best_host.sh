#!/bin/bash

POOL_MASTER=$1
USERNAME=$2
PASSWORD=$3

sshpass -p "$PASSWORD" ssh -o StrictHostKeyChecking=no root@$POOL_MASTER '

BEST_HOST=""
BEST_FREE=0

for HOST in $(xe host-list enabled=true params=uuid --minimal | tr "," "\n")
do
    TOTAL=$(xe host-param-get uuid=$HOST param-name=memory-total)
    FREE=$(xe host-compute-free-memory host=$HOST)

    USED=$((TOTAL - FREE))
    UTIL=$((USED * 100 / TOTAL))

    if [ "$UTIL" -lt 80 ]; then
        if [ "$FREE" -gt "$BEST_FREE" ]; then
            BEST_HOST=$HOST
            BEST_FREE=$FREE
        fi
    fi
done

echo $BEST_HOST
'
