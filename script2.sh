#!/bin/bash
NUME="Laur"
ORA=$(date +%H)

if [ $ORA -lt 12 ]; then
  echo "Buna dimineata, $NUME!"
elif [ $ORA -lt 18 ]; then
  echo "Buna ziua, $NUME!"
else
  echo "Buna seara, $NUME!"
fi
