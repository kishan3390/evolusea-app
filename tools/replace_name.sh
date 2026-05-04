#!/bin/bash

# Set locale to handle UTF-8 properly
export LC_ALL=C

# Check if new name parameter is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <path/snake_case_name>"
    echo "Example: $0 something/my_amazing_app"
    exit 1
fi

# Define the strings to be replaced
OLD_NAME="Evolusea"
OLD_NAME2="Evolusea"
OLD_NAME_SNAKE_CASE="evolusea"
OLD_NAME_CAMEL_CASE="evolusea"
OLD_NAME_DOT_CASE="evolusea"
OLD_NAME_KEBAB_CASE="evolusea"

# Get the snake_case name from command line argument (last part after /)
NEW_NAME_SNAKE_CASE=$(basename "$1")

# Convert to display name (Title Case)
NEW_NAME=$(echo "$NEW_NAME_SNAKE_CASE" | tr '_' ' ' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) substr($i,2)}1')

# Convert to camelCase
NEW_NAME_CAMEL_CASE=$(echo "$NEW_NAME_SNAKE_CASE" | awk 'BEGIN{FS="_"} {out=$1; for(i=2;i<=NF;i++){out=out toupper(substr($i,1,1)) tolower(substr($i,2))}; print out}')

# Convert to dot.case
NEW_NAME_DOT_CASE=$(echo "$NEW_NAME_SNAKE_CASE" | tr '_' '.' | awk '{for(i=1;i<=NF;i++) $i=substr($i,1,1) substr($i,2)}1')

# Convert to kebab-case
NEW_NAME_KEBAB_CASE=$(echo "$NEW_NAME_SNAKE_CASE" | tr '_' '-')

echo "Converting project name to:"
echo "Display name: $NEW_NAME"
echo "Snake case: $NEW_NAME_SNAKE_CASE"
echo "Camel case: $NEW_NAME_CAMEL_CASE"
echo "Dot case: $NEW_NAME_DOT_CASE"
echo "Kebab case: $NEW_NAME_KEBAB_CASE"

# Find all files in the directory and replace the old string with the new string
find ./* -not -path '*/\.git/*' -not -path '*/\.dart_tool/*' -not -path '*/\build/*' -not -path '*/\ios/*' -not -path '*/\android/*' -not -path '*/\web/*' -not -path '*/\windows/*' -not -path '*/\macos/*' -not -path '*/\linux/*' -not -path '*.png' -not -path '*.ico' -not -path '*.jpg' -not -path '*.jpeg' -not -path '*.gif' -not -path '*.svg' -not -path './replace_name.sh' -type f -exec sed -i '' "s/$OLD_NAME_SNAKE_CASE/$NEW_NAME_SNAKE_CASE/g" {} +
find ./* -not -path '*/\.git/*' -not -path '*/\.dart_tool/*' -not -path '*/\build/*' -not -path '*/\ios/*' -not -path '*/\android/*' -not -path '*/\web/*' -not -path '*/\windows/*' -not -path '*/\macos/*' -not -path '*/\linux/*' -not -path '*.png' -not -path '*.ico' -not -path '*.jpg' -not -path '*.jpeg' -not -path '*.gif' -not -path '*.svg' -not -path './replace_name.sh' -type f -exec sed -i '' "s/$OLD_NAME_CAMEL_CASE/$NEW_NAME_CAMEL_CASE/g" {} +
find ./* -not -path '*/\.git/*' -not -path '*/\.dart_tool/*' -not -path '*/\build/*' -not -path '*/\ios/*' -not -path '*/\android/*' -not -path '*/\web/*' -not -path '*/\windows/*' -not -path '*/\macos/*' -not -path '*/\linux/*' -not -path '*.png' -not -path '*.ico' -not -path '*.jpg' -not -path '*.jpeg' -not -path '*.gif' -not -path '*.svg' -not -path './replace_name.sh' -type f -exec sed -i '' "s/$OLD_NAME/$NEW_NAME/g" {} +
find ./* -not -path '*/\.git/*' -not -path '*/\.dart_tool/*' -not -path '*/\build/*' -not -path '*/\ios/*' -not -path '*/\android/*' -not -path '*/\web/*' -not -path '*/\windows/*' -not -path '*/\macos/*' -not -path '*/\linux/*' -not -path '*.png' -not -path '*.ico' -not -path '*.jpg' -not -path '*.jpeg' -not -path '*.gif' -not -path '*.svg' -not -path './replace_name.sh' -type f -exec sed -i '' "s/$OLD_NAME2/$NEW_NAME/g" {} +
find ./* -not -path '*/\.git/*' -not -path '*/\.dart_tool/*' -not -path '*/\build/*' -not -path '*/\ios/*' -not -path '*/\android/*' -not -path '*/\web/*' -not -path '*/\windows/*' -not -path '*/\macos/*' -not -path '*/\linux/*' -not -path '*.png' -not -path '*.ico' -not -path '*.jpg' -not -path '*.jpeg' -not -path '*.gif' -not -path '*.svg' -not -path './replace_name.sh' -type f -exec sed -i '' "s/$OLD_NAME_DOT_CASE/$NEW_NAME_DOT_CASE/g" {} +
find ./* -not -path '*/\.git/*' -not -path '*/\.dart_tool/*' -not -path '*/\build/*' -not -path '*/\ios/*' -not -path '*/\android/*' -not -path '*/\web/*' -not -path '*/\windows/*' -not -path '*/\macos/*' -not -path '*/\linux/*' -not -path '*.png' -not -path '*.ico' -not -path '*.jpg' -not -path '*.jpeg' -not -path '*.gif' -not -path '*.svg' -not -path './replace_name.sh' -type f -exec sed -i '' "s/$OLD_NAME_KEBAB_CASE/$NEW_NAME_KEBAB_CASE/g" {} +

echo "Replacing content in files complete."

# Rename files and directories containing old names
echo "Renaming files and directories..."

# Function to rename files and directories recursively
rename_files_and_dirs() {
    local old_name="$1"
    local new_name="$2"

    # Find all files and directories containing the old name and rename them
    find . -name "*$old_name*" -not -path '*/\.git/*' -not -path '*/\.dart_tool/*' -not -path '*/\build/*' -not -path '*/\ios/*' -not -path '*/\android/*' -not -path '*/\web/*' -not -path '*/\windows/*' -not -path '*/\macos/*' -not -path '*/\linux/*' -not -path './replace_name.sh' | while read -r item; do
        if [ -e "$item" ]; then
            local new_item
            new_item=$(echo "$item" | sed "s/$old_name/$new_name/g")
            if [ "$item" != "$new_item" ]; then
                echo "Renaming: $item -> $new_item"
                mv "$item" "$new_item"
            fi
        fi
    done
}

# Rename files and directories for each naming convention
rename_files_and_dirs "$OLD_NAME_SNAKE_CASE" "$NEW_NAME_SNAKE_CASE"
rename_files_and_dirs "$OLD_NAME_CAMEL_CASE" "$NEW_NAME_CAMEL_CASE"
rename_files_and_dirs "$OLD_NAME_DOT_CASE" "$NEW_NAME_DOT_CASE"
rename_files_and_dirs "$OLD_NAME_KEBAB_CASE" "$NEW_NAME_KEBAB_CASE"

echo "Replacement complete."

