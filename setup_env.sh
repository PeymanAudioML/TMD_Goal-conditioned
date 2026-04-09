#!/bin/bash

# Environment Setup Script for TMD Release
# This script sets up the Python environment for running the TMD reinforcement learning code

set -e  # Exit on error

echo "========================================="
echo "TMD Environment Setup"
echo "========================================="
echo ""

# Check Python version
PYTHON_VERSION=$(python3 --version 2>&1 | grep -oP '\d+\.\d+' | head -1)
REQUIRED_VERSION="3.10"

if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$PYTHON_VERSION" | sort -V | head -n1)" != "$REQUIRED_VERSION" ]; then
    echo "Error: Python 3.10 or higher is required. Found Python $PYTHON_VERSION"
    exit 1
fi

echo "✓ Python version check passed ($PYTHON_VERSION)"
echo ""

# Check if UV is available
if command -v uv &> /dev/null; then
    echo "✓ UV package manager found"
    USE_UV=true
else
    echo "UV not found. Using pip instead."
    echo "For faster installation, install UV: curl -LsSf https://astral.sh/uv/install.sh | sh"
    USE_UV=false
fi
echo ""

# Create virtual environment
if [ ! -d ".venv" ]; then
    echo "Creating virtual environment..."
    if [ "$USE_UV" = true ]; then
        uv venv .venv
    else
        python3 -m venv .venv
    fi
    echo "✓ Virtual environment created"
else
    echo "✓ Virtual environment already exists"
fi
echo ""

# Activate virtual environment
echo "Activating virtual environment..."
source .venv/bin/activate
echo "✓ Virtual environment activated"
echo ""

# Upgrade pip if using pip
if [ "$USE_UV" = false ]; then
    echo "Upgrading pip..."
    pip install --upgrade pip
    echo "✓ Pip upgraded"
    echo ""
fi

# Install the package
echo "Installing TMD package and dependencies..."
if [ "$USE_UV" = true ]; then
    uv pip install -e .
else
    pip install -e .
fi
echo "✓ Package and dependencies installed"
echo ""

# Verify installation
echo "Verifying installation..."
python -c "import jax; print(f'JAX version: {jax.__version__}'); print(f'Available devices: {jax.devices()}')"
echo ""

# Check for GPU
if python -c "import jax; exit(0 if any('gpu' in str(d).lower() or 'cuda' in str(d).lower() for d in jax.devices()) else 1)" 2>/dev/null; then
    echo "✓ GPU detected and available"
else
    echo "⚠ No GPU detected - running on CPU"
fi
echo ""

echo "========================================="
echo "Setup Complete!"
echo "========================================="
echo ""
echo "To activate the environment in the future, run:"
echo "  source .venv/bin/activate"
echo ""
echo "To verify the installation, run:"
echo "  python -c 'import jax; print(jax.devices())'"
echo ""
