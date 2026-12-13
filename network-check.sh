#!/bin/bash

echo "======================="
echo "networking connectivity checker"
echo "======================="

LOSS=$(ping -c 4 8.8.8.8 | grep -o '[0-9]*% packet loss' | grep -o '[0-9]*')

if [ -z "$LOSS" ]; then
echo "network is down"
exit 1
fi

echo "packet loss: $LOSS%"

DATE=$(date '+%Y-%m-%d %H:%M:%S')
echo "$DATE - packet loss: $LOSS%" >> network-log.txt


if [ "$LOSS" -eq 0 ]; then
echo "network stable"
elif [ "$LOSS" -ge 25 ]; then
echo "network issue detected"
else
echo "network connection is okay"
fi

