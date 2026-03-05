#!/usr/bin/env bash
set -euo pipefail

MODEL="${MLX_MODEL:-mlx-community/Qwen3.5-27B-6bit}"
PORT="${MLX_PORT:-8082}"

echo "Serving ${MODEL} on port ${PORT}"
uv run vllm-mlx serve "${MODEL}" --port "${PORT}" --mllm
