#!/usr/bin/env bash
# ==========================================
# Install script for cdfl (Bash function)
# Author: BlueUniversetech
# ==========================================

# Target location for the function file
TARGET="$HOME/.my_cdfl_function"

# GitHub URL of the raw cdfl.sh file
URL="https://raw.githubusercontent.com/BlueUniversetech/cdfl-bash/main/cdfl.sh"

echo -e "\e[34m[cdfl] Installing cdfl function...\e[0m"

# Download the file
if curl -fsSL "$URL" -o "$TARGET"; then
    echo -e "\e[32m[cdfl] Downloaded successfully to $TARGET\e[0m"
else
    echo -e "\e[31m[cdfl] Download failed. Please check your internet connection or URL.\e[0m"
    exit 1
fi

# Check if source line already exists in .bashrc
if ! grep -Fxq "source $TARGET" "$HOME/.bashrc"; then
    echo "source $TARGET" >> "$HOME/.bashrc"
    echo -e "\e[32m[cdfl] Added source line to ~/.bashrc\e[0m"
else
    echo -e "\e[33m[cdfl] Source line already exists in ~/.bashrc\e[0m"
fi

# Reload .bashrc
source "$HOME/.bashrc"
echo -e "\e[32m[cdfl] Installation complete! You can now use 'cdfl' command.\e[0m"

