#!/bin/bash
# Script 4: Log File Analyzer
# Author: [Your Name] | Course: Open Source Software
# Purpose: Reads a log file line by line, counts occurrences of a keyword,
#          and prints a summary with the last 5 matching lines.
# Usage: ./script4_log_analyzer.sh /var/log/syslog error
#        ./script4_log_analyzer.sh /var/log/syslog warning

# --- Command-line arguments ---
LOGFILE=$1                  # First argument: path to log file
KEYWORD=${2:-"error"}       # Second argument: keyword to search (default: "error")
COUNT=0                     # Counter variable to track keyword matches

# --- Validate that the log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Retry loop: if file is not found, ask user to try again (max 3 attempts) ---
ATTEMPTS=0
MAX_ATTEMPTS=3

# This loop retries up to 3 times if the file doesn't exist
while [ ! -f "$LOGFILE" ] && [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; do
    echo "⚠ File not found: $LOGFILE"
    ATTEMPTS=$((ATTEMPTS + 1))

    # On final attempt, offer a fallback log file
    if [ $ATTEMPTS -eq $MAX_ATTEMPTS ]; then
        echo "Max attempts reached. Trying fallback log: /var/log/dpkg.log"
        LOGFILE="/var/log/dpkg.log"   # Fallback to a commonly available log
        break
    fi

    # Ask user to provide a different path
    read -p "Enter a valid log file path (attempt $ATTEMPTS/$MAX_ATTEMPTS): " LOGFILE
done

# Final check after retry loop
if [ ! -f "$LOGFILE" ]; then
    echo "✘ Could not find any valid log file. Exiting."
    exit 1
fi

echo "=============================================="
echo "  Log File Analyzer"
echo "=============================================="
echo "File    : $LOGFILE"
echo "Keyword : $KEYWORD"
echo "----------------------------------------------"

# --- while read loop: read the log file one line at a time ---
# IFS= prevents trimming of leading/trailing whitespace
# -r flag prevents backslash interpretation
while IFS= read -r LINE; do
    # if-then: check if the current line contains the keyword (case-insensitive)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))    # Increment counter for each matching line
    fi
done < "$LOGFILE"   # Redirect file content into the while loop

echo "Keyword '$KEYWORD' found : $COUNT times"
echo ""

# --- Print the last 5 lines that match the keyword ---
echo "--- Last 5 matching lines ---"
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -z "$MATCHES" ]; then
    echo "(No matching lines found)"
else
    echo "$MATCHES"
fi

echo "=============================================="
echo "Analysis complete."
