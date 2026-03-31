#!/bin/bash
# Shebang for bash execution

# ===== INTERACTIVE HEADER =====
TITLE="=============================================="
echo "Answer three questions to generate your manifesto."
echo                          # Blank line for readability

# ===== USER INPUT (read required concept) =====
# read -p shows prompt and stores answer in variable
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does freedom mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# ===== DATE GENERATION =====
DATE=$(date "+%B %d, %Y")           # Format: "March 27, 2026"
OUTPUT="manifesto_$(whoami).txt"    # Unique filename using username

# ===== FILE WRITING (string concatenation + redirection required) =====
# Use cat << EOF heredoc for multi-line file creation
cat > "$OUTPUT" << EOF
Open Source Manifesto - $DATE

I rely on $TOOL daily, where $FREEDOM thrives.
I pledge to create and share $BUILD openly.
In the spirit of OSS, building on shared giants.

Generated: $DATE
EOF

# ===== CONFIRMATION =====
echo "Manifesto saved to $OUTPUT"   # Show output filename
cat "$OUTPUT"                       # Display generated manifesto
echo "$TITLE"

# ===== ALIAS CONCEPT (documented as required) =====
# alias ll='ls -la'              # Example: creates shortcut for long listing
# Aliases demonstrate bash customization philosophy