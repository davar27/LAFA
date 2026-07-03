#!/bin/zsh

cd "$HOME/Desktop/LAFA/models" || exit 1

llama-server \
  -m "Gemma-4-E4B-Uncensored-HauhauCS-Aggressive-Q4_K_M.gguf" \
  --mmproj "mmproj-Gemma-4-E4B-Uncensored-HauhauCS-Aggressive-f16.gguf" \
  --jinja \
  -ngl 99 \
  -fa on \
  --ctx-size 50000 \
  --parallel 1 \
  --host 127.0.0.1 \
  --port 8080 &

DATA_DIR="$HOME/.open-webui" \
OPENAI_API_BASE_URL="http://127.0.0.1:8080/v1" \
OPENAI_API_KEY="local-ai" \
uvx --python 3.11 open-webui@latest serve \
  --host 127.0.0.1 \
  --port 3000 &

sleep 15

if command -v tailscale >/dev/null 2>&1; then
  tailscale serve --bg http://127.0.0.1:3000
else
  echo "Tailscale is not installed, so LAFA is available only on this Mac."
fi

open "http://127.0.0.1:3000"

wait
