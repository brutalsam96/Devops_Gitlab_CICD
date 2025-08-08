#!/bin/bash
set -euo pipefail

PROD_USER="deploy"
PROD_HOST="192.168.1.139" 
SRC_FILE="build/DO"
TMP_PATH="/tmp"
DEST_PATH="/usr/local/bin"
DEST_FILE="$DEST_PATH/DO"

mkdir -p ~/.ssh
ssh-keyscan -H "$PROD_HOST" >> ~/.ssh/known_hosts 2>/dev/null

ssh -o BatchMode=yes "$PROD_USER@$PROD_HOST" "echo 'SSH connection successful'"

ssh "$PROD_USER@$PROD_HOST" "mkdir -p $TMP_PATH"

ssh "$PROD_USER@$PROD_HOST" "rm -f $TMP_PATH/DO"

scp -v "$SRC_FILE" "$PROD_USER@$PROD_HOST:$TMP_PATH/DO"

ssh "$PROD_USER@$PROD_HOST" "sudo mv $TMP_PATH/DO $DEST_PATH"
