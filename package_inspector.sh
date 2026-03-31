#!/bin/bash
# Shebang for bash interpreter

# ===== SCRIPT HEADER =====
TITLE="=============================================="
PACKAGE="httpd"                     # Target package name (Apache on RPM systems)

echo "$TITLE"
echo "Script 2: FOSS Package Inspector - $PACKAGE"  # Show script purpose
echo "$TITLE"

# ===== CHECK PACKAGE INSTALLATION (if-then-else required) =====
# Test RPM-based systems first (Fedora/RHEL/CentOS)
if rpm -q $PACKAGE >/dev/null 2>&1; then
    # rpm -q returns 0 if package exists, so it's installed
    echo "$PACKAGE is installed."
    # Pipe rpm -qi output to grep for specific fields (required: pipe with grep)
    rpm -qi $PACKAGE | grep -E "Version|License|Summary"
    
# Test Debian/Ubuntu systems (dpkg)
elif dpkg -l | grep -q "^ii.*apache2"; then
    # ^ii means installed package in dpkg output
    echo "apache2 (Debian equiv) installed."
    dpkg -l | grep "^ii.*apache2" | grep -E "Version|License|Summary"
    
else
    # Neither package manager found it
    echo "$PACKAGE is NOT installed."
fi

# ===== CASE STATEMENT (required concept) =====
# Match package name to description (philosophy note required)
case $PACKAGE in
    httpd|apache2)
        echo "Apache: the web server that built the open internet"
        # Apache powers 30% of websites, perfect OSS example
        ;;
esac
echo "$TITLE"