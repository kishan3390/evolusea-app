#!/bin/bash
set -ex

handle_error() {
    echo "ERROR: An error occurred on line $1."
    exit 1
}

trap 'handle_error $LINENO' ERR

# Initialize variables for total coverage
TOTAL_LINES_HIT=0
TOTAL_LINES_FOUND=0
COVERAGE_DATA=""

## Setup wiki repository
WIKI_PATH="./.github/wiki/"
git clone $(echo "$GIT_REPOSITORY_URL" | sed 's/.git$/.wiki.git/') $WIKI_PATH
git config --global user.name "Droids On Roids code sentry"
git config --global user.email "jenkins-bot+faultless@droidsonroids.pl"

# Function to calculate coverage for a module
calculate_module_coverage() {
    local MODULE_PATH="$1"
    local MODULE_NAME=$(basename "$MODULE_PATH")

    echo "Calculating coverage for module: $MODULE_NAME"

    # Change to module directory
    cd "$MODULE_PATH"

    # Run tests if test directory exists
    if [ -d "test" ]; then
        flutter test test --coverage

        # Process coverage data
        if [ -f "coverage/lcov.info" ]; then
            lcov --ignore-errors unused --ignore-errors empty --remove coverage/lcov.info \
                '**.g.dart' \
                '**/generated/*' \
                -o coverage/lcov_processed.info

            # Calculate module coverage
            local LINES_HIT=$(grep -E '^LH:' "coverage/lcov_processed.info" | awk -F':' '{ sum += $2 } END { print sum }')
            local LINES_FOUND=$(grep -E '^LF:' "coverage/lcov_processed.info" | awk -F':' '{ sum += $2 } END { print sum }')

            # Add to totals
            TOTAL_LINES_HIT=$((TOTAL_LINES_HIT + LINES_HIT))
            TOTAL_LINES_FOUND=$((TOTAL_LINES_FOUND + LINES_FOUND))

            # Calculate module coverage percentage
            if [ "$LINES_FOUND" -gt 0 ]; then
                local COVERAGE_PERCENTAGE=$((LINES_HIT * 100 / LINES_FOUND))
                # Generate module coverage badge
                curl -s "https://img.shields.io/badge/${MODULE_NAME}_coverage-${COVERAGE_PERCENTAGE}%25-brightgreen" > "$OLDPWD/$WIKI_PATH/coverage_${MODULE_NAME}.svg"
                COVERAGE_DATA="${COVERAGE_DATA}${MODULE_NAME}: ${COVERAGE_PERCENTAGE}%\n"
            else
                curl -s "https://img.shields.io/badge/${MODULE_NAME}_coverage-0%25-red" > "$OLDPWD/$WIKI_PATH/coverage_${MODULE_NAME}.svg"
                COVERAGE_DATA="${COVERAGE_DATA}${MODULE_NAME}: 0%\n"
            fi
        fi
    fi

    # Return to root directory
    cd "$OLDPWD"
}

# Find and process all modules
echo "Searching for modules..."
MODULES_PATH="./modules"
if [ -d "$MODULES_PATH" ]; then
    for MODULE in "$MODULES_PATH"/*/ ; do
        if [ -d "$MODULE" ]; then
            calculate_module_coverage "$MODULE"
        fi
    done
fi

# Also check root project if it has tests
if [ -d "test" ]; then
    calculate_module_coverage "."
fi

# Generate total coverage badge
cd "$WIKI_PATH"
if [ "$TOTAL_LINES_FOUND" -gt 0 ]; then
    TOTAL_COVERAGE_PERCENTAGE=$((TOTAL_LINES_HIT * 100 / TOTAL_LINES_FOUND))
    curl -s "https://img.shields.io/badge/total_coverage-${TOTAL_COVERAGE_PERCENTAGE}%25-brightgreen" > ./total_coverage.svg

    # Create coverage summary file
    echo -e "Total Coverage: ${TOTAL_COVERAGE_PERCENTAGE}%\n\nPer-Module Coverage:\n![${MODULE_NAME} Coverage](coverage_${MODULE_NAME}.svg)\n" > coverage_summary.md
else
    curl -s "https://img.shields.io/badge/total_coverage-0%25-red" > ./total_coverage.svg
    
    echo -e "Total Coverage: 0%\n\nNo coverage data found." > coverage_summary.md
fi

# Commit and push changes
git add --all
git diff-index --quiet HEAD || git commit -m "Update code coverage badges and summary"
git push

echo "Coverage calculation completed!"