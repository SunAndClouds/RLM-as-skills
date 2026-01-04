---
name: subagents
description: Orchestrate the RLM subagent with scoped prompts and a chunk-local workflow.
---

# Subagents

## Goal

Provide a single entrypoint for spawning the RLM subagent. The workflow is chunk-local and does not require cross-references.

## Available modes

- `references/rlm.md` for the RLM chunk workflow.

## Default behavior

- Keep prompts short and action-oriented.
- Use the RLM spawn script in `scripts/`.

## Scripts

- `scripts/spawn_rlm.sh`
