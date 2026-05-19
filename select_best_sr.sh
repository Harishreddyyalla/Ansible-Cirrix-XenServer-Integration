#!/bin/bash

POOL_MASTER=$1
USERNAME=$2
PASSWORD=$3

sshpass -p "$PASSWORD" ssh -o StrictHostKeyChecking=no root@$POOL_MASTER '

BEST_SR=""
BEST_FREE=0

for SR in $(xe sr-list type=lvm params=uuid --minimal | tr "," "\n")
do
    NAME=$(xe sr-param-get uuid=$SR param-name=name-label)

    TOTAL=$(xe sr-param-get uuid=$SR param-name=physical-size)
    USED=$(xe sr-param-get uuid=$SR param-name=physical-utilisation)

    FREE=$((TOTAL - USED))
    UTIL=$((USED * 100 / TOTAL))

    if [ "$UTIL" -lt 80 ]; then
        if [ "$FREE" -gt "$BEST_FREE" ]; then
            BEST_SR=$NAME
            BEST_FREE=$FREE
        fi
    fi
done

echo $BEST_SR
'
