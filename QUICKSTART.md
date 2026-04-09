# Quick Start Guide

## 1. Automated Setup (Recommended)

Simply run the setup script:

```bash
./setup_env.sh
```

This will:
- Check Python version (3.10+ required)
- Create a virtual environment in `.venv/`
- Install all dependencies from `pyproject.toml`
- Verify JAX installation and GPU availability

## 2. Activate Environment

After setup, activate the environment:

```bash
source .venv/bin/activate
```

## 3. Verify Installation

Check that everything is working:

```bash
# Test JAX installation
python -c "import jax; print('JAX version:', jax.__version__); print('Devices:', jax.devices())"

# Test other key imports
python -c "import flax, distrax, optax, dm_control; print('All imports successful!')"
```

## 4. Login to Weights & Biases (Optional)

If you want to track experiments:

```bash
wandb login
```

## 5. Run the Code

Check what's available:

```bash
python main.py --help
```

## Environment Variables

You may want to set these environment variables:

```bash
# For JAX memory preallocation (optional)
export XLA_PYTHON_CLIENT_PREALLOCATE=false

# For CUDA device selection (if you have multiple GPUs)
export CUDA_VISIBLE_DEVICES=0

# For Weights & Biases (optional)
export WANDB_PROJECT=tmd-experiments
export WANDB_ENTITY=your-username
```

You can add these to your `.bashrc` or `.zshrc` for persistence, or create a `.env` file.

## Deactivating Environment

When you're done:

```bash
deactivate
```

## Troubleshooting

### "Command not found: ./setup_env.sh"
Make the script executable:
```bash
chmod +x setup_env.sh
```

### CUDA Errors
Ensure you have CUDA 12.x installed:
```bash
nvcc --version
nvidia-smi
```

### Memory Issues
If you run out of GPU memory, try:
```bash
export XLA_PYTHON_CLIENT_PREALLOCATE=false
export XLA_PYTHON_CLIENT_MEM_FRACTION=0.8
```

For more detailed setup instructions, see [SETUP.md](SETUP.md).
