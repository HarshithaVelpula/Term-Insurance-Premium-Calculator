#!/bin/bash
cd "$(Term-Insurance-Premium-Calculator "$0")" || exit

while true; do
  # commit only if files changed
  if [ -n "$(git status --porcelain)" ]; then
    git add -A
    git commit -m "Auto update $(date '+%F %T')"
  fi

  # push only if there are unpushed commits (also retries failed pushes)
  if [ -n "$(git log @{u}.. --oneline)" ]; then
    git push
  fi

  sleep 30
done
