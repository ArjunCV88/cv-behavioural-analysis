#!/usr/bin/env bash
set -euo pipefail

echo "============================================================"
echo "  Computer Vision Behavioural Analysis — Environment Setup (conda)"
echo "============================================================"

ENV_NAME="cv-behavioural"
PYTHON_VERSION="3.10"

if ! command -v conda &> /dev/null; then
    echo "conda not found. Install Miniconda or Anaconda first."
    exit 1
fi

if conda env list | awk '{print $1}' | grep -qx "${ENV_NAME}"; then
    echo "Reusing existing conda environment '${ENV_NAME}'"
else
    echo "Creating conda environment '${ENV_NAME}' with Python ${PYTHON_VERSION}..."
    conda create -y -n "${ENV_NAME}" python="${PYTHON_VERSION}"
fi

# shellcheck disable=SC1091
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate "${ENV_NAME}"

python -m pip install --upgrade pip
pip install -r requirements.txt

echo ""
echo "Done."
echo "Activate the environment with:"
echo "  conda activate cv-behavioural"
