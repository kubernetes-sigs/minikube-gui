#!/usr/bin/env bash
set -euo pipefail

branch=ci-screenshots
worktree="$RUNNER_TEMP/screenshot-publish"
image="screenshots/pr-${PR_NUMBER}/${PLATFORM}.png"

git worktree add --detach "$worktree" HEAD >&2
git -C "$worktree" config user.name "github-actions[bot]"
git -C "$worktree" config user.email "41898282+github-actions[bot]@users.noreply.github.com"

for attempt in {1..10}; do
    remote_ref=$(git ls-remote --heads origin "refs/heads/$branch")
    remote_sha=${remote_ref%%[[:space:]]*}
    if [ -n "$remote_sha" ]; then
        git -C "$worktree" fetch --no-tags origin "refs/heads/$branch" >&2
        git -C "$worktree" switch --detach FETCH_HEAD >&2
    else
        git -C "$worktree" switch --orphan "$branch" >&2
    fi

    if [ -L "$worktree/screenshots" ] || [ -L "$worktree/$(dirname "$image")" ] || [ -L "$worktree/$image" ]; then
        echo "Screenshot path contains a symbolic link" >&2
        exit 1
    fi
    mkdir -p "$worktree/$(dirname "$image")"
    cp "$SCREENSHOT_PATH" "$worktree/$image"
    git -C "$worktree" add "$image"
    if ! git -C "$worktree" diff --cached --quiet; then
        git -C "$worktree" commit -m "Update $PLATFORM screenshot for PR #$PR_NUMBER" >&2
    fi
    commit=$(git -C "$worktree" rev-parse HEAD)
    if [ "$commit" = "$remote_sha" ] || git -C "$worktree" push origin "HEAD:refs/heads/$branch" >&2; then
        printf 'https://raw.githubusercontent.com/%s/%s/%s\n' "$GITHUB_REPOSITORY" "$commit" "$image"
        exit 0
    fi

    current_ref=$(git ls-remote --heads origin "refs/heads/$branch")
    current_sha=${current_ref%%[[:space:]]*}
    if [ "$current_sha" = "$remote_sha" ]; then
        echo "Failed to push screenshot to $branch" >&2
        exit 1
    fi
    echo "Screenshot branch changed; retrying ($attempt/10)" >&2
done

echo "Failed to publish screenshot after concurrent updates" >&2
exit 1
