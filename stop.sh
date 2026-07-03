#!/bin/zsh

pkill -f llama-server
pkill -f "open-webui.*serve"

if command -v tailscale >/dev/null 2>&1; then
  tailscale serve reset
fi

echo "LAFA stopped."
