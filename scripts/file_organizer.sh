#!/bin/bash

BASE_DIR="$HOME/linux_assignment"
DOC_DIR="$BASE_DIR/Documents"
OTH_DIR="$BASE_DIR/Others"
IMG_DIR="$BASE_DIR/Images"

mkdir -p "$DOC_DIR" "$OTH_DIR" "$IMG_DIR"

echo "Starting file organization..."

count_doc=0
count_oth=0

for ext in txt md pdf; do
    if ls $BASE_DIR/documents/*.$ext >/dev/null 2>&1; then
        for file in $BASE_DIR/documents/*.$ext; do
            filename=$(basename "$file")
            mv "$file" "$DOC_DIR/"
            echo "Moved to Documents: $filename"
            ((count_doc++))
        done
    fi
done

for ext in csv conf; do
    if ls $BASE_DIR/documents/*.$ext >/dev/null 2>&1; then
        for file in $BASE_DIR/documents/*.$ext; do
            filename=$(basename "$file")
            mv "$file" "$OTH_DIR/"
            echo "Moved to Others: $filename"
            ((count_oth++))
        done
    fi
done

echo ""
echo "Summary:"
echo "Files moved to Documents: $count_doc"
echo "Files moved to Others: $count_oth"
echo "File organization completed."
