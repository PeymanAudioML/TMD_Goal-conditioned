# Getting Started with TMD

This guide will walk you through running your first TMD training experiment from scratch.

## 📋 Prerequisites

- Python 3.10 or higher
- NVIDIA GPU with CUDA 12.x (recommended) or CPU
- 8GB+ GPU memory (for training)
- ~20GB disk space (for dependencies and datasets)

---

## 🚀 Step 1: Setup Environment

### Option A: Automated Setup (Recommended)

```bash
# Make sure you're in the project directory
cd /mnt/data/Jax/tmd-release

# Run the setup script
./setup_env.sh
```

This will:
- Create a virtual environment in `.venv/`
- Install all dependencies (JAX, Flax, DM Control, etc.)
- Verify GPU availability

### Option B: Manual Setup

```bash
# Create virtual environment
python3.10 -m venv .venv

# Activate it
source .venv/bin/activate

# Install the package
pip install -e .
```

### Verify Installation

```bash
# Activate environment (if not already activated)
source .venv/bin/activate

# Check JAX and GPU
python -c "import jax; print('JAX version:', jax.__version__); print('Devices:', jax.devices())"
```

Expected output:
```
JAX version: 0.4.28
Devices: [cuda(id=0)]  # or [cpu(id=0)] if no GPU
```

---

## 🎯 Step 2: Your First Training Run

### Quick Test (1-2 minutes)

Test that everything works with a very short run:

```bash
# Activate environment
source .venv/bin/activate

# Change to impls directory
cd impls

# Run TMD for 1000 steps (just a test)
python main.py \
  --agent=agents/tmd.py \
  --env_name=antmaze-large-navigate-v0 \
  --run_group=Test \
  --seed=0 \
  --train_steps=1000 \
  --log_interval=500 \
  --eval_interval=1000 \
  --video_episodes=0
```

This will:
1. Download the AntMaze dataset (first time only, ~100-500MB)
2. Initialize the TMD agent
3. Train for 1000 steps (~1-2 minutes)
4. Evaluate once at step 1 and step 1000
5. Save results to `exp/OGBench/Test/`

### What You'll See

```
Downloading dataset... (first run only)
  0%|          | 0/1000 [00:00<?, ?it/s]
Evaluating...
  1%|▏         | 10/1000 [00:05<08:30, 1.94it/s]
...
```

---

## 🏃 Step 3: Real Training

Once the test works, run a proper training session:

### TMD (Main Algorithm)

```bash
cd impls

python main.py \
    --agent=agents/tmd.py \
    --env_name=antmaze-large-navigate-v0 \
    --run_group=Experiment \
    --seed=0 \
    --train_steps=1000000 \
    --log_interval=5000 \
    --eval_interval=100000
```

This takes several hours on GPU.

### CMD (Baseline)

```bash
cd impls

python main.py \
    --agent=agents/cmd.py \
    --env_name=antmaze-large-navigate-v0 \
    --run_group=Experiment \
    --seed=0 \
    --train_steps=1000000 \
    --log_interval=5000 \
    --eval_interval=100000
```

---

## 📊 Step 4: Monitor Training

### Option A: Weights & Biases (Recommended)

Setup W&B for experiment tracking:

```bash
# Activate environment
source .venv/bin/activate

# Login to W&B
wandb login

# Paste your API key when prompted
```

Then run training. Results will appear at: https://wandb.ai

### Option B: Local Logs

Results are saved to `exp/OGBench/{run_group}/{experiment_name}/`:

```bash
# View training logs
cat exp/OGBench/Test/*/train.csv

# View evaluation logs
cat exp/OGBench/Test/*/eval.csv
```

### Option C: Offline W&B

Track experiments offline:

```bash
export WANDB_MODE=offline

# Run training...

# Later, sync to cloud
wandb sync exp/OGBench/Test/*/wandb/
```

---

## 🎮 Using VS Code (Recommended)

If you use VS Code, it's much easier:

### 1. Open Project

```bash
code .
```

### 2. Select Python Interpreter

- Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on Mac)
- Type "Python: Select Interpreter"
- Choose `.venv/bin/python`

### 3. Debug or Run

**Option A: Debug Mode (with breakpoints)**
- Press `F5`
- Select "Debug: TMD Training (AntMaze)"
- Set breakpoints by clicking left of line numbers

**Option B: Quick Run (no debugging)**
- Press `Ctrl+Shift+B`
- Training starts immediately

See [VSCODE_QUICK_REFERENCE.md](VSCODE_QUICK_REFERENCE.md) for more details.

---

## 🔧 Understanding the Arguments

### Essential Arguments

| Argument | Description | Example |
|----------|-------------|---------|
| `--agent` | Algorithm to use | `agents/tmd.py` |
| `--env_name` | Environment/dataset | `antmaze-large-navigate-v0` |
| `--run_group` | Experiment group name | `Experiment` or `Debug` |
| `--seed` | Random seed | `0`, `1`, `2`, etc. |
| `--train_steps` | Training iterations | `1000000` (full), `1000` (test) |

### Logging Arguments

| Argument | Description | Default |
|----------|-------------|---------|
| `--log_interval` | Log metrics every N steps | `5000` |
| `--eval_interval` | Evaluate every N steps | `100000` |
| `--save_interval` | Save checkpoint every N steps | `1000000` |

### View All Arguments

```bash
cd impls
python main.py --help
```

---

## 🤖 Available Algorithms

| Algorithm | File | Description |
|-----------|------|-------------|
| **TMD** ⭐ | `agents/tmd.py` | Temporal Metric Distillation (our method) |
| **CMD** | `agents/cmd.py` | Conservative Metric Distillation (baseline) |
| **GCIQL** | `agents/gciql.py` | Goal-Conditioned IQL |
| **HIQL** | `agents/hiql.py` | Hierarchical IQL |
| **GCIVL** | `agents/gcivl.py` | Goal-Conditioned IVL |
| **GCBC** | `agents/gcbc.py` | Goal-Conditioned Behavioral Cloning |
| **CRL** | `agents/crl.py` | Contrastive RL |
| **QRL** | `agents/qrl.py` | Q-learning RL |

Start with **TMD** (the main contribution) or **CMD** (strong baseline).

---

## 🌍 Available Environments

Common AntMaze environments:

```bash
antmaze-large-navigate-v0      # Large maze, navigation task
antmaze-large-play-v0          # Large maze, diverse goals
antmaze-medium-navigate-v0     # Medium maze, navigation
antmaze-medium-play-v0         # Medium maze, diverse goals
antmaze-umaze-v0               # Small U-shaped maze
```

Other environments (require data generation):
- LocoMaze (custom mazes)
- ManipSpace (robot manipulation)
- PowderWorld (2D particle simulation)
- AntSoccer (ant pushing ball)

---

## 📁 Project Structure

```
tmd-release/
├── impls/              # Main implementation
│   ├── main.py         # Training script ← START HERE
│   ├── agents/         # Algorithm implementations
│   │   ├── tmd.py      # TMD (our method)
│   │   ├── cmd.py      # CMD baseline
│   │   └── ...
│   └── utils/          # Utilities
├── ogbench/            # Environments and datasets
├── data_gen_scripts/   # Data generation
├── exp/                # Experiment outputs (created on first run)
├── .venv/              # Virtual environment (created by setup)
└── setup_env.sh        # Setup script
```

---

## 🎯 Complete Example Workflow

Here's a complete workflow from scratch:

```bash
# 1. Setup (one time)
cd /mnt/data/Jax/tmd-release
./setup_env.sh

# 2. Activate environment
source .venv/bin/activate

# 3. Quick test (1-2 minutes)
cd impls
python main.py \
    --agent=agents/tmd.py \
    --env_name=antmaze-large-navigate-v0 \
    --run_group=Test \
    --train_steps=1000

# 4. Check results
ls -lh ../exp/OGBench/Test/
cat ../exp/OGBench/Test/*/train.csv

# 5. Run full experiment (hours)
python main.py \
    --agent=agents/tmd.py \
    --env_name=antmaze-large-navigate-v0 \
    --run_group=Experiment \
    --seed=0 \
    --train_steps=1000000

# 6. Monitor on W&B
# Go to https://wandb.ai/your-username/OGBench
```

---

## 🐛 Troubleshooting

### "No module named 'agents'"

**Solution**: Make sure you're in the `impls/` directory:
```bash
cd impls
python main.py ...
```

### "CUDA out of memory"

**Solution 1**: Use CPU mode:
```bash
export JAX_PLATFORMS=cpu
python main.py ...
```

**Solution 2**: Reduce memory usage:
```bash
export XLA_PYTHON_CLIENT_PREALLOCATE=false
export XLA_PYTHON_CLIENT_MEM_FRACTION=0.7
python main.py ...
```

### "Dataset not found" or downloading issues

**Solution**: The dataset downloads automatically on first run. If it fails:
1. Check internet connection
2. Try again (downloads are cached)
3. Manually download from D4RL website if needed

### "wandb: ERROR Error communicating with wandb"

**Solution**: Use offline mode:
```bash
export WANDB_MODE=offline
python main.py ...
```

Or disable W&B completely:
```bash
export WANDB_DISABLED=true
python main.py ...
```

### Python version issues

**Solution**: Ensure Python 3.10+:
```bash
python --version  # Should show Python 3.10.x or higher
python3.10 -m venv .venv  # Use specific version
```

---

## 💡 Next Steps

### Run Multiple Seeds

For robust results, run multiple random seeds:

```bash
for seed in 0 1 2; do
    python main.py \
        --agent=agents/tmd.py \
        --env_name=antmaze-large-navigate-v0 \
        --run_group=Experiment \
        --seed=$seed \
        --train_steps=1000000
done
```

### Compare Algorithms

Run TMD vs baselines:

```bash
# TMD
python main.py --agent=agents/tmd.py --run_group=Comparison --seed=0 --train_steps=1000000

# CMD
python main.py --agent=agents/cmd.py --run_group=Comparison --seed=0 --train_steps=1000000

# GCIQL
python main.py --agent=agents/gciql.py --run_group=Comparison --seed=0 --train_steps=1000000
```

### Try Different Environments

```bash
for env in antmaze-large-navigate-v0 antmaze-medium-navigate-v0 antmaze-umaze-v0; do
    python main.py \
        --agent=agents/tmd.py \
        --env_name=$env \
        --run_group=MultiEnv \
        --seed=0 \
        --train_steps=1000000
done
```

---

## 📚 Additional Resources

- **Quick Commands**: [VSCODE_QUICK_REFERENCE.md](VSCODE_QUICK_REFERENCE.md)
- **VS Code Setup**: [.vscode/README.md](.vscode/README.md)
- **Environment Setup**: [SETUP.md](SETUP.md)
- **Paper**: https://tmd-website.github.io/static/pdf/tmd.pdf
- **Project Website**: https://tmd-website.github.io/

---

## 🎓 Summary

**Quickest way to start:**

```bash
./setup_env.sh                    # Setup (one time)
source .venv/bin/activate         # Activate environment
cd impls                          # Go to impls directory
python main.py \                  # Run training
    --agent=agents/tmd.py \
    --env_name=antmaze-large-navigate-v0 \
    --run_group=Test \
    --train_steps=1000
```

That's it! You're now running TMD. 🚀
