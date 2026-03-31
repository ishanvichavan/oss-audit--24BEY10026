#!/bin/bash
# Shebang tells Linux to use bash interpreter for this script

# ===== SCRIPT METADATA =====
# Script 1: System Identity Report (Units 1-2) - Assignment requirement
# Student: Ishanvi Chavan | Software: Apache HTTP Server (chosen from approved list)
TITLE="=============================================="

# ===== VARIABLE SETUP =====
# Define student info using variables (required concept: variables)
STUDENTNAME="Ishanvi Chavan"        # Student's full name
SOFTWARECHOICE="Apache HTTP Server" # Chosen FOSS from assignment table

# ===== COMMAND SUBSTITUTION =====
# Capture system info using $(command) substitution (required concept)
KERNEL=$(uname -r)                  # Get kernel version (e.g., 5.15.0-73-generic)
USERNAME=$(whoami)                  # Get current logged-in username
UPTIME=$(uptime -p)                 # Get system uptime (e.g., "up 2 days, 3:45")

# ===== OUTPUT FORMATTING =====
# Use echo with variables for formatted welcome screen (required: basic output formatting)
echo "$TITLE"                       # Print divider line
echo "Open Source Audit: $STUDENTNAME"  # Print student name using variable
echo "Software: $SOFTWARECHOICE"    # Print chosen software using variable
echo "$TITLE"                       # Print divider line

# ===== DISPLAY SYSTEM INFO =====
echo "Kernel: $KERNEL"              # Show kernel version
echo "User: $USERNAME"              # Show current user
echo "Uptime: $UPTIME"              # Show system uptime
echo "$TITLE"                       # Final divider