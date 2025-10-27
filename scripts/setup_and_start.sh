#!/usr/bin/env bash
set -euo pipefail

# Bootstrap dependencies and run the Phaser dev server using the local node_modules
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if ! command -v node >/dev/null 2>&1; then
    echo "[setup] Node.js is required (>=16). Please install it from https://nodejs.org/." >&2
    exit 1
fi

NODE_MAJOR="$(node -v | sed -n 's/^v\([0-9]\+\).*/\1/p')"
if [[ -n "$NODE_MAJOR" && "$NODE_MAJOR" -lt 16 ]]; then
    echo "[setup] Detected Node $(node -v). Please upgrade to Node.js 16 or newer." >&2
    exit 1
fi

if ! command -v npm >/dev/null 2>&1; then
    echo "[setup] npm is required. It is normally bundled with Node.js." >&2
    exit 1
fi

echo "[setup] Installing project dependencies into ./node_modules ..."
npm install

export NODE_ENV=development
export PATH="$ROOT_DIR/node_modules/.bin:$PATH"

echo "[setup] Starting Phaser development server on http://localhost:8080/"
exec webpack serve --mode development
