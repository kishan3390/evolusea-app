#!/bin/bash

# Set locale to handle UTF-8 properly
export LC_ALL=C

# Check if new name parameter is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <snake_case_module_name>"
    echo "Example: $0 my_amazing_module"
    exit 1
fi

# Get the new module name from command line argument
NEW_MODULE_NAME_SNAKE_CASE="$1"

# Validate the input (should be snake_case)
if [[ ! "$NEW_MODULE_NAME_SNAKE_CASE" =~ ^[a-z][a-z0-9_]*$ ]]; then
    echo "Error: Module name must be in snake_case format (e.g., my_amazing_module)"
    exit 1
fi

# Define the old module template names
OLD_MODULE_NAME_SNAKE_CASE="module_template"
OLD_MODULE_NAME_PASCAL_CASE="ModuleTemplate"
OLD_MODULE_NAME_CAMEL_CASE="moduleTemplate"
OLD_MODULE_NAME_KEBAB_CASE="module-template"

# Convert new name to different cases
NEW_MODULE_NAME_PASCAL_CASE=$(echo "$NEW_MODULE_NAME_SNAKE_CASE" | awk 'BEGIN{FS="_"} {out=""; for(i=1;i<=NF;i++){out=out toupper(substr($i,1,1)) tolower(substr($i,2))}; print out}')
NEW_MODULE_NAME_CAMEL_CASE=$(echo "$NEW_MODULE_NAME_SNAKE_CASE" | awk 'BEGIN{FS="_"} {out=$1; for(i=2;i<=NF;i++){out=out toupper(substr($i,1,1)) tolower(substr($i,2))}; print out}')
NEW_MODULE_NAME_KEBAB_CASE=$(echo "$NEW_MODULE_NAME_SNAKE_CASE" | tr '_' '-')

echo "Creating new module: $NEW_MODULE_NAME_SNAKE_CASE"
echo "Converting names to:"
echo "Snake case: $NEW_MODULE_NAME_SNAKE_CASE"
echo "Pascal case: $NEW_MODULE_NAME_PASCAL_CASE"
echo "Camel case: $NEW_MODULE_NAME_CAMEL_CASE"
echo "Kebab case: $NEW_MODULE_NAME_KEBAB_CASE"

# Check if the new module directory already exists
if [ -d "modules/$NEW_MODULE_NAME_SNAKE_CASE" ]; then
    echo "Error: Module directory 'modules/$NEW_MODULE_NAME_SNAKE_CASE' already exists"
    exit 1
fi

# Copy the module template to the new location
echo "Copying module template..."
cp -r "modules/$OLD_MODULE_NAME_SNAKE_CASE" "modules/$NEW_MODULE_NAME_SNAKE_CASE"

# Change to the new module directory
cd "modules/$NEW_MODULE_NAME_SNAKE_CASE"

# Function to replace content in files
replace_content() {
    local old_pattern="$1"
    local new_pattern="$2"
    
    # Find all files and replace the pattern
    find . -type f \( -name "*.dart" -o -name "*.yaml" -o -name "*.json" -o -name "*.md" -o -name "*.xml" -o -name "*.gradle" -o -name "*.plist" -o -name "*.pbxproj" -o -name "*.xcworkspacedata" -o -name "*.xcconfig" \) \
        -not -path '*/\.git/*' \
        -not -path '*/\.dart_tool/*' \
        -not -path '*/build/*' \
        -not -path '*/Pods/*' \
        -not -path '*/node_modules/*' \
        -exec sed -i '' "s/$old_pattern/$new_pattern/g" {} +
}

# Replace all occurrences in file content
echo "Replacing content in files..."
replace_content "$OLD_MODULE_NAME_SNAKE_CASE" "$NEW_MODULE_NAME_SNAKE_CASE"
replace_content "$OLD_MODULE_NAME_PASCAL_CASE" "$NEW_MODULE_NAME_PASCAL_CASE"
replace_content "$OLD_MODULE_NAME_CAMEL_CASE" "$NEW_MODULE_NAME_CAMEL_CASE"
replace_content "$OLD_MODULE_NAME_KEBAB_CASE" "$NEW_MODULE_NAME_KEBAB_CASE"

# Function to rename files and directories recursively
rename_files_and_dirs() {
    local old_name="$1"
    local new_name="$2"

    # Find all files and directories containing the old name and rename them
    find . -name "*$old_name*" \
        -not -path '*/\.git/*' \
        -not -path '*/\.dart_tool/*' \
        -not -path '*/build/*' \
        -not -path '*/Pods/*' \
        -not -path '*/node_modules/*' | while read -r item; do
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
echo "Renaming files and directories..."
rename_files_and_dirs "$OLD_MODULE_NAME_SNAKE_CASE" "$NEW_MODULE_NAME_SNAKE_CASE"
rename_files_and_dirs "$OLD_MODULE_NAME_PASCAL_CASE" "$NEW_MODULE_NAME_PASCAL_CASE"
rename_files_and_dirs "$OLD_MODULE_NAME_CAMEL_CASE" "$NEW_MODULE_NAME_CAMEL_CASE"
rename_files_and_dirs "$OLD_MODULE_NAME_KEBAB_CASE" "$NEW_MODULE_NAME_KEBAB_CASE"

# Clean up generated files that might contain old references
echo "Cleaning up generated files..."
rm -rf .dart_tool/
rm -rf build/
rm -rf ios/Pods/
rm -rf android/.gradle/
rm -f pubspec.lock

# Go back to the original directory
cd ../..

echo "Module '$NEW_MODULE_NAME_SNAKE_CASE' created successfully!"