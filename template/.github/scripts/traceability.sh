#!/usr/bin/env bash
# Issue traceability: every branch, commit and pull request points to a GitHub issue.
#
#   branch <issue> [type] [slug]  create `<type>/<issue>-<slug>`, linked to the issue on GitHub
#   pr                            open a pull request for the current branch with `Closes #<issue>`
#   check-branch [name]           validate a branch name (pre-push hook; default: current branch)
#   commit-msg <file> [source]    add a `Refs: #<issue>` trailer from the branch (prepare-commit-msg hook)
#   check-pr                      CI: branch name + issue reference in the PR body
#                                 (env: BRANCH, PR_BODY)
#   link-branch                   CI: make a newly pushed branch visible on its issue
#                                 (env: BRANCH, GITHUB_REPOSITORY, GH_TOKEN)
#
# Branch format: <type>/<issue>-<short-description>, lowercase a-z, 0-9 and hyphens only (URL-safe),
# e.g. feat/42-pdf-export. Bot branches (dependabot/, release-please--, claude/, copilot/) are exempt
# from the name rule; Claude and Copilot pull requests must still reference an issue.
set -euo pipefail

TYPES="feat|fix|docs|chore|refactor|perf|test|build|ci|revert"
PATTERN="^($TYPES)/([0-9]+)-[a-z0-9]+(-[a-z0-9]+)*$"
MAX_LEN=60

die() { printf 'traceability: %s\n' "$*" >&2; exit 1; }

current_branch() { git symbolic-ref --quiet --short HEAD 2>/dev/null || true; }

# Branches that are not created by people and therefore not named after an issue.
is_exempt() {
  case "$1" in
    "" | main | master | HEAD | dependabot/* | release-please--* | gh-readonly-queue/* | renovate/*) return 0 ;;
    *) return 1 ;;
  esac
}

is_agent_branch() { case "$1" in claude/* | copilot/*) return 0 ;; *) return 1 ;; esac; }

# Issue number encoded in a branch name (empty if none).
issue_of() {
  local branch="$1"
  if [[ "$branch" =~ ^[a-z]+/([0-9]+)- ]] || [[ "$branch" =~ ^claude/issue-([0-9]+)- ]]; then
    printf '%s' "${BASH_REMATCH[1]}"
  fi
}

slugify() {
  printf '%s' "$1" | sed 's/ä/ae/g; s/Ä/ae/g; s/ö/oe/g; s/Ö/oe/g; s/ü/ue/g; s/Ü/ue/g; s/ß/ss/g' \
    | LC_ALL=C tr '[:upper:]' '[:lower:]' \
    | sed -E 's/^(feat|fix|docs|chore|refactor|perf|test|build|ci|revert)(\([^)]*\))?!?:[[:space:]]*//' \
    | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//' \
    | cut -c1-40 | sed -E 's/-+$//'
}

check_branch() {
  local branch="${1:-$(current_branch)}"
  is_exempt "$branch" && return 0
  is_agent_branch "$branch" && return 0
  if [[ ! "$branch" =~ $PATTERN ]] || [ "${#branch}" -gt "$MAX_LEN" ]; then
    die "branch '$branch' must look like <type>/<issue>-<short-description> (max $MAX_LEN chars),
  type one of: ${TYPES//|/, }; lowercase letters, digits and hyphens only.
  Example: feat/42-pdf-export.   Create one with: make branch ISSUE=42
  Rename the current branch with: git branch -m <new-name>"
  fi
}

cmd_branch() {
  local issue="${1:-}" type="${2:-}" slug="${3:-}" info state labels title
  [[ "$issue" =~ ^[0-9]+$ ]] || die "usage: branch <issue-number> [type] [short-description]"
  command -v gh >/dev/null || die "gh CLI not found: https://cli.github.com"
  info="$(gh issue view "$issue" --json state,labels,title \
    --jq '.state + "\t" + ([.labels[].name] | join(",")) + "\t" + .title')" || die "issue #$issue not found"
  IFS=$'\t' read -r state labels title <<<"$info"
  [ "$state" = OPEN ] || die "issue #$issue is not open"
  if [ -z "$type" ]; then
    case ",$labels," in
      *,bug,*) type=fix ;;
      *,documentation,*) type=docs ;;
      *,task,*) type=chore ;;
      *) type=feat ;;
    esac
  fi
  slug="$(slugify "${slug:-$title}")"
  [ -n "$slug" ] || die "could not derive a description from the issue title - pass one: make branch ISSUE=$issue NAME=short-description"
  local name="$type/$issue-$slug"
  check_branch "$name"
  git fetch --quiet origin main 2>/dev/null || true
  # `gh issue develop` creates the branch on GitHub and lists it under the issue's "Development" section.
  if gh issue develop "$issue" --name "$name" --base main --checkout; then
    printf 'On branch %s (linked to issue #%s)\n' "$name" "$issue"
  else
    printf 'traceability: could not link via GitHub, creating a local branch instead\n' >&2
    git switch -c "$name" origin/main 2>/dev/null || git switch -c "$name"
  fi
}

cmd_pr() {
  local branch issue title template body
  branch="$(current_branch)"
  check_branch "$branch"
  issue="$(issue_of "$branch")"
  [ -n "$issue" ] || die "branch '$branch' does not name an issue"
  title="$(git log --reverse --format=%s origin/main..HEAD 2>/dev/null | head -n1)"
  [ -n "$title" ] || die "no commits on '$branch' yet"
  template="$(git rev-parse --show-toplevel)/.github/pull_request_template.md"
  body="$(sed "s/^Closes #.*/Closes #$issue/" "$template" 2>/dev/null || printf 'Closes #%s\n' "$issue")"
  git push --set-upstream origin "$branch"
  gh pr create --base main --head "$branch" --title "$title" --body "$body"
}

cmd_commit_msg() {
  local file="${1:-}" source="${2:-}" branch issue
  [ -n "$file" ] || die "usage: commit-msg <message-file> [source]"
  case "$source" in merge | squash) return 0 ;; esac
  branch="$(current_branch)"
  issue="$(issue_of "$branch")"
  [ -n "$issue" ] || return 0
  # Already references the issue (e.g. "Closes #42" or an existing trailer)?
  grep -v '^#' "$file" | grep -Eq "#$issue([^0-9]|$)" && return 0
  git interpret-trailers --in-place --trailer "Refs: #$issue" "$file"
}

cmd_check_pr() {
  local branch="${BRANCH:-}" body="${PR_BODY:-}" issue
  [ -n "$branch" ] || die "BRANCH is not set"
  if is_exempt "$branch"; then
    echo "Branch '$branch' is created by automation - skipped."
    return 0
  fi
  check_branch "$branch"
  issue="$(issue_of "$branch")"
  if [ -n "$issue" ]; then
    printf '%s' "$body" | grep -Eiq "(#|/issues/)$issue([^0-9]|$)" \
      || die "the pull request description must reference issue #$issue, e.g. 'Closes #$issue' (or 'Refs #$issue' if it does not finish the issue)"
  else
    printf '%s' "$body" | grep -Eiq "(#|/issues/)[0-9]+" \
      || die "the pull request description must reference an issue, e.g. 'Closes #123'"
  fi
  echo "Branch '$branch' and its pull request reference ${issue:+issue #}${issue:-an issue}."
}

cmd_link_branch() {
  local branch="${BRANCH:-}" repo="${GITHUB_REPOSITORY:-}" issue linked url
  issue="$(issue_of "$branch")"
  [ -n "$issue" ] || { echo "Branch '$branch' names no issue - nothing to link."; return 0; }
  # Branches created from the issue (make branch / "Create a branch") are already listed under "Development".
  linked="$(gh api graphql -F owner="${repo%%/*}" -F name="${repo#*/}" -F number="$issue" -f query='
    query($owner: String!, $name: String!, $number: Int!) {
      repository(owner: $owner, name: $name) {
        issue(number: $number) { linkedBranches(first: 100) { nodes { ref { name } } } }
      }
    }' --jq '.data.repository.issue.linkedBranches.nodes[].ref.name' 2>/dev/null)" \
    || { echo "Issue #$issue not found in $repo - nothing to link."; return 0; }
  if printf '%s\n' "$linked" | grep -qxF "$branch"; then
    echo "Branch '$branch' is already linked to issue #$issue."
    return 0
  fi
  url="${GITHUB_SERVER_URL:-https://github.com}/$repo/tree/$branch"
  gh issue comment "$issue" --repo "$repo" --body "Branch [\`$branch\`]($url) was created for this issue."
}

case "${1:-}" in
  branch) shift; cmd_branch "$@" ;;
  pr) shift; cmd_pr ;;
  check-branch) shift; check_branch "$@" ;;
  commit-msg) shift; cmd_commit_msg "$@" ;;
  check-pr) cmd_check_pr ;;
  link-branch) cmd_link_branch ;;
  *) sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'; exit 2 ;;
esac
