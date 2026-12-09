#!/bin/bash

echo "================"

git config --global user.name "${GITBUBACTOR}"
git config --global user.email "${INPUT_EMAIL}"
git config --global user.safe.directory /github/workspace

python3 /urs/bin/feed.py
git add -A && git commit -m "update Feed"
git push --set-upstream origin main

echo "================"
