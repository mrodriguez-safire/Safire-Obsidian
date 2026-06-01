---
tags: [tooling, ai, speech-to-text, macos, homebrew, local-ai]
date: 2026-03-24
version: 1.8.4
hardware: M4 Pro / 24GB
status: active
---

# whisper-cpp Setup

**Why:** Local, offline speech-to-text on macOS. No cloud dependency, runs fast on M4 Pro via Metal.

Related: [[Tooling/Stack]]

---

## Install

```bash
brew install whisper-cpp
```

## Model Download Script

The Homebrew formula doesn't include the model downloader. Downloaded it manually from upstream and placed it alongside the other binaries:

```
/opt/homebrew/Cellar/whisper-cpp/1.8.4/bin/download-ggml-model.sh
```

Edited the script so models always download to `~/whisper-models/` instead of CWD.

## Active Model

`large-v3-turbo` — chosen for M4 Pro with 24GB RAM. ~1.6 GB footprint, near large-v3 accuracy at 3-4x the speed. No reason to go smaller on this hardware.

```
~/whisper-models/ggml-large-v3-turbo.bin
```

## Basic Usage

```bash
# Transcribe a file
whisper-cli -m ~/whisper-models/ggml-large-v3-turbo.bin -f audio.wav

# Output goes to terminal + alongside input file as .txt/.vtt/.srt
# Use -of /path/prefix to control output location
```

## Audio Format Note

Homebrew build does NOT include ffmpeg support. Convert non-WAV files first:

```bash
ffmpeg -i audio.m4a -ar 16000 -ac 1 -c:a pcm_s16le audio.wav
```

## Download a New Model

```bash
download-ggml-model.sh <model-name>
# e.g. download-ggml-model.sh large-v3-turbo
```

Available models: `tiny`, `base`, `small`, `medium`, `large-v1/v2/v3`, `large-v3-turbo` (+ `.en` and quantized variants)
