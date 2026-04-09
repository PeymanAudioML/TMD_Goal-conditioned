# Project Overview - TMD Release

Quick reference guide to understand the project structure and workflow.

---

## 📁 Directory Structure

```
tmd-release/
│
├── 📖 Documentation (START HERE!)
│   ├── START_HERE.md                    ← Begin here (3-step quick start)
│   ├── GETTING_STARTED.md               ← Detailed getting started guide
│   ├── VSCODE_QUICK_REFERENCE.md        ← VS Code keyboard shortcuts
│   ├── QUICKSTART.md                    ← Environment setup quick guide
│   ├── SETUP.md                         ← Detailed installation guide
│   └── README.md                        ← Project description
│
├── 🔧 Setup Files
│   ├── setup_env.sh                     ← Run this first! (setup script)
│   ├── pyproject.toml                   ← Python dependencies
│   └── .env.example                     ← Environment variables template
│
├── 💻 VS Code Configuration
│   └── .vscode/
│       ├── launch.json                  ← Debug configurations (F5)
│       ├── tasks.json                   ← Build tasks (Ctrl+Shift+B)
│       ├── settings.json                ← Workspace settings
│       └── README.md                    ← VS Code guide
│
├── 🤖 Main Implementation
│   └── impls/
│       ├── main.py                      ← Training script (ENTRY POINT)
│       ├── agents/                      ← Algorithm implementations
│       │   ├── tmd.py                   ← TMD (our method) ⭐
│       │   ├── cmd.py                   ← CMD baseline
│       │   ├── gciql.py                 ← GCIQL baseline
│       │   ├── hiql.py                  ← HIQL baseline
│       │   └── ...                      ← Other baselines
│       └── utils/                       ← Training utilities
│
├── 🌍 Environments & Datasets
│   └── ogbench/
│       ├── locomaze/                    ← AntMaze environments
│       ├── manipspace/                  ← Manipulation tasks
│       ├── powderworld/                 ← 2D particle simulation
│       └── online_locomotion/           ← Online RL tasks
│
├── 🔨 Data Generation
│   └── data_gen_scripts/
│       ├── generate_locomaze.py         ← Generate maze datasets
│       ├── generate_manipspace.py       ← Generate manipulation data
│       └── ...
│
└── 📊 Generated Files (created when you run)
    ├── .venv/                           ← Virtual environment
    ├── exp/                             ← Experiment outputs
    │   └── OGBench/
    │       └── {run_group}/
    │           └── {experiment_name}/
    │               ├── train.csv        ← Training metrics
    │               ├── eval.csv         ← Evaluation results
    │               ├── flags.json       ← Config used
    │               └── wandb/           ← W&B logs
    └── wandb/                           ← Weights & Biases cache
```

---

## 🔄 Typical Workflow

```
┌─────────────────────────────────────────────────────────────┐
│  1. SETUP (One Time)                                        │
│     ./setup_env.sh                                          │
│     ✓ Creates .venv/                                        │
│     ✓ Installs dependencies                                 │
│     ✓ Verifies GPU                                          │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  2. ACTIVATE ENVIRONMENT (Every Session)                    │
│     source .venv/bin/activate                               │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  3. RUN TRAINING                                            │
│     cd impls                                                │
│     python main.py --agent=agents/tmd.py ...                │
│                                                             │
│     Or in VS Code: Press F5 or Ctrl+Shift+B                │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│  4. MONITOR RESULTS                                         │
│     Option A: Weights & Biases (wandb.ai)                   │
│     Option B: Local files (exp/OGBench/...)                 │
└─────────────────────────────────────────────────────────────┘
```

---

## 🎯 Entry Points

### Main Entry Point (Training)

```bash
cd impls
python main.py [FLAGS]
```

**Required flags:**
- `--agent=agents/tmd.py` - Which algorithm to use
- `--env_name=antmaze-large-navigate-v0` - Which environment

**Common flags:**
- `--run_group=MyExperiment` - Experiment group name
- `--seed=0` - Random seed
- `--train_steps=1000000` - Number of training steps

### Data Generation Entry Points

```bash
# Generate LocoMaze data
python data_gen_scripts/generate_locomaze.py

# Generate ManipSpace data
python data_gen_scripts/generate_manipspace.py

# Online SAC training
python data_gen_scripts/main_sac.py
```

---

## 🤖 Available Algorithms

| File | Algorithm | Type | Description |
|------|-----------|------|-------------|
| `agents/tmd.py` | **TMD** ⭐ | Offline GCRL | Temporal Metric Distillation (our contribution) |
| `agents/cmd.py` | **CMD** | Offline GCRL | Conservative Metric Distillation (strong baseline) |
| `agents/gciql.py` | **GCIQL** | Offline GCRL | Goal-Conditioned IQL |
| `agents/hiql.py` | **HIQL** | Offline GCRL | Hierarchical IQL |
| `agents/gcivl.py` | **GCIVL** | Offline GCRL | Goal-Conditioned IVL |
| `agents/gcbc.py` | **GCBC** | Offline IL | Goal-Conditioned Behavioral Cloning |
| `agents/crl.py` | **CRL** | Offline RL | Contrastive RL |
| `agents/qrl.py` | **QRL** | Offline RL | Q-learning RL |
| `agents/sac.py` | **SAC** | Online RL | Soft Actor-Critic |

**Legend:**
- GCRL = Goal-Conditioned Reinforcement Learning
- IL = Imitation Learning
- RL = Reinforcement Learning

---

## 🌍 Available Environments

### Pre-built (No setup needed)

These work out of the box (datasets download automatically):

```bash
# AntMaze - Large
antmaze-large-navigate-v0      # Navigation task
antmaze-large-play-v0          # Diverse goals

# AntMaze - Medium
antmaze-medium-navigate-v0     # Navigation task
antmaze-medium-play-v0         # Diverse goals

# AntMaze - Small
antmaze-umaze-v0               # U-shaped maze
antmaze-umaze-diverse-v0       # U-maze with diverse goals
```

### Custom (Require data generation)

These need datasets to be generated first:

```bash
# LocoMaze (custom mazes)
locomaze-ant-large-v0
locomaze-humanoid-large-v0
locomaze-point-large-v0

# ManipSpace (robot manipulation)
manipspace-cube-v0
manipspace-drawer-v0
manipspace-button-v0

# PowderWorld (2D simulation)
powderworld-v0

# AntSoccer (ball pushing)
antsoccer-v0
```

---

## 📊 Output Files

After training, find results in:

```
exp/OGBench/{run_group}/{experiment_name}/
├── train.csv          # Training metrics (loss, etc.)
├── eval.csv           # Evaluation metrics (success rate, etc.)
├── flags.json         # Configuration used for this run
├── checkpoints/       # Model checkpoints (if saved)
└── wandb/            # Weights & Biases logs
```

### Reading CSV Files

```bash
# View training progress
cat exp/OGBench/MyExp/*/train.csv

# View evaluation results
cat exp/OGBench/MyExp/*/eval.csv

# Or use Python
import pandas as pd
df = pd.read_csv('exp/OGBench/MyExp/.../train.csv')
print(df.tail())
```

---

## 🔧 Configuration System

### Agent Configuration Files

Each agent has a config file in `impls/agents/{agent}.py`:

```python
# Example: agents/tmd.py
def get_config():
    config = ml_collections.ConfigDict({
        'agent_name': 'tmd',
        'batch_size': 256,
        'lr': 3e-4,
        # ... more hyperparameters
    })
    return config
```

### Runtime Flags

Override settings via command line:

```bash
python main.py \
    --agent=agents/tmd.py \      # Load config from this file
    --agent.batch_size=512 \     # Override batch_size
    --agent.lr=1e-4              # Override learning rate
```

---

## 🐛 Debugging Workflow

### Option 1: VS Code Debugger (Recommended)

1. Open project: `code .`
2. Press `F5`
3. Select debug configuration
4. Set breakpoints (click left of line numbers)
5. Step through code with `F10`, `F11`

### Option 2: Print Debugging

Add prints to code:

```python
# In impls/main.py or agent files
print(f"Step {i}, Loss: {update_info['loss']}")
```

### Option 3: JAX Debugging

Enable NaN detection:

```bash
export JAX_DEBUG_NANS=true
python main.py ...
```

Disable JIT for clearer errors:

```bash
export JAX_DISABLE_JIT=true
python main.py ...
```

---

## 📈 Monitoring Training

### Live Monitoring with W&B

```bash
# Setup (one time)
wandb login

# Run training
python main.py ...

# View at: https://wandb.ai/your-username/OGBench
```

### Terminal Monitoring

```bash
# Watch training metrics in real-time
watch -n 5 "tail -20 exp/OGBench/MyExp/*/train.csv"

# Monitor GPU usage
watch -n 1 nvidia-smi
```

### Check Progress

```bash
# Count training steps completed
wc -l exp/OGBench/MyExp/*/train.csv

# View latest metrics
tail -1 exp/OGBench/MyExp/*/train.csv
```

---

## ⚙️ Environment Variables

Common environment variables (add to `.env` or export):

```bash
# JAX Configuration
export XLA_PYTHON_CLIENT_PREALLOCATE=false   # Prevent OOM
export XLA_PYTHON_CLIENT_MEM_FRACTION=0.8    # Limit GPU memory
export JAX_PLATFORMS=cpu                      # Force CPU mode
export JAX_DEBUG_NANS=true                    # Debug NaN values

# CUDA Configuration
export CUDA_VISIBLE_DEVICES=0                 # Select GPU

# Weights & Biases
export WANDB_MODE=offline                     # Offline mode
export WANDB_PROJECT=my-project               # Project name
export WANDB_ENTITY=my-username               # Username

# Python
export PYTHONPATH=/mnt/data/Jax/tmd-release   # Add to path
```

---

## 🚀 Quick Commands Cheatsheet

```bash
# Setup (one time)
./setup_env.sh

# Activate environment
source .venv/bin/activate

# Quick test
cd impls && python main.py --agent=agents/tmd.py --train_steps=1000

# Full training
python main.py --agent=agents/tmd.py --train_steps=1000000

# View help
python main.py --help

# Check JAX/GPU
python -c "import jax; print(jax.devices())"

# W&B login
wandb login

# View results
cat ../exp/OGBench/*/train.csv
```

---

## 📚 Documentation Map

| Document | When to Read | Reading Time |
|----------|--------------|--------------|
| **START_HERE.md** | First time using project | 2 min |
| **GETTING_STARTED.md** | Detailed walkthrough | 10 min |
| **VSCODE_QUICK_REFERENCE.md** | Using VS Code | 5 min |
| **PROJECT_OVERVIEW.md** (this file) | Understanding structure | 10 min |
| **SETUP.md** | Installation issues | 10 min |
| **.vscode/README.md** | Advanced VS Code setup | 15 min |

---

## 🎯 Quick Decision Tree

```
Do you have .venv/ directory?
├─ No  → Run: ./setup_env.sh (5 min)
└─ Yes → Continue

Do you know what to run?
├─ No  → Read: START_HERE.md (2 min)
└─ Yes → Continue

Do you use VS Code?
├─ Yes → Press F5 or Ctrl+Shift+B
└─ No  → cd impls && python main.py --agent=agents/tmd.py ...

Training too slow or crashes?
├─ OOM → export XLA_PYTHON_CLIENT_PREALLOCATE=false
├─ Slow → Check nvidia-smi for GPU usage
└─ Error → See GETTING_STARTED.md troubleshooting

Need help?
→ Read GETTING_STARTED.md or .vscode/README.md
```

---

**Quick Start Command:**

```bash
./setup_env.sh && source .venv/bin/activate && cd impls && \
python main.py --agent=agents/tmd.py --train_steps=1000
```

That's the overview! 🚀
