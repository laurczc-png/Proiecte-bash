#!/bin/bash

LOG="/home/laur/proiecte/monitor.log"
DATA=$(date "+%Y-%m-%d %H:%M:%S")
DISC=$(df / | tail -1 | awk '{print $5}' | tr -d '%')
RAM=$(free -m | grep Mem | awk '{print $3}')

echo "[$DATA] Disc: $DISC% | RAM folosit: ${RAM}MB" >> $LOG

if [ $DISC -gt 80 ]; then
  echo "[$DATA] ATENTIE: Disc peste 80%!" >> $LOG
fi
# Script de monitorizare
