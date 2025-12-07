#!/bin/bash
set -e

# Logging
exec > /root/onstart.log 2>&1

apt update -y
apt install -y git curl wget

# Install uv
if ! command -v uv &> /dev/null; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
  echo 'export PATH="$HOME/.local/bin:$PATH"' >> /root/.bashrc
fi
export PATH="$HOME/.local/bin:$PATH"

# Create venvs
mkdir -p /root/venvs

# llm-dev
if [ ! -d "/root/venvs/llm-dev" ]; then
  uv venv /root/venvs/llm-dev
fi
source /root/venvs/llm-dev/bin/activate
uv pip install transformers accelerate sentencepiece datasets
uv pip install langchain langchain-community chromadb faiss-cpu
deactivate

# vllm
if [ ! -d "/root/venvs/vllm" ]; then
  uv venv /root/venvs/vllm
fi
source /root/venvs/vllm/bin/activate
uv pip install vllm "transformers[torch]" accelerate
deactivate
