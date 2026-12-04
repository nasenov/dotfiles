#!/bin/sh
set -eu

SERVER_URL="https://vault.bitwarden.eu"

url=$(bw status | jq -r '.serverUrl')

if [ "$url" != "$SERVER_URL" ]; then
  bw config server "$SERVER_URL"
fi

status=$(bw status | jq -r '.status')

if [ "$status" = "unauthenticated" ]; then
  bw login
fi

bw sync
