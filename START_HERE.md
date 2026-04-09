# 🚀 START HERE - Quick Start in 3 Steps

New to this project? Follow these 3 simple steps to run your first experiment.

---

## ⚡ Step 1: Setup Environment (5 minutes)

Run this command in your terminal:

```bash
./setup_env.sh
```

This installs all dependencies. Wait for it to complete.

**Expected output:**
```
========================================
TMD Environment Setup
========================================
✓ Python version check passed (3.10)
✓ Virtual environment created
✓ Package and dependencies installed
✓ GPU detected and available
========================================
Setup Complete!
========================================
```

---

## 🎯 Step 2: Test It Works (1 minute)

Copy and paste these commands:

```bash
# Activate the environment
source .venv/bin/activate

# Go to the impls directory
cd impls

# Run a quick test (1000 steps, ~1 minute)
python main.py \
    --agent=agents/tmd.py \
    --env_name=antmaze-large-navigate-v0 \
    --run_group=QuickTest \
    --train_steps=1000 \
    --log_interval=500 \
    --eval_interval=1000
```

**What this does:**
- Downloads AntMaze dataset (first time only, ~100-500MB)
- Trains TMD algorithm for 1000 steps
- Saves results to `exp/` directory

**Expected output:**
```
Downloading dataset... (first run only)
  0%|          | 0/1000 [00:00<?, ?it/s]
Evaluating at step 1...
Training...
 50%|█████     | 500/1000 [00:30<00:30, 16.67it/s]
Evaluating at step 1000...
Done!
```

---

## 🏃 Step 3: Run Real Training (optional, hours)

If the test worked, run a full experiment:

```bash
# Make sure you're still in impls/ directory
# and .venv is activated

python main.py \
    --agent=agents/tmd.py \
    --env_name=antmaze-large-navigate-v0 \
    --run_group=MyFirstExperiment \
    --seed=0 \
    --train_steps=1000000 \
    --log_interval=5000 \
    --eval_interval=100000
```

This takes several hours. Results save to `exp/OGBench/MyFirstExperiment/`.

---

## 🎨 Using VS Code? (Recommended)

If you use VS Code, it's even easier:

### 1. Open the project
```bash
code .
```

### 2. Select Python Interpreter
- Press `Ctrl+Shift+P` (Windows/Linux) or `Cmd+Shift+P` (Mac)
- Type "Python: Select Interpreter"
- Choose `.venv/bin/python`

### 3. Run with one keypress
- Press `F5`
- Select "Debug: TMD Training (AntMaze)"
- Watch it run!

Or just press `Ctrl+Shift+B` to run without debugging.

See [VSCODE_QUICK_REFERENCE.md](VSCODE_QUICK_REFERENCE.md) for more.

---

## 📊 View Results

### Option 1: Weights & Biases (Online Tracking)

```bash
# Setup W&B (one time)
source .venv/bin/activate
wandb login

# Then run training - results appear at wandb.ai
```

### Option 2: Local CSV Files

```bash
# View training metrics
cat exp/OGBench/QuickTest/*/train.csv

# View evaluation metrics
cat exp/OGBench/QuickTest/*/eval.csv
```

---

## ❓ Common Issues

### "Command not found: ./setup_env.sh"

Make the script executable:
```bash
chmod +x setup_env.sh
./setup_env.sh
```

### "No module named 'agents'"

You need to be in the `impls/` directory:
```bash
cd impls
python main.py ...
```

### "CUDA out of memory"

Use CPU instead:
```bash
export JAX_PLATFORMS=cpu
python main.py ...
```

### Need help?

See the detailed guide: [GETTING_STARTED.md](GETTING_STARTED.md)

---

## 🎯 Summary - Copy This

Here's everything in one code block:

```bash
# 1. Setup (one time, 5 minutes)
./setup_env.sh

# 2. Activate and test (1 minute)
source .venv/bin/activate
cd impls
python main.py \
    --agent=agents/tmd.py \
    --env_name=antmaze-large-navigate-v0 \
    --run_group=QuickTest \
    --train_steps=1000

# 3. View results
cat ../exp/OGBench/QuickTest/*/train.csv
```

That's it! 🎉

---

## 📚 What to Read Next

Once you've run the quick test:

1. **Try different algorithms**: [GETTING_STARTED.md](GETTING_STARTED.md#-available-algorithms)
2. **VS Code guide**: [VSCODE_QUICK_REFERENCE.md](VSCODE_QUICK_REFERENCE.md)
3. **Detailed setup**: [SETUP.md](SETUP.md)
4. **Paper**: https://tmd-website.github.io/static/pdf/tmd.pdf

---

**Ready? Run this now:**

```bash
./setup_env.sh
```
