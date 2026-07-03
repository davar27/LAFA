

#!/bin/zsh
set -e

MODEL_DIR="$HOME/Desktop/LAFA/models"
MODEL_FILE="$MODEL_DIR/Gemma-4-E4B-Uncensored-HauhauCS-Aggressive-Q4_K_M.gguf"
MMPROJ_FILE="$MODEL_DIR/mmproj-Gemma-4-E4B-Uncensored-HauhauCS-Aggressive-f16.gguf"

MODEL_URL="https://huggingface.co/HauhauCS/Gemma-4-E4B-Uncensored-HauhauCS-Aggressive/resolve/main/Gemma-4-E4B-Uncensored-HauhauCS-Aggressive-Q4_K_M.gguf?download=true"
MMPROJ_URL="https://huggingface.co/HauhauCS/Gemma-4-E4B-Uncensored-HauhauCS-Aggressive/resolve/main/mmproj-Gemma-4-E4B-Uncensored-HauhauCS-Aggressive-f16.gguf?download=true"

if ! command -v brew >/dev/null 2>&1; then
  echo "installing Homebrew."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"

fi

echo "Installing llama.cpp..."
brew install llama.cpp

echo "Installing uv for Open WebUI..."
brew install uv

mkdir -p "$MODEL_DIR"
mkdir -p "$HOME/.open-webui"

if [[ ! -f "$MODEL_FILE" ]]; then
  echo "Downloading the sample GGUF model. This download is about 5.34 GB..."
  curl -L --fail --progress-bar "$MODEL_URL" -o "$MODEL_FILE"
else
  echo "The sample model is already downloaded."
fi

if [[ ! -f "$MMPROJ_FILE" ]]; then
  echo "Downloading the vision projector. This download is about 990 MB..."
  curl -L --fail --progress-bar "$MMPROJ_URL" -o "$MMPROJ_FILE"
else
  echo "The vision projector is already downloaded."
fi

if ! command -v tailscale >/dev/null 2>&1; then
  echo "Opening the official Tailscale download page..."
  open "https://tailscale.com/download/mac"
  echo "Install Tailscale and sign in if you want remote access."
fi

echo
echo "LAFA installation is complete."
echo "Run start.sh to start your local AI."
