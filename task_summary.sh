#!/bin/bash

#####
# I use this script to track my assignments
# Any lines within the directory given that
# have the string '[-]' are seen as
# incomplete tasks, while any that start
# with the string '[x]' are marked as done
#####

if [ $# -eq 0 ]; then
    echo "Usage: $0 <directory>"
    exit 1
fi

# Search for [-] patterns
echo -e "**Incomplete tasks:**\n"
grep -wr "\[-\]" "$1" 2>/dev/null | sort -u | while read -r line; do
    # Find the position of the pattern and split there
    filepath=$(echo "$line" | grep -o "^[^:]*")
    content=$(echo "$line" | grep -o "\[-\].*")

    # This prevents loading each file twice - change this to be whatever your parent directory is
    dirname=$(basename "$(dirname "$filepath")")
    if [ "$dirname" != "Obsidian Vault" ]; then
        echo "$dirname|$content"
    fi
done | awk -F'|' '{if ($1 != prev) {if (prev != "") print ""; print $1 ":"} print "  " $2; prev=$1}'

echo ""
echo ""

# Search for [x] patterns
echo -e "**Completed tasks:**\n"
grep -wr "\[x\]" "$1" 2>/dev/null | sort -u | while read -r line; do
    filepath=$(echo "$line" | grep -o "^[^:]*")
    content=$(echo "$line" | grep -o "\[x\].*")
    dirname=$(basename "$(dirname "$filepath")")

    # Same as above - change to be your parent directory
    if [ "$dirname" != "Obsidian Vault" ]; then
        echo "$dirname|$content"
    fi
done | awk -F'|' '{if ($1 != prev) {if (prev != "") print ""; print $1 ":"} print "  " $2; prev=$1}'
