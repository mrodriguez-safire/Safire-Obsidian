# Local Coding Agent Setup (RTX 4070 Ti)

## Hardware Context
- GPU: RTX 4070 Ti (12GB VRAM)
- Use case: Long-running autonomous coding agent (days to weeks)

---

## Recommended Stack

```
Ollama → Qwen2.5-Coder 14B (Q4) → Aider
```

---

## Step 1: Install Ollama

Ollama is the model server — it keeps VRAM usage stable over long runs.

```bash
# Linux
curl -fsSL https://ollama.com/install.sh | sh

# macOS
brew install ollama
```

Start the server:
```bash
ollama serve
```

---

## Step 2: Pull the Model

```bash
ollama pull qwen2.5-coder:14b-instruct-q4_K_M
```

This is the sweet spot for your 12GB VRAM — fits comfortably with room for context.

### Alternative models (if you want to experiment):
| Model | VRAM | Notes |
|---|---|---|
| qwen2.5-coder:14b-instruct-q4_K_M | ~9GB | Best coding quality |
| deepseek-coder-v2:16b-lite-instruct-q4_K_M | ~10GB | Strong alternative |
| codellama:13b-instruct-q4_K_M | ~8GB | Stable, well-tested |

---

## Step 3: Install Aider

Aider is the coding agent layer — designed for long autonomous sessions.

```bash
pip install aider-chat
```

---

## Step 4: Run Aider with Ollama

```bash
aider --model ollama/qwen2.5-coder:14b-instruct-q4_K_M --no-auto-commits
```

Or with auto-commits enabled (good for long runs so progress is saved):
```bash
aider --model ollama/qwen2.5-coder:14b-instruct-q4_K_M
```

---

## Step 5: Long-Run Stability Tips

### Monitor VRAM
```bash
watch -n 5 nvidia-smi
```

### Run in a persistent session (so it survives SSH disconnects or terminal closes)
```bash
tmux new -s agent
# then run aider inside tmux
# detach with Ctrl+B, then D
# reattach later with:
tmux attach -t agent
```

### Use screen as an alternative
```bash
screen -S agent
# detach with Ctrl+A, then D
# reattach with:
screen -r agent
```

---

## Recommended OS

- **Linux** (Ubuntu 22.04+) — most stable for multi-day runs
- **WSL2** on Windows — acceptable but monitor for memory leaks
- Avoid native Windows for week-long sessions

---

## Optional: Continue.dev (VS Code Integration)

If you prefer working inside VS Code rather than terminal:

1. Install the **Continue** extension in VS Code
2. In `~/.continue/config.json`:
```json
{
  "models": [
    {
      "title": "Qwen2.5-Coder 14B",
      "provider": "ollama",
      "model": "qwen2.5-coder:14b-instruct-q4_K_M"
    }
  ]
}
```

---

## Resources
- Ollama: https://ollama.com
- Aider: https://aider.chat
- Qwen2.5-Coder: https://huggingface.co/Qwen
- Continue.dev: https://continue.dev
