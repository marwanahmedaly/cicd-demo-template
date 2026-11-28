#!/bin/sh
# Use: sh scripts/rollback.sh <staging|production>
set -eu
site="/deploy/$1"
previous=$(cat "$site/previous")
if [ -n "$previous" ]; then
  ln -sfn "$previous" "$site/current"
  echo "Rolled $1 back to $previous"
else
  rm -f "$site/current"
  echo "There was no earlier release, so $1 is empty again"
fi
