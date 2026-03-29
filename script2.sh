#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Vindhya Agarwal | Course: Open Source Software
# Description: Checks if Python is installed and describes its philosophy

# --- Set the package name to check ---
PACKAGE="python3"

# --- CHECK if the package is installed ---
if dpkg -l $PACKAGE &>/dev/null; then
    echo "$PACKAGE is installed!"
    # Show version, license and summary
    dpkg -l $PACKAGE | grep -E 'python3'
else
    echo "$PACKAGE is NOT installed."
fi


# ---Philosophy note based on package name ---
case $PACKAGE in
    python3) echo "Python: a language built by community, for everyone" ;;
    httpd)   echo "Apache: the web server that built the open internet" ;;
    vlc)     echo "VLC: built by students, plays everthing, owned by no one" ;;
    git)     echo "Git: born from frustation with proprietary tools" ;;
    *)       echo "An open source tool that stands on community shoulders" ;;
esac

