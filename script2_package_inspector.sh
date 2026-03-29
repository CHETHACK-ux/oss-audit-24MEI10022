#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: [Your Name] | Course: Open Source Software
# Purpose: Checks if Python is installed, finds its version, and prints
#          a philosophy note about it and related FOSS packages.

# --- Package to inspect ---
PACKAGE="python3"   # The primary open-source software we are auditing

# --- Check if the package is installed using if-then-else ---
# 'command -v' works on both apt (Debian/Ubuntu) and rpm-based systems
if command -v $PACKAGE &>/dev/null; then
    echo "✔ $PACKAGE is installed on this system."
    echo ""

    # Get version info
    VERSION=$(python3 --version 2>&1)
    echo "Version   : $VERSION"

    # Get the install path
    INSTALL_PATH=$(which python3)
    echo "Location  : $INSTALL_PATH"

    # Show pip (Python package manager) if available
    if command -v pip3 &>/dev/null; then
        PIP_VERSION=$(pip3 --version 2>&1)
        echo "pip       : $PIP_VERSION"
    else
        echo "pip       : Not installed (install with: sudo apt install python3-pip)"
    fi

    # On Debian/Ubuntu systems, show package details via dpkg
    echo ""
    echo "--- Package Details (dpkg) ---"
    dpkg -l python3 2>/dev/null | grep "^ii" | awk '{print "Name: "$2, "| Version: "$3}' \
        || echo "(dpkg info not available on this system)"

else
    # Package not found — tell user how to install it
    echo "✘ $PACKAGE is NOT installed."
    echo "To install Python on Ubuntu/Debian: sudo apt install python3"
    echo "To install Python on Fedora/RHEL:   sudo dnf install python3"
fi

echo ""
echo "--- Open Source Philosophy Notes ---"

# --- case statement: prints a one-line philosophy note for each FOSS package ---
# This demonstrates the 'case' construct in bash
for PKG in python3 git firefox vlc httpd; do
    case $PKG in
        python3)
            echo "Python   : A language built entirely by its community — no single company owns it."
            ;;
        git)
            echo "Git      : Born when proprietary version control failed Linus Torvalds."
            ;;
        firefox)
            echo "Firefox  : A nonprofit's fight to keep the web open and free."
            ;;
        vlc)
            echo "VLC      : Built by students in Paris — proof that community can outbuild corporations."
            ;;
        httpd)
            echo "Apache   : The web server that helped build the open internet."
            ;;
        *)
            echo "$PKG   : An open-source tool contributing to the FOSS ecosystem."
            ;;
    esac
done
