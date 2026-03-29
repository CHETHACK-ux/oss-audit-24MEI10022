#!/bin/bash
# Script 1: System Identity Report
# Author: [Your Name] | Course: Open Source Software
# Purpose: Displays a welcome screen with system info and open-source license details
# Chosen Software: Python (PSF License)

# --- Student Variables ---
STUDENT_NAME="[Your Name]"          # Replace with your actual name
REG_NUMBER="[Your Roll Number]"     # Replace with your registration number
SOFTWARE_CHOICE="Python"            # Chosen open-source software

# --- Gather system information using command substitution $() ---
KERNEL=$(uname -r)                  # Gets the Linux kernel version
USER_NAME=$(whoami)                 # Gets the currently logged-in username
HOME_DIR=$HOME                      # Gets the home directory of current user
UPTIME=$(uptime -p)                 # Gets human-readable system uptime
CURRENT_DATE=$(date '+%d %B %Y %H:%M:%S')   # Gets current date and time
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')  # Gets distro name

# --- Python-specific info ---
PYTHON_VERSION=$(python3 --version 2>/dev/null || echo "Python3 not found")  # Gets Python version

# --- Display the welcome screen ---
echo "=============================================="
echo "   Open Source Audit — System Identity Report"
echo "=============================================="
echo "Student   : $STUDENT_NAME ($REG_NUMBER)"
echo "Software  : $SOFTWARE_CHOICE"
echo "----------------------------------------------"
echo "Distro    : $DISTRO"
echo "Kernel    : $KERNEL"
echo "User      : $USER_NAME"
echo "Home Dir  : $HOME_DIR"
echo "Uptime    : $UPTIME"
echo "Date/Time : $CURRENT_DATE"
echo "----------------------------------------------"
echo "Python    : $PYTHON_VERSION"
echo "----------------------------------------------"
# License message for the OS (Linux kernel uses GPL v2)
echo "OS License: The Linux kernel is licensed under GNU GPL v2."
echo "            Python is licensed under the PSF License."
echo "            Both grant you the freedom to use, study, modify, and share."
echo "=============================================="
