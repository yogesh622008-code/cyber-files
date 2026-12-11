#!/bin/bash

echo "Files bigger than 100MB:"
find "$HOME" -type f -size +100M

echo "Do you want to delete these files? (y/n)"
read choice

if [ "$choice" = "y" ]; then
    find "$HOME" -type f -size +100M -delete
    echo "Files deleted successfully"
else
    echo "Deletion cancelled"
fi
