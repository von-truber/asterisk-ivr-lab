#!/bin/bash
#=============================================================
# generate-sounds.sh
# Generates IVR audio prompts using espeak and sox
# Usage: sudo bash scripts/generate-sounds.sh
# Author: Michael Osborne | github.com/von-truber
#=============================================================

SOUND_DIR="/var/lib/asterisk/sounds/custom"

echo "Creating sound directory if it doesn't exist..."
mkdir -p "$SOUND_DIR"

echo "Generating welcome prompt..."
espeak -v en -s 130 "Thank you for calling The Firm. Your call is important to us." \
  --stdout | sox -t wav - -r 8000 -c 1 -t ul "$SOUND_DIR/welcome.ulaw"

echo "Generating IVR menu prompt..."
espeak -v en -s 130 "Please listen carefully. For Sales, press 1. For Technical Support, press 2. To speak with an operator, press 0." \
  --stdout | sox -t wav - -r 8000 -c 1 -t ul "$SOUND_DIR/ivr-menu.ulaw"

echo "Generating transferring prompt..."
espeak -v en -s 130 "Please hold while we connect your call." \
  --stdout | sox -t wav - -r 8000 -c 1 -t ul "$SOUND_DIR/transferring.ulaw"

echo "Generating no-answer prompt..."
espeak -v en -s 130 "We are sorry, there is no one available to take your call right now. Please try again." \
  --stdout | sox -t wav - -r 8000 -c 1 -t ul "$SOUND_DIR/no-answer.ulaw"

echo "Generating operator prompt..."
espeak -v en -s 130 "Our operators are currently busy. Please call back during business hours, Monday to Friday, 8 AM to 5 PM." \
  --stdout | sox -t wav - -r 8000 -c 1 -t ul "$SOUND_DIR/operator.ulaw"

echo "Setting ownership..."
chown -R asterisk:asterisk "$SOUND_DIR"

echo "Done. Files generated:"
ls -lh "$SOUND_DIR"
