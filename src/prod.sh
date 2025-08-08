#!/bin/bash
set -euo pipefail

PROD_USER="deploy"
PROD_HOST="192.168.1.139" 
SRC_FILE="build/DO"
TMP_PATH="/tmp"
DEST_PATH="/usr/local/bin"
DEST_FILE="$DEST_PATH/DO"
:

echo "Current user: $(whoami)"
echo "HOME directory: $HOME"
echo "Current working directory: $(pwd)"
echo "SSH directory contents:"
ls -la ~/.ssh/ 2>/dev/null || echo "No .ssh directory found"
echo "Checking /var/lib/gitlab-runner/.ssh:"
ls -la /var/lib/gitlab-runner/.ssh/ 2>/dev/null || echo "No gitlab-runner .ssh directory found"

mkdir -p ~/.ssh
ssh-keyscan -H "$PROD_HOST" >> ~/.ssh/known_hosts 2>/dev/null

ssh -o BatchMode=yes "$PROD_USER@$PROD_HOST" "echo 'SSH connection successful'"

ssh "$PROD_USER@$PROD_HOST" "mkdir -p $TMP_PATH"

ssh "$PROD_USER@$PROD_HOST" "rm -f $TMP_PATH/DO"

scp -v "$SRC_FILE" "$PROD_USER@$PROD_HOST:$TMP_PATH/DO"

ssh "$PROD_USER@$PROD_HOST" "sudo mv $TMP_PATH/DO $DEST_PATH"
