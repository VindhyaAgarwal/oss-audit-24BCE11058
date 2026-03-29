#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Vindhya Agarwal | Course: Open Source Software
# Description: Asks the user three questions and generates a personal manifesto

echo "Answer three questions to generate your manifesto."
echo ""

# --- Get user input ---
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# --- Get current date and username ---
DATE=$(date '+%d %B %Y')
OUTPUT="manifesto_$(whoami).txt"

# --- Compose and save the manifesto ---
echo "" > $OUTPUT
echo "Open Source Manifesto — $(whoami)" >> $OUTPUT
echo "Generated on: $DATE" >> $OUTPUT
echo "-----------------------------------" >> $OUTPUT
echo "I believe in the power of $TOOL — a tool built freely and shared openly." >> $OUTPUT
echo "To me, freedom means $FREEDOM. That is why I choose open source." >> $OUTPUT
echo "One day, I will build $BUILD and share it with the world, freely." >> $OUTPUT
echo "Because knowledge grows when it is shared, not hoarded." >> $OUTPUT
echo "-----------------------------------" >> $OUTPUT

# --- Display the manifesto ---
echo ""
echo "Manifesto saved to $OUTPUT"
echo ""
cat $OUTPUT
