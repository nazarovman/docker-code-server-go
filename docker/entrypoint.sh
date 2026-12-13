#!/bin/sh
set -eu

case "${GITHUB_TOKEN:-}" in
  ""|*[!A-Za-z0-9_]*)
    echo "GITHUB_TOKEN: empty or not valid" >&2
    exit 1
    ;;
esac

case "${GIT_USER_NAME:-}" in
  ""|*[!A-Za-z0-9._[:space:]@-]*)
    echo "GIT_USER_NAME: empty or not valid" >&2
    exit 1
    ;;
esac

case "${GIT_USER_EMAIL:-}" in
  ""|*[!A-Za-z0-9._@+@-]*)
    echo "GIT_USER_EMAIL: empty or not valid" >&2
    exit 1
    ;;
esac

case "${GIT_DEFAULT_BRANCH:-}" in
  ""|*[!A-Za-z0-9._/@-]*)
    echo "GIT_DEFAULT_BRANCH: empty or not valid" >&2
    exit 1
    ;;
esac

git config --global user.name  "${GIT_USER_NAME:-}"
git config --global user.email "${GIT_USER_EMAIL:-}"
git config --global init.defaultBranch "${GIT_DEFAULT_BRANCH:-main}"

if [ -n "${GITHUB_TOKEN:-}" ]; then
    git config --global credential.helper 'cache --timeout=86400'
    echo "protocol=https
host=github.com
username=x-access-token
password=${GITHUB_TOKEN}" | git credential approve
fi

exec "$@"
