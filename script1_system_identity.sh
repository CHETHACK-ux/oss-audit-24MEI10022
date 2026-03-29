#!/bin/bash
# Script 1: System Identity Report
# Author: CHETAN SHARMA | Course: Open Source Software


# --- Variables ---
STUDENT_NAME="CHETAN SHARMA"         
REG_NUMBER="24MEI10022"     
SOFTWARE_CHOICE="Python"            

# --- system information ---
KERNEL=$(uname -r)                  
USER_NAME=$(whoami)                 
HOME_DIR=$HOME                      
UPTIME=$(uptime -p)                 
CURRENT_DATE=$(date '+%d %B %Y %H:%M:%S')   
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')  

# --- Python-specific info ---
PYTHON_VERSION=$(python3 --version 2>/dev/null || echo "Python3 not found")  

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
