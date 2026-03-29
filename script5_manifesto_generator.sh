#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: [Your Name] | Course: Open Source Software
# Purpose: Interactively asks the user 3 questions and generates a personalised
#          open-source philosophy statement, saving it to a .txt file.

# --- Alias concept (demonstrated via comment, as aliases work in interactive shells) ---
# In an interactive shell you could type: alias gs='git status'
# Aliases are shortcuts that reduce repetitive typing — a small example of
# the open-source value of sharing tools that make everyone's work easier.

echo "=============================================="
echo "   The Open Source Manifesto Generator"
echo "=============================================="
echo ""
echo "Answer three questions to generate your personal open source manifesto."
echo ""

# --- Read user input interactively using 'read' ---
# -p flag shows a prompt message before waiting for input

read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# --- Validate that user didn't leave any answer blank ---
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo ""
    echo "✘ All three questions must be answered. Please run the script again."
    exit 1
fi

# --- Get current date and username for the manifesto ---
DATE=$(date '+%d %B %Y')
AUTHOR=$(whoami)

# --- Output filename using string concatenation ---
OUTPUT="manifesto_${AUTHOR}.txt"

echo ""
echo "--- Generating your manifesto... ---"
echo ""

# --- Compose the manifesto paragraph and write to file using > and >> ---
# '>' creates/overwrites the file
# '>>' appends to the file

echo "THE OPEN SOURCE MANIFESTO OF $AUTHOR" > "$OUTPUT"
echo "Generated on: $DATE" >> "$OUTPUT"
echo "============================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# String concatenation: building the paragraph from user's three answers
echo "Every day, I rely on $TOOL — a tool built not for profit, but for people." >> "$OUTPUT"
echo "To me, freedom means $FREEDOM, and that is exactly what open-source software" >> "$OUTPUT"
echo "gives every developer, student, and creator on the planet." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Open source is not just a license. It is a choice to trust strangers," >> "$OUTPUT"
echo "to share knowledge without asking for anything in return, and to believe" >> "$OUTPUT"
echo "that software built together is stronger than software built alone." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "One day, I will build $BUILD and share it freely — because the tools" >> "$OUTPUT"
echo "I stand on today were shared freely by those who came before me." >> "$OUTPUT"
echo "That is the chain of open source: each generation building on the last," >> "$OUTPUT"
echo "each contributor making the next one's work a little easier." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Signed: $AUTHOR | $DATE" >> "$OUTPUT"
echo "============================================" >> "$OUTPUT"

# --- Confirm save and display the manifesto ---
echo "✔ Manifesto saved to: $OUTPUT"
echo ""
echo "--- Your Manifesto ---"
cat "$OUTPUT"   # Display the saved file contents to the terminal
