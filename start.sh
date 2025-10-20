#!/bin/sh
SCREEN_NAME="${PWD##*/}"

if screen -list | awk '{print $SCREEN_NAME}' | grep -q "$SCREEN_NAME"; then
  echo "Serveur déjà lancé !"
#  exit
fi

screen -dmS opprison sh startloop.sh
