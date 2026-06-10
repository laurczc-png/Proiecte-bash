#!/bin/bash

verifica_disc() {
  local DISC=$(df / | tail -1 | awk '{print $5}' | tr -d '%')
  if [ $DISC -gt 80 ]; then
    echo "ATENTIE: Disc $DISC% plin!"
  else
    echo "OK: Disc $DISC% plin"
  fi
}

verifica_ram() {
  local RAM=$(free -m | grep Mem | awk '{print $3}')
  echo "RAM folosit: ${RAM}MB"
}

echo "=== Status Server ==="
verifica_disc
verifica_ram
echo "===================="
