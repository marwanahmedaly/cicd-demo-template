#!/bin/sh
# Use: sh scripts/deploy.sh <staging|production> <package> <build number>
set -eu
site="/deploy/$1"
mkdir -p "$site"
# Remember what is live now, so we can go back to it.
readlink "$site/current" > "$site/previous" || true
# Unpack the package into its own release folder.
rm -rf "$site/releases/$3"
mkdir -p "$site/releases/$3"
tar -xzf "$2" -C "$site/releases/$3"
# Point "current" at the new release.
ln -sfn "releases/$3" "$site/current"
echo "Deployed build $3 to $1"
