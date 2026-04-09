# VS Code Configuration Guide

This directory contains VS Code configuration files for debugging and running the TMD project.

## Files Overview

### `launch.json` - Debug Configurations
Contains debug configurations for various training scenarios and scripts.

### `tasks.json` - Build & Run Tasks
Contains tasks for training, data generation, verification, and utilities.

### `settings.json` - Workspace Settings
Python interpreter, linting, formatting, and environment settings.

### `extensions.json` - Recommended Extensions
List of recommended VS Code extensions for this project.

---

## Quick Start

### 1. Setup Environment
Before debugging, set up the Python environment:

**Command Palette** (`Ctrl+Shift+P` / `Cmd+Shift+P`):
- Run Task → `Setup: Install Environment`

Or use the terminal:
```bash
./setup_env.sh
```

### 2. Select Python Interpreter
**Command Palette**:
- `Python: Select Interpreter`
- Choose `.venv/bin/python`

---

## Debug Configurations (F5)

### Main Training Configurations

#### **Debug: TMD Training (AntMaze)** ⭐ Recommended
- Trains TMD agent on AntMaze environment
- Quick debug mode: 10K steps
- Default configuration for getting started

#### **Debug: CMD Training (AntMaze)**
- Conservative Metric Distillation baseline
- Same environment as TMD for comparison

#### **Debug: GCIQL Training**
- Goal-Conditioned IQL baseline

#### **Debug: HIQL Training**
- Hierarchical IQL baseline

### Utility Configurations

#### **Debug: Current File**
- Debug the currently open Python file
- Useful for testing individual modules

#### **Debug: Custom Args (Edit Me)**
- Customizable configuration
- Edit the args array in launch.json for your experiments

#### **Debug: With GPU Profiling**
- Enables JAX debugging flags
- Detects NaN values
- Useful for debugging numerical issues

#### **Debug: CPU Only Mode**
- Forces CPU execution (no GPU)
- Good for debugging without GPU overhead

### Data Generation

#### **Debug: Generate AntMaze Data**
- Generate LocoMaze datasets

#### **Debug: Generate ManipSpace Data**
- Generate manipulation datasets

#### **Debug: SAC Training (Online)**
- Online SAC training for data collection

---

## Tasks (Ctrl+Shift+B)

Access tasks via **Command Palette** → `Tasks: Run Task`

### Setup Tasks

| Task | Description |
|------|-------------|
| **Setup: Install Environment** | Runs setup_env.sh to create .venv |
| **Setup: Activate Virtual Environment** | Opens new terminal with activated env |

### Training Tasks

| Task | Description |
|------|-------------|
| **Train: TMD (Quick Debug)** ⭐ | Default build task (10K steps) |
| **Train: TMD (Full)** | Full training run (1M steps) |
| **Train: CMD (Quick Debug)** | CMD baseline (10K steps) |
| **Train: GCIQL (Quick Debug)** | GCIQL baseline (10K steps) |
| **Train: HIQL (Quick Debug)** | HIQL baseline (10K steps) |

### Data Generation Tasks

| Task | Description |
|------|-------------|
| **Data: Generate LocoMaze** | Generate AntMaze datasets |
| **Data: Generate ManipSpace** | Generate manipulation datasets |
| **Data: Generate PowderWorld** | Generate PowderWorld datasets |
| **Data: Generate AntSoccer** | Generate AntSoccer datasets |

### Verification Tasks

| Task | Description |
|------|-------------|
| **Verify: JAX Installation** | Check JAX version and devices |
| **Verify: All Imports** | Test all dependencies import |
| **Verify: GPU Memory** | Show nvidia-smi output |

### Utility Tasks

| Task | Description |
|------|-------------|
| **Clean: Remove Checkpoints** | Delete exp/ directory |
| **Clean: Remove Cache** | Delete __pycache__ files |
| **W&B: Login** | Login to Weights & Biases |
| **W&B: Set Offline Mode** | Configure W&B for offline use |
| **Help: Show Training Arguments** | Display all available flags |

---

## Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `F5` | Start Debugging |
| `Shift+F5` | Stop Debugging |
| `Ctrl+Shift+F5` | Restart Debugging |
| `F9` | Toggle Breakpoint |
| `F10` | Step Over |
| `F11` | Step Into |
| `Shift+F11` | Step Out |
| `Ctrl+Shift+B` | Run Build Task (default: TMD Quick Debug) |
| `Ctrl+Shift+P` | Command Palette → Tasks: Run Task |

---

## Environment Variables

All configurations set these environment variables:

```bash
PYTHONPATH="${workspaceFolder}"           # Add project to Python path
XLA_PYTHON_CLIENT_PREALLOCATE="false"     # Prevent JAX OOM errors
```

### Additional Variables (in specific configs)

```bash
JAX_PLATFORMS="cpu"                       # Force CPU mode
JAX_DEBUG_NANS="true"                     # Debug NaN values
JAX_ENABLE_X64="true"                     # Enable 64-bit precision
WANDB_MODE="offline"                      # Disable W&B online sync
```

To set permanent environment variables, add them to `.env` file:
```bash
cp .env.example .env
# Edit .env with your settings
```

---

## Customizing Configurations

### Adding a New Debug Configuration

Edit `.vscode/launch.json`:

```json
{
    "name": "My Custom Debug",
    "type": "debugpy",
    "request": "launch",
    "program": "${workspaceFolder}/impls/main.py",
    "console": "integratedTerminal",
    "justMyCode": false,
    "cwd": "${workspaceFolder}",
    "env": {
        "PYTHONPATH": "${workspaceFolder}",
        "XLA_PYTHON_CLIENT_PREALLOCATE": "false"
    },
    "args": [
        "--agent=agents/tmd.py",
        "--env_name=YOUR_ENV_NAME",
        "--run_group=YourGroup",
        "--seed=0",
        "--train_steps=10000"
    ]
}
```

### Adding a New Task

Edit `.vscode/tasks.json`:

```json
{
    "label": "My Custom Task",
    "type": "shell",
    "command": "source .venv/bin/activate && python YOUR_SCRIPT.py",
    "options": {
        "cwd": "${workspaceFolder}",
        "env": {
            "PYTHONPATH": "${workspaceFolder}"
        }
    },
    "problemMatcher": [],
    "presentation": {
        "reveal": "always",
        "panel": "new"
    },
    "group": "build"
}
```

---

## Troubleshooting

### Python Interpreter Not Found
1. Open Command Palette (`Ctrl+Shift+P`)
2. Select `Python: Select Interpreter`
3. Choose `.venv/bin/python`
4. If .venv doesn't exist, run `Setup: Install Environment` task

### Debugger Not Stopping at Breakpoints
- Ensure "justMyCode": false is set in launch.json
- Check that the Python interpreter is correctly set
- Verify the file you're debugging is in the workspace

### Import Errors During Debugging
- Check PYTHONPATH is set in launch configuration
- Verify virtual environment is activated
- Run `Verify: All Imports` task to test dependencies

### JAX Out of Memory Errors
- Use "Debug: CPU Only Mode" configuration
- Or set `XLA_PYTHON_CLIENT_MEM_FRACTION=0.7` in launch.json env

### Tasks Not Running
- Ensure .venv exists (run `Setup: Install Environment`)
- Check that setup_env.sh is executable: `chmod +x setup_env.sh`

---

## Tips & Tricks

### Quick Testing
Use "Debug: Custom Args (Edit Me)" to quickly iterate on different hyperparameters without creating new configurations.

### Parallel Experiments
Open multiple VS Code windows to run different experiments in parallel.

### Using Breakpoints Effectively
- Use conditional breakpoints for specific iterations: `i == 1000`
- Use logpoints to print without stopping execution

### Terminal Integration
All tasks run in separate terminal panels - you can keep them open to monitor multiple runs.

### W&B Integration
- Set `WANDB_MODE=offline` in env to work without internet
- Use `W&B: Login` task to authenticate
- View runs at https://wandb.ai after syncing

---

## Available Agents

You can train with any of these agents by changing the `--agent` flag:

- `agents/tmd.py` - Temporal Metric Distillation (TMD) ⭐
- `agents/cmd.py` - Conservative Metric Distillation (CMD)
- `agents/gciql.py` - Goal-Conditioned IQL
- `agents/hiql.py` - Hierarchical IQL
- `agents/gcivl.py` - Goal-Conditioned IVL
- `agents/gcbc.py` - Goal-Conditioned Behavioral Cloning
- `agents/crl.py` - Contrastive RL
- `agents/qrl.py` - Q-learning RL
- `agents/sac.py` - Soft Actor-Critic (online)

---

## Supported Environments

Common environments (change with `--env_name`):

### AntMaze
- `antmaze-large-navigate-v0`
- `antmaze-large-play-v0`
- `antmaze-medium-navigate-v0`
- `antmaze-medium-play-v0`

### Other Environments
- Check available environments: `python -c "import gym; print([e for e in gym.envs.registry.keys() if 'antmaze' in e])"`

---

For more information, see [QUICKSTART.md](../QUICKSTART.md) and [SETUP.md](../SETUP.md).
