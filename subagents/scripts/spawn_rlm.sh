#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 \"<task prompt>\" <chunk_path> [agent_name]"
  exit 1
fi

PROMPT="$1"
CHUNK_PATH="$2"
AGENT_NAME="${3:-subagent-rlm}"
ORIG_HOME="${HOME}"
TMP_HOME="$(mktemp -d)"
cleanup() {
  if [[ -n "${TMP_HOME}" && -d "${TMP_HOME}" && "${TMP_HOME}" == /tmp/* ]]; then
    rm -rf "${TMP_HOME}"
  fi
}
trap cleanup EXIT

if [[ -f "${ORIG_HOME}/.codex/config.toml" ]]; then
  mkdir -p "${TMP_HOME}/.codex"
  cp "${ORIG_HOME}/.codex/config.toml" "${TMP_HOME}/.codex/config.toml"
fi
if [[ -f "${ORIG_HOME}/.codex/auth.json" ]]; then
  mkdir -p "${TMP_HOME}/.codex"
  cp "${ORIG_HOME}/.codex/auth.json" "${TMP_HOME}/.codex/auth.json"
fi
if [[ -d "${ORIG_HOME}/.codex/sessions" ]]; then
  mkdir -p "${TMP_HOME}/.codex"
  cp -R "${ORIG_HOME}/.codex/sessions" "${TMP_HOME}/.codex/"
fi

HOME="${TMP_HOME}" codex exec "${PROMPT} Read only ${CHUNK_PATH}. Do not use external context or cross-references. Return exactly four labeled lines: CHUNK: <path or id>, FINDINGS: <short fragments>, EVIDENCE: <short quotes or line refs>, QUESTIONS: <open questions or none>. Keep it concise and under ~120 tokens. Do not write files or edit any paths."
