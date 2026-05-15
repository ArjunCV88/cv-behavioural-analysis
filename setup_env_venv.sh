#!/usr/bin/env bash
set -euo pipefail

echo "============================================================"
echo "  Computer Vision Behavioural Analysis — Environment Setup (venv)"
echo "============================================================"

ENV_DIR="cv-env"

if [ ! -d "$ENV_DIR" ]; then
    echo "Creating virtual environment in $ENV_DIR..."
    python3 -m venv "$ENV_DIR"
else
    echo "Reusing existing virtual environment at $ENV_DIR"
fi

# shellcheck disable=SC1091
source "$ENV_DIR/bin/activate"

python -m pip install --upgrade pip
pip install -r requirements.txt

echo ""
echo "Done."
echo "Activate the environment with:"
echo "  source cv-env/bin/activate"
