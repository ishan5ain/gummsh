#!/bin/bash

# text_input.sh
# Takes user input via gum and prints it with styling
#
# Dependencies:
#   gum (https://github.com/charmbracelet/gum)
#     macOS: brew install gum
#     Linux: curl -sSfL https://raw.githubusercontent.com/charmbracelet/gum/main/install.sh | sh

# Check if gum is installed
if ! command -v gum &> /dev/null; then
    echo "Error: gum is not installed." >&2
    echo "" >&2
    echo "Please install gum first:" >&2
    echo "  macOS: brew install gum" >&2
    echo "  Linux: curl -sSfL https://raw.githubusercontent.com/charmbracelet/gum/main/install.sh | sh" >&2
    exit 1
fi

while true; do
    input=$(gum input --placeholder "Enter text")
    
    if [[ -z "$input" ]]; then
        gum style --foreground 242 "User must enter text"
        continue
    fi
    
    if gum confirm "Confirm input?"; then
        gum style --foreground 143 "$input"
        break
    fi
done
