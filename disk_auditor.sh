#!/bin/bash
# Shebang for bash execution

# ===== SETUP =====
TITLE="=============================================="
# Define array of 5 important system directories (includes Apache-related paths)
DIRS="/etc /var/log /home /usr/bin /tmp"

echo "Directory Audit Report"     # Report header
echo "----------------------"    # Separator line

# ===== FOR LOOP (required concept) =====
# Iterate through each directory in DIRS variable
for DIR in $DIRS; do
    # Test if directory exists before processing
    if [ -d "$DIR" ]; then
        
        # ===== EXTRACT PERMISSIONS (ls -ld + awk required) =====
        # ls -ld = long listing of directory itself (not contents)
        # awk '{print $1, $3, $4}' extracts: permissions, owner, group
        PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
        
        # ===== CALCULATE SIZE (du + cut required) =====
        # du -sh = human-readable summary size of directory
        # 2>/dev/null suppresses "permission denied" errors
        # cut -f1 extracts just the size number
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
        
        # Format output: directory | permissions | size
        echo "$DIR  Permissions: $PERMS  Size: $SIZE"
        
    else
        # Handle missing directories gracefully
        echo "$DIR does not exist on this system"
    if
done