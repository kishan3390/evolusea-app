#!/usr/bin/env bash

# Function to make GitHub API calls
fetch_github_data() {
    local endpoint="$1"
    echo "DEBUG: Calling fetch_github_data with endpoint: $endpoint" >&2
    curl -H "Authorization: token $GITHUB_ACCESS_TOKEN" \
        "https://api.github.com/repos/$GITHUB_REPO_OWNER/$GITHUB_REPO_NAME/$endpoint"
}

main() {
    echo "DEBUG: Entering main function" >&2
    
    Red=$'\e[31m'
    Green=$'\e[32m'
    Magenta=$'\e[35m'
    Cyan=$'\e[36m'
    Default=$'\e[0m'

    echo "DEBUG: Starting main function" >&2
    APPS_COUNT="$MONOREPO_APPS_COUNT"
    echo "DEBUG: APPS_COUNT=$APPS_COUNT" >&2

    if [ -z "$BITRISEIO_GIT_BRANCH_DEST" ]; then
        echo "DEBUG: No BITRISEIO_GIT_BRANCH_DEST" >&2
        if [ -z "$BITRISE_GIT_COMMIT" ]; then
            echo "${Red}No commit hash provided.${Default}"
            for INDEX in $(seq 0 $(($APPS_COUNT-1)))
            do
                envman add --key "BUILD_APP_$INDEX" --value true
                echo "${Green}BUILD_APP_$INDEX: true ${Default}"
            done
            echo "DEBUG: Exiting main function (no commit hash)" >&2
            return 0
        fi 
        # Get closed pull request list
        echo "${Magenta}Fetching pull requests..."
        CLOSED_PULLS=$(fetch_github_data "pulls?state=closed")
        echo "${Default}"              

        # Check if there are any pull requests
        if [ -z "$CLOSED_PULLS" ]; then
            echo "${Red}Not found any pull requests.${Default}"
            echo "DEBUG: Exiting main function (no pull requests)" >&2
            return 1
        fi

        # Find pull request number with commit hash
        echo "${Magenta}Looking for pull request with commit hash:  $BITRISE_GIT_COMMIT ${Default}"
        PULL_REQUEST_NUMBER=$(echo "$CLOSED_PULLS" | jq -r ".[] | select(.merge_commit_sha == \"$BITRISE_GIT_COMMIT\") | .number")

        if [ -z "$PULL_REQUEST_NUMBER" ]; then
            echo "${Red}Pull request with commit hash: $BITRISE_GIT_COMMIT ${Default} not found."
            echo "DEBUG: Exiting main function (PR not found)" >&2
            return 1
        fi

        echo "${Green}Found pull request number: $PULL_REQUEST_NUMBER ${Default}"
    else
        echo "DEBUG: Using BITRISEIO_GIT_BRANCH_DEST" >&2
        PULL_REQUEST_NUMBER=$BITRISE_PULL_REQUEST
        echo "${Green}Pull request number: $PULL_REQUEST_NUMBER ${Default}"
    fi

    # Get pull request files
    PAGE_NUMBER=1
    CHANGED_FILES=""
    while : ; do
        echo "${Magenta}Fetching pull request files..."
        PULL_REQUEST_FILES=$(fetch_github_data "pulls/$PULL_REQUEST_NUMBER/files?per_page=100&page=$PAGE_NUMBER")
        echo "${Default}"

        if [ $(jq length <<< "$PULL_REQUEST_FILES") -eq 0 ]; then
            echo "DEBUG: No more files to fetch" >&2
            break;
        fi

        CHANGED_FILES+=$(jq -r '.[] | .filename' <<< "$PULL_REQUEST_FILES")
        ((PAGE_NUMBER++))
    done 

    echo "${Magenta}Files that have been changed:${Default}"
    echo "$CHANGED_FILES"

    # Create patterns for specified paths
    for INDEX in $(seq 0 $(($APPS_COUNT-1)))
    do 
        TRIGGER_PATHS_NAME="TRIGGER_PATHS_APP_$INDEX"
        VAR_NAME="PATH_PATTERN_APP_$INDEX"
        VALUE=$(ruby -e "puts ENV['$TRIGGER_PATHS_NAME'].to_s.strip.split('\n').map { |e| e.gsub('/', '\\/') }.join('|') ")
        
        eval "$VAR_NAME=\"$VALUE\""
    done

    # Check if there are changes in specified paths
    for INDEX in $(seq 0 $(($APPS_COUNT-1)))
    do
        echo "${Magenta}Checking if there are changes in specified paths...${Default}"
        PATTERN_NAME="PATH_PATTERN_APP_$INDEX"
        echo $CHANGED_FILES | grep -E "${!PATTERN_NAME}"
        STATUS=$?

        if [ $STATUS = 1 ]; then
            # If there are no changes in specified paths, set build flags to false
            echo "${Cyan}No changes in specified paths${Default}"

            envman add --key "BUILD_APP_$INDEX" --value false
            echo "${Green}BUILD_APP_$INDEX: false ${Default}"
        else 
            # If there are changes in specified paths, set build flags to true
            echo "${Cyan}Found changes in specified paths${Default}"
            
            envman add --key "BUILD_APP_$INDEX" --value true
            echo "${Green}BUILD_APP_$INDEX: true ${Default}"
        fi

    done
    echo "DEBUG: Exiting main function (success)" >&2
}

# Only call main if this script is being executed directly (not sourced)
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    main "$@"
fi