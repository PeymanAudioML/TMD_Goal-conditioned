# VS Code Quick Reference

## 🚀 Getting Started

1. **Install Environment**
   ```bash
   ./setup_env.sh
   ```

2. **Open in VS Code**
   ```bash
   code .
   ```

3. **Select Python Interpreter**
   - Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on Mac)
   - Type "Python: Select Interpreter"
   - Choose `.venv/bin/python`

---

## 🐛 Debugging (Press F5)

### Quick Start Configs

| Config Name | Description | Use Case |
|------------|-------------|----------|
| **TMD Training (AntMaze)** ⭐ | TMD agent, 10K steps | Default - Start here |
| **CMD Training (AntMaze)** | CMD baseline, 10K steps | Compare with TMD |
| **Custom Args (Edit Me)** | Editable template | Custom experiments |
| **Current File** | Debug any open .py file | Module testing |

### Advanced Configs

| Config Name | Description |
|------------|-------------|
| **With GPU Profiling** | Enables NaN detection, debugging flags |
| **CPU Only Mode** | Force CPU execution (no GPU) |

### Usage
1. Select configuration from dropdown (top of Debug panel)
2. Press `F5` to start debugging
3. Use `F9` to set breakpoints
4. Use `F10` (step over), `F11` (step into), `Shift+F11` (step out)

---

## 🏗️ Tasks (Ctrl+Shift+B)

### Quick Access
- Press `Ctrl+Shift+B` for default task (TMD Quick Debug)
- Press `Ctrl+Shift+P` → "Tasks: Run Task" for all tasks

### Common Tasks

#### Training
| Task | Command |
|------|---------|
| TMD (Quick Debug) ⭐ | `Ctrl+Shift+B` |
| TMD (Full 1M steps) | Run Task → "Train: TMD (Full)" |
| CMD (Quick Debug) | Run Task → "Train: CMD (Quick Debug)" |

#### Verification
| Task | Purpose |
|------|---------|
| Verify: JAX Installation | Check JAX + GPU |
| Verify: All Imports | Test all dependencies |
| Verify: GPU Memory | Show nvidia-smi |

#### Data Generation
| Task | Generates |
|------|-----------|
| Data: Generate LocoMaze | AntMaze datasets |
| Data: Generate ManipSpace | Manipulation datasets |

#### Utilities
| Task | Purpose |
|------|---------|
| Clean: Remove Checkpoints | Delete exp/ directory |
| W&B: Login | Authenticate Weights & Biases |
| Help: Show Training Arguments | Display all flags |

---

## ⌨️ Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `F5` | Start Debugging |
| `Shift+F5` | Stop Debugging |
| `Ctrl+Shift+F5` | Restart Debugging |
| `F9` | Toggle Breakpoint |
| `F10` | Step Over |
| `F11` | Step Into |
| `Shift+F11` | Step Out |
| `Ctrl+Shift+B` | Run Build Task |
| `Ctrl+Shift+P` | Command Palette |
| `Ctrl+`` | Toggle Terminal |

---

## 🎯 Common Workflows

### Workflow 1: Quick Experiment
1. Press `F5`
2. Select "Debug: TMD Training (AntMaze)"
3. Watch training in Debug Console

### Workflow 2: Custom Training Run
1. Press `F5`
2. Select "Debug: Custom Args (Edit Me)"
3. Edit args in `.vscode/launch.json`
4. Press `F5` again

### Workflow 3: Full Training Run (No Debug)
1. Press `Ctrl+Shift+P`
2. Type "Tasks: Run Task"
3. Select "Train: TMD (Full)"
4. Monitor in terminal

### Workflow 4: Verify Setup
1. Press `Ctrl+Shift+P`
2. Run Task → "Verify: JAX Installation"
3. Run Task → "Verify: All Imports"
4. Check outputs for errors

### Workflow 5: Generate Data
1. Press `Ctrl+Shift+P`
2. Run Task → "Data: Generate LocoMaze"
3. Wait for completion

---

## 🔧 Configuration Files

| File | Purpose |
|------|---------|
| `.vscode/launch.json` | Debug configurations |
| `.vscode/tasks.json` | Build and run tasks |
| `.vscode/settings.json` | Python, linting, formatting |
| `.vscode/extensions.json` | Recommended extensions |
| `.vscode/README.md` | Detailed documentation |

---

## 🎓 Training Arguments

### Most Important Flags

```bash
--agent=agents/tmd.py              # Algorithm to use
--env_name=antmaze-large-navigate-v0  # Environment
--run_group=Experiment             # W&B group name
--seed=0                           # Random seed
--train_steps=1000000              # Training iterations
--log_interval=5000                # Log every N steps
--eval_interval=100000             # Evaluate every N steps
```

### View All Arguments
```bash
python impls/main.py --help
```

---

## 🤖 Available Agents

| Agent File | Algorithm | Description |
|-----------|-----------|-------------|
| `agents/tmd.py` ⭐ | TMD | Temporal Metric Distillation (our method) |
| `agents/cmd.py` | CMD | Conservative Metric Distillation |
| `agents/gciql.py` | GCIQL | Goal-Conditioned IQL |
| `agents/hiql.py` | HIQL | Hierarchical IQL |
| `agents/gcivl.py` | GCIVL | Goal-Conditioned IVL |
| `agents/gcbc.py` | GCBC | Goal-Conditioned BC |
| `agents/sac.py` | SAC | Soft Actor-Critic (online) |

---

## 🌍 Common Environments

```
antmaze-large-navigate-v0
antmaze-large-play-v0
antmaze-medium-navigate-v0
antmaze-medium-play-v0
```

---

## 🐞 Troubleshooting

### "Python interpreter not found"
1. Run: `./setup_env.sh`
2. Reload VS Code window
3. Select interpreter: `.venv/bin/python`

### "Module not found" errors
- Check PYTHONPATH is set (should be automatic in launch configs)
- Verify .venv is activated in terminal

### "CUDA out of memory"
- Use "Debug: CPU Only Mode" config
- Or reduce batch size in agent config file

### Breakpoints not working
- Ensure "justMyCode": false in launch.json
- Check correct Python interpreter is selected

---

## 💡 Pro Tips

1. **Use Conditional Breakpoints**: Right-click breakpoint → Edit → Add condition (e.g., `i > 1000`)

2. **Use Logpoints**: Right-click line → Add Logpoint → Print without stopping execution

3. **Multiple Experiments**: Open multiple VS Code windows to run experiments in parallel

4. **Offline W&B**: Add to `.env`: `WANDB_MODE=offline`

5. **Quick Iteration**: Edit "Custom Args" config for fast experimentation

6. **Terminal Shortcuts**: `Ctrl+`` to quickly toggle terminal

---

## 📚 Additional Resources

- [Full VS Code Guide](.vscode/README.md)
- [Setup Guide](SETUP.md)
- [Quick Start](QUICKSTART.md)
- [Project Website](https://tmd-website.github.io/)

---

**Quick Help**: Press `Ctrl+Shift+P` and type what you want to do!
