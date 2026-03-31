#!/bin/bash
# Shebang for bash

# ===== ARGUMENT HANDLING (command-line args required) =====
# ${1:-default} uses arg1 or falls back to default
LOGFILE=${1:-/var/log/messages}     # Default system log; override with arg1
KEYWORD=${2:-ERROR}                 # Default keyword; override with arg2
COUNT=0                             # Initialize counter variable

# ===== FILE VALIDATION (if-then required) =====
if [ ! -f "$LOGFILE" ]; then
    # Test if file exists before processing
    echo "Error: File $LOGFILE not found."
    exit 1                        # Exit with error code
fi

# ===== WHILE READ LOOP (required concept) =====
# Read file line-by-line (< redirects file to while loop)
while IFS= read -r LINE; do
    # IFS= prevents leading/trailing whitespace issues
    # read -r prevents backslash escaping
    
    # ===== NESTED IF-THEN (required inside while loop) =====
    # grep -iq = case-insensitive quiet match
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        # If keyword found in line, increment counter
        COUNT=$((COUNT + 1))        # Arithmetic expansion for counter
    fi
done < "$LOGFILE"                   # File input redirection

# ===== SUMMARY OUTPUT =====
echo "Keyword '$KEYWORD' found $COUNT times in $LOGFILE"
echo "$TITLE"

# Usage: ./loganalyzer.sh /var/log/httpd/access_log ERROR