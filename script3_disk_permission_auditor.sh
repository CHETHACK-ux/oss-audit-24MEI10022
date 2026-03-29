#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: [Your Name] | Course: Open Source Software
# Purpose: Loops through important Linux directories and reports their
#          permissions, owner, and disk usage. Also checks Python's config directory.

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "=============================================="
echo "        Directory Audit Report"
echo "=============================================="

# --- for loop: iterate over each directory in the list ---
for DIR in "${DIRS[@]}"; do

    # Check if the directory actually exists before trying to inspect it
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, and group using ls and awk
        # awk '{print $1, $3, $4}' picks columns: permissions, owner, group
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')

        # Get the disk usage of the directory (suppressing permission errors)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        echo "Directory : $DIR"
        echo "  Perms/Owner/Group : $PERMS"
        echo "  Size              : $SIZE"
        echo "----------------------------------------------"
    else
        # Directory does not exist on this system
        echo "Directory : $DIR => Does NOT exist on this system"
        echo "----------------------------------------------"
    fi
done

# --- Check Python-specific directories ---
echo ""
echo "--- Python-Specific Directory Check ---"

# Common Python config/library locations on Linux
PYTHON_DIRS=("/usr/lib/python3" "/usr/lib/python3.10" "/usr/lib/python3.11" "/etc/python3" "/usr/bin/python3")

for PYDIR in "${PYTHON_DIRS[@]}"; do
    # Check if it's a directory or a file (python3 binary is a file, not dir)
    if [ -d "$PYDIR" ]; then
        PERMS=$(ls -ld "$PYDIR" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$PYDIR" 2>/dev/null | cut -f1)
        echo "✔ Found  : $PYDIR"
        echo "  Perms  : $PERMS | Size: $SIZE"
    elif [ -f "$PYDIR" ]; then
        # It's a file (like the python3 binary)
        PERMS=$(ls -l "$PYDIR" | awk '{print $1, $3, $4}')
        echo "✔ Found  : $PYDIR (binary file)"
        echo "  Perms  : $PERMS"
    else
        echo "✘ Not found: $PYDIR (may differ by Python version)"
    fi
done

echo "=============================================="
echo "Audit complete."
