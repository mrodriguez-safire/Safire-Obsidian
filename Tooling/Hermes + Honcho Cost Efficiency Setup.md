# Hermes + Honcho Cost Efficiency Setup

**Date:** 2026-06-12  
**Goal:** Keep Honcho memory, use a single Anthropic API key, and default to Haiku for most work.

---

## Architecture

Two components share one Anthropic billing key:

| Component | Role | Config location |
|---|---|---|
| **Hermes** | Main agent (chat, tools, gateway) | `~/.hermes/config.yaml`, `~/.hermes/.env` |
| **Honcho** | Memory server (deriver, dialectic, summaries) | `~/repos/honcho/.env`, `~/.hermes/honcho.json` |

**Canonical API key:** `~/.hermes/.env` → `ANTHROPIC_API_KEY`

Honcho reads the same key via `repos/honcho/.env` (`LLM_ANTHROPIC_API_KEY`) and `docker-compose.yml` maps `LLM_ANTHROPIC_API_KEY=${ANTHROPIC_API_KEY}` from `~/.hermes/.env`.

---

## Hermes changes (`~/.hermes/config.yaml`)

### Main model
- **Provider:** `anthropic`
- **Model:** `claude-haiku-4-5` (was `gpt-5.3-codex` via OpenAI/Codex)
- **Reasoning effort:** `low` (was `medium`)

### Auxiliary tasks (all pinned to Haiku)
Previously `provider: auto` routed side tasks through the main model. Now explicitly set to `anthropic` + `claude-haiku-4-5` for:

- vision
- web_extract
- compression
- title_generation
- curator
- approval, mcp, skills_hub, triage_specifier, kanban_decomposer, profile_describer

### Monitoring
- `display.show_cost: true` — use `/usage` in sessions to watch spend

### Upgrade when needed
Haiku is the default. For harder tasks, switch mid-session:

```
/model anthropic:claude-sonnet-4-6
```

---

## Honcho client changes (`~/.hermes/honcho.json`)

Tuned to reduce background LLM call frequency while keeping `hybrid` recall:

| Setting | Before | After |
|---|---|---|
| `dialecticCadence` | 2 | 5 |
| `dialecticReasoningLevel` | low | minimal |
| `reasoningHeuristic` | on | off |
| `dialecticDynamic` | on | off |
| `contextCadence` | 1 | 3 |
| `contextTokens` | uncapped | 800 |
| `sessionStrategy` | per-session | per-directory |

**Effect:** Fewer automatic dialectic/context injections, no auto-bump to higher reasoning on long messages, smaller injected context budget, fewer session-start prewarms.

---

## Honcho server changes (`~/repos/honcho/.env`)

All chat LLM pipelines pinned to Haiku on Anthropic:

| Pipeline | Variables |
|---|---|
| Deriver (background insight extraction) | `DERIVER_MODEL_CONFIG__TRANSPORT=anthropic`, `__MODEL=claude-haiku-4-5` |
| Dialectic (all levels: minimal → max) | `DIALECTIC_LEVELS__*__MODEL_CONFIG__*` → anthropic / haiku |
| Summary | `SUMMARY_MODEL_CONFIG__*` → anthropic / haiku |

Deriver also uses `THINKING_EFFORT=minimal` and `MAX_OUTPUT_TOKENS=4096`.

### Docker compose (`~/repos/honcho/docker-compose.yml`)
- Loads `~/.hermes/.env` as an env file
- Sets `LLM_ANTHROPIC_API_KEY=${ANTHROPIC_API_KEY}` on `api` and `deriver` services

**Restart after server-side changes:**

```bash
cd ~/repos/honcho && docker compose up -d
```

---

## Verify

```bash
hermes status          # Model: claude-haiku-4-5, Provider: Anthropic, Anthropic ✓
hermes honcho status   # base=minimal, heuristic=off, context budget 800
curl -s http://localhost:8000/health
```

In a Hermes session: `/usage` to check token/cost.

On [console.anthropic.com](https://console.anthropic.com) → Usage: confirm requests show `claude-haiku-4-5`.

---

## Embeddings caveat

Honcho vector embeddings still default to OpenAI `text-embedding-3-small` — **not** covered by the Anthropic key. If embedding calls fail, either:

1. Add a small `LLM_OPENAI_API_KEY` in `~/repos/honcho/.env` for embeddings only, or
2. Disable with `EMBED_MESSAGES=false`

Chat/deriver/dialectic/summary all bill to the single Anthropic key.

---

## Further cost levers (not applied)

If spend is still high:

- `hermes honcho mode tools` — disable automatic memory injection; agent calls Honcho tools explicitly
- Stop gateway when idle: `systemctl --user stop hermes-gateway`
- Disable curator or raise `curator.interval_hours`
- Check Anthropic console for model breakdown (Haiku vs Sonnet)

---

## Related paths

- Hermes config: `~/.hermes/config.yaml`
- Hermes secrets: `~/.hermes/.env`
- Honcho client: `~/.hermes/honcho.json`
- Honcho server: `~/repos/honcho/.env`
- Honcho repo: `~/repos/honcho`
