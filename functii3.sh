#!/bin/bash

NUME="Global"

schimba_nume() {
  local NUME="Local"
  echo "In functie: $NUME"
}

schimba_nume
echo "In afara functiei: $NUME"
