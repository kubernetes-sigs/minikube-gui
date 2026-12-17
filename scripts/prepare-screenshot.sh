#!/usr/bin/env bash
set -euo pipefail

case "$WORKFLOW_PATH" in
    .github/workflows/linux.yml)
        platform=linux
        label='Linux (Ubuntu 22.04)'
        artifact=minikube-gui-screenshot
        ;;
    .github/workflows/macos.yml)
        platform=macos
        label='macOS 15 (Apple Silicon)'
        artifact=minikube-gui-screenshot-macos-arm64
        ;;
    .github/workflows/windows.yml)
        platform=windows
        label='Windows Server 2022'
        artifact=minikube-gui-screenshot-windows
        ;;
    *)
        echo "Unexpected source workflow: $WORKFLOW_PATH" >&2
        exit 1
        ;;
esac

if [[ ! "$RUN_ID" =~ ^[0-9]+$ || ! "$HEAD_SHA" =~ ^[0-9a-f]{40}$ ]]; then
    echo "Invalid workflow run ID or head SHA" >&2
    exit 1
fi

pr_number=$(gh api --method GET "repos/$GITHUB_REPOSITORY/pulls" \
    -f state=open -f "head=$HEAD_OWNER:$HEAD_BRANCH" -F per_page=100 --paginate --slurp |
    jq -r --arg repository "$GITHUB_REPOSITORY" --arg head_repository "$HEAD_REPOSITORY" \
        --arg branch "$HEAD_BRANCH" --arg sha "$HEAD_SHA" \
        '[.[][] | select(.base.repo.full_name == $repository and .head.repo.full_name == $head_repository
            and .head.ref == $branch and .head.sha == $sha)] |
         if length == 1 then .[0].number
         elif length == 0 then empty
         else error("Multiple open pull requests match the workflow run") end')
if [ -z "$pr_number" ]; then
    echo "No open pull request matches this run's current head; skipping."
    exit 0
fi
if [[ ! "$pr_number" =~ ^[0-9]+$ ]]; then
    echo "Invalid pull request number" >&2
    exit 1
fi

artifact_id=$(gh api "repos/$GITHUB_REPOSITORY/actions/runs/$RUN_ID/artifacts?per_page=100" --paginate --slurp |
    jq -r --arg name "$artifact" \
        '[.[] | .artifacts[] | select(.name == $name and .expired == false and .size_in_bytes <= 10485760)] |
         sort_by(.created_at) | last | .id // empty')
if [[ ! "$artifact_id" =~ ^[0-9]+$ ]]; then
    echo "No available screenshot artifact under the size limit" >&2
    exit 1
fi

archive="$RUNNER_TEMP/screenshot.zip"
image="$RUNNER_TEMP/screenshot/main-window.png"
gh api "repos/$GITHUB_REPOSITORY/actions/artifacts/$artifact_id/zip" > "$archive"
if [ "$(wc -c < "$archive")" -gt 10485760 ] || [ "$(unzip -Z1 "$archive")" != "main-window.png" ]; then
    echo "Invalid screenshot archive" >&2
    exit 1
fi
mkdir -p "$(dirname "$image")"
unzip -p "$archive" main-window.png | head -c 10485761 > "$image"
if [ "$(wc -c < "$image")" -gt 10485760 ] ||
    [ "$(od -An -tx1 -N8 "$image" | tr -d ' \n')" != 89504e470d0a1a0a ]; then
    echo "Invalid screenshot PNG" >&2
    exit 1
fi

{
    echo "pr-number=$pr_number"
    echo "head-sha=$HEAD_SHA"
    echo "platform=$platform"
    echo "platform-label=$label"
} >> "$GITHUB_OUTPUT"
