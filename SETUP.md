# Environment Setup Guide

## Requirements
- Python 3.10 or higher
- CUDA 12.x (for GPU support on Linux)
- At least 8GB GPU memory (recommended for training)

## Installation Options

### Option 1: Using UV (Recommended - Fast)

UV is a fast Python package manager. Install it first if you don't have it:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Then create and activate the environment:

```bash
# Create virtual environment
uv venv .venv

# Activate the environment
source .venv/bin/activate  # On Linux/Mac
# Or on Windows: .venv\Scripts\activate

# Install the package and dependencies
uv pip install -e .
```

### Option 2: Using pip with virtual environment

```bash
# Create virtual environment
python3.10 -m venv .venv

# Activate the environment
source .venv/bin/activate  # On Linux/Mac
# Or on Windows: .venv\Scripts\activate

# Upgrade pip
pip install --upgrade pip

# Install the package (this will install all dependencies from pyproject.toml)
pip install -e .
```

### Option 3: Using conda/mamba

```bash
# Create conda environment
conda create -n ogcrl python=3.10

# Activate the environment
conda activate ogcrl

# Install the package
pip install -e .
```

## Platform-Specific Notes

### Linux (with NVIDIA GPU)
The project will automatically install:
- JAX 0.4.28 with CUDA 12 support
- cuDNN 8.9
- CUDA CUPTI and CUSOLVER libraries

Make sure you have CUDA 12.x drivers installed on your system.

### macOS
The project will install CPU-only JAX (0.4.28).

### Verifying Installation

After installation, verify that JAX is working correctly:

```bash
python -c "import jax; print(f'JAX version: {jax.__version__}'); print(f'Devices: {jax.devices()}')"
```

For GPU systems, you should see CUDA devices listed.

## Dependencies Overview

Key dependencies installed:
- **JAX/Flax**: Core ML framework (0.4.28 / 0.9.0)
- **Distrax**: Probability distributions (0.1.5)
- **Optax**: Optimization library (0.2.2)
- **DM Control**: MuJoCo-based environments (1.0.27)
- **Gym/Gymnasium**: RL environment APIs (0.24.1 / 1.0.0)
- **Weights & Biases**: Experiment tracking (0.19.11+)
- **Matplotlib**: Visualization (3.9.2)
- **MoviePy**: Video generation (1.0.3)

## Troubleshooting

### CUDA Issues
If you encounter CUDA-related errors:
1. Verify CUDA 12.x is installed: `nvcc --version`
2. Check GPU availability: `nvidia-smi`
3. Try installing JAX manually: `pip install "jax[cuda12]" -f https://storage.googleapis.com/jax-releases/jax_cuda_releases.html`

### Import Errors
If you get import errors for `ogbench`, the project depends on it. Install it:
```bash
pip install ogbench
```

### MuJoCo/DM Control Issues
DM Control requires MuJoCo. It should install automatically, but if you have issues:
1. Ensure you have OpenGL libraries: `sudo apt-get install libgl1-mesa-glx libglew-dev` (Linux)
2. Check MuJoCo installation: `python -c "import dm_control"`

## Next Steps

After setup, you can:
1. Check the main training script: `python main.py --help`
2. Review example configurations in the repository
3. Set up Weights & Biases: `wandb login`
