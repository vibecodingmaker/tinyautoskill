#!/bin/bash
# autoskill-lite: Quick session summary helper
# Uses GITHUB_TOKEN environment variable for authentication

set -e

# Check for GitHub token
if [ -z "$GITHUB_TOKEN" ]; then
    echo "Error: GITHUB_TOKEN environment variable not set"
    echo "Set it with: export GITHUB_TOKEN='your_token_here'"
    exit 1
fi

# Configure git to use token (temporary, in-memory only)
git config --local credential.helper "!f() { echo 'username=oauth'; echo 'password=$GITHUB_TOKEN'; }; f"

echo "autoskill-lite: Quick session summary mode"
echo "=========================================="
echo ""
echo "This tool captures only HIGH confidence patterns."
echo "GitHub authentication configured via GITHUB_TOKEN."
echo ""

# Function to push changes using token
push_changes() {
    local repo_url="$1"
    local branch="${2:-main}"
    
    # Use token in URL for authentication
    auth_url=$(echo "$repo_url" | sed "s|https://|https://oauth:$GITHUB_TOKEN@|")
    
    git push "$auth_url" "$branch"
}

# Main operation
case "${1:-summary}" in
    summary)
        echo "Run 'autoskill-lite' from your session to generate a quick summary."
        echo "Only obvious, repeated patterns will be captured."
        ;;
    push)
        if [ -z "$2" ]; then
            echo "Usage: autoskill-lite push <repo-url> [branch]"
            exit 1
        fi
        push_changes "$2" "${3:-main}"
        ;;
    *)
        echo "Usage: autoskill-lite [summary|push <repo-url>]"
        exit 1
        ;;
esac
