#!/bin/bash
echo "[INFO] Installing Ollama..."
curl -fsSL https://ollama.com/install.sh | sh

echo "[INFO] Waiting for Ollama..."
until command -v ollama >/dev/null 2>&1; do sleep 1; done

export OLLAMA_ORIGINS=*
nohup ollama serve > /workspace/ollama.log 2>&1 &

sleep 10
ollama pull llama3

echo "[INFO] Ready."
tail -f /dev/null
