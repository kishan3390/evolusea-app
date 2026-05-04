#!/usr/bin/env bash

# Color definitions for test output
readonly TEST_RED=$'\e[31m'
readonly TEST_GREEN=$'\e[32m'
readonly TEST_DEFAULT=$'\e[0m'

# Test counter
TESTS_PASSED=0
TESTS_FAILED=0

# Mock GitHub API responses
mock_closed_pulls='[
  {
    "number": 123,
    "merge_commit_sha": "abc123"
  }
]'

mock_pr_files='[
  {
    "filename": "modules/app1/file1.txt"
  },
  {
    "filename": "modules/app2/file2.txt"
  }
]'

# Source the script after defining the mock
echo "DEBUG: Sourcing bitrise_detect_changes.sh" >&2
source bitrise_detect_changes.sh
echo "DEBUG: Finished sourcing bitrise_detect_changes.sh" >&2

# Mock the fetch_github_data function
fetch_github_data() {
    local endpoint="$1"
    echo "DEBUG: Mock fetch_github_data called with endpoint: $endpoint" >&2
    
    if [[ "$endpoint" == *"pulls?state=closed"* ]]; then
        echo "DEBUG: Returning mock_closed_pulls" >&2
        printf '%s' "$mock_closed_pulls"
    elif [[ "$endpoint" == *"pulls/123/files"* ]] || [[ "$endpoint" == *"pulls/456/files"* ]]; then
        # Extract page number from endpoint
        if [[ "$endpoint" =~ page=([0-9]+) ]]; then
            local page_num="${BASH_REMATCH[1]}"
            if [ "$page_num" = "1" ]; then
                echo "DEBUG: Returning mock_pr_files for page 1" >&2
                printf '%s' "$mock_pr_files"
            else
                echo "DEBUG: Returning empty array for page $page_num" >&2
                printf '%s' "[]"
            fi
        else
            echo "DEBUG: No page number found, returning mock_pr_files" >&2
            printf '%s' "$mock_pr_files"
        fi
    else
        echo "DEBUG: Returning empty array" >&2
        printf '%s' "[]"
    fi
}

export -f fetch_github_data

# Test helper functions
run_test() {
    local test_name="$1"
    local expected_output="$2"
    
    echo "Running test: $test_name"
    echo "DEBUG: Setting up test environment" >&2
    
    # Reset FILES_RETURNED flag for each test
    export FILES_RETURNED=false
    
    # Run the test command and capture output
    local actual_output
    echo "DEBUG: About to call main function" >&2
    
    # Run main and capture its output
    actual_output=$(main)
    local exit_code=$?
    
    echo "DEBUG: Main function completed with exit code: $exit_code" >&2
    
    # Compare with expected output
    if [[ "$actual_output" == *"$expected_output"* ]] && [ $exit_code -eq 0 ]; then
        echo "${TEST_GREEN}✓ Test passed: $test_name${TEST_DEFAULT}"
        ((TESTS_PASSED++))
    else
        echo "${TEST_RED}✗ Test failed: $test_name${TEST_DEFAULT}"
        echo "Expected: $expected_output"
        echo "Got: $actual_output"
        echo "Exit code: $exit_code"
        ((TESTS_FAILED++))
    fi
    echo "---"
}

# Test cases
test_no_commit_hash() {
    # Test when no commit hash is provided
    unset BITRISEIO_GIT_BRANCH_DEST
    unset BITRISE_GIT_COMMIT
    export MONOREPO_APPS_COUNT=2
    
    run_test "No commit hash" \
        "No commit hash provided."
}

test_pr_from_branch() {
    # Test getting PR number from branch
    export BITRISEIO_GIT_BRANCH_DEST="main"
    export BITRISE_PULL_REQUEST="456"
    export MONOREPO_APPS_COUNT=2
    export TRIGGER_PATHS_APP_0="modules/app1"
    export TRIGGER_PATHS_APP_1="modules/app2"
    
    run_test "PR from branch" \
        "Pull request number: 456"
}

test_pr_from_commit() {
    # Test getting PR number from commit hash
    unset BITRISEIO_GIT_BRANCH_DEST
    export BITRISE_GIT_COMMIT="abc123"
    export MONOREPO_APPS_COUNT=2
    export TRIGGER_PATHS_APP_0="modules/app1"
    export TRIGGER_PATHS_APP_1="modules/app2"
    
    run_test "PR from commit" \
        "Found pull request number: 123"
}

# Run all tests
echo "Starting tests..."
echo "---"

# Run test cases
test_no_commit_hash
test_pr_from_branch
test_pr_from_commit

# Print test summary
echo "Test Summary:"
echo "${TEST_GREEN}Passed: $TESTS_PASSED${TEST_DEFAULT}"
echo "${TEST_RED}Failed: $TESTS_FAILED${TEST_DEFAULT}"

# Exit with appropriate status
if [ $TESTS_FAILED -eq 0 ]; then
    exit 0
else
    exit 1
fi 