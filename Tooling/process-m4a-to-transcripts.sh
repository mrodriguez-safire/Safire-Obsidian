#!/usr/bin/env bash
#
# =============================================================================
# File Purpose Summary
# -----------------------------------------------------------------------------
# End-to-end pipeline for AirDropped (or copied) .m4a files in the Mac Downloads
# folder: convert each to 16 kHz mono WAV with ffmpeg, store WAVs under this
# repo's Tooling/recordings, transcribe with whisper-cli (ggml-large-v3-turbo),
# and write .txt transcripts under Tooling/transcripts.
#
# Responsibilities & Behavior
# -----------------------------------------------------------------------------
# - Scans DOWNLOADS_DIR (top-level *.m4a only).
# - Writes WAV to RECORDINGS_DIR/<basename>.wav (default: Tooling/recordings).
# - Writes transcript to TRANSCRIPT_DIR/<basename>.txt (default: Tooling/transcripts).
# - Deletes each source .m4a from Downloads after whisper-cli succeeds, or immediately
#   when skipping because the transcript is already up to date (cleanup of stale drops).
# - Skips ffmpeg/whisper when .txt is newer than the .m4a unless --force.
# - If ffmpeg or whisper-cli fails, the .m4a is kept so you can fix and re-run.
# - whisper-cli: -otxt, -of prefix without extension, -pp for progress.
# - Exits non-zero if ffmpeg/whisper-cli/model is missing or a step fails (set -e).
#
# Context & Architectural Notes
# -----------------------------------------------------------------------------
# Depends on: ffmpeg, whisper-cli (e.g. brew install ffmpeg whisper-cpp).
# Model: WHISPER_MODEL defaults to ~/whisper-models/ggml-large-v3-turbo.bin.
# Run from any cwd; paths are anchored to this script's directory.
# Set DOWNLOADS_DIR="" to disable (no-op). Override RECORDINGS_DIR / TRANSCRIPT_DIR
# for custom layouts.
#
# Timestamps
# -----------------------------------------------------------------------------
# Created At (ISO): 2026-04-08T01:30:00Z
# Created At (PT): 2026-04-07 18:30 PDT
# Updated At (ISO): 2026-04-09T00:45:00Z
# Updated At (PT): 2026-04-08 17:45 PDT
# Updated By: AI
# =============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RECORDINGS_DIR="${RECORDINGS_DIR:-$SCRIPT_DIR/recordings}"
TRANSCRIPT_DIR="${TRANSCRIPT_DIR:-$SCRIPT_DIR/transcripts}"
DOWNLOADS_DIR="${DOWNLOADS_DIR:-$HOME/Downloads}"
WHISPER_MODEL="${WHISPER_MODEL:-$HOME/whisper-models/ggml-large-v3-turbo.bin}"

FORCE=0
if [[ "${1:-}" == "--force" ]]; then
  FORCE=1
  shift
fi

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "error: required command not found: $1" >&2
    exit 1
  }
}

need_cmd ffmpeg
need_cmd whisper-cli

if [[ ! -f "$WHISPER_MODEL" ]]; then
  echo "error: whisper model not found: $WHISPER_MODEL" >&2
  echo "Set WHISPER_MODEL to a valid .bin path or download the model (see Tooling/whisper-cpp Setup.md)." >&2
  exit 1
fi

if [[ -z "$DOWNLOADS_DIR" || ! -d "$DOWNLOADS_DIR" ]]; then
  echo "error: Downloads folder not available: ${DOWNLOADS_DIR:-<empty>}" >&2
  exit 1
fi

mkdir -p "$RECORDINGS_DIR" "$TRANSCRIPT_DIR"

mapfile -t m4a_files < <(find "$DOWNLOADS_DIR" -maxdepth 1 -type f -name '*.m4a' 2>/dev/null | sort)

if [[ ${#m4a_files[@]} -eq 0 ]]; then
  echo "No .m4a files in $DOWNLOADS_DIR"
  exit 0
fi

for m4a in "${m4a_files[@]}"; do
  base="$(basename "${m4a%.m4a}")"
  wav="$RECORDINGS_DIR/${base}.wav"
  txt="$TRANSCRIPT_DIR/${base}.txt"

  if [[ "$FORCE" -eq 0 && -f "$txt" ]] && [[ "$txt" -nt "$m4a" ]]; then
    echo "skip (up to date): $base"
    rm -f "$m4a"
    echo "removed original: $m4a"
    continue
  fi

  if [[ "$FORCE" -eq 1 ]] || [[ ! -f "$wav" ]] || [[ "$m4a" -nt "$wav" ]]; then
    echo "ffmpeg: $m4a -> $wav"
    ffmpeg -y -hide_banner -loglevel error -i "$m4a" -ar 16000 -ac 1 -c:a pcm_s16le "$wav"
  else
    echo "reuse wav: $wav"
  fi

  echo "whisper-cli: $wav -> $txt"
  whisper-cli \
    -m "$WHISPER_MODEL" \
    -f "$wav" \
    -of "$TRANSCRIPT_DIR/${base}" \
    -otxt \
    -pp

  rm -f "$m4a"
  echo "removed original: $m4a"
done

echo "Done. WAVs in $RECORDINGS_DIR — transcripts in $TRANSCRIPT_DIR"
