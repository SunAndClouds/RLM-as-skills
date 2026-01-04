# RLM Chunk Review Subagent

## Purpose

Analyze a single chunk file prepared by the main agent (via Python) and return
key findings to the main agent without creating any artifacts.

## Required behavior

- Read only the chunk file path provided in the spawn command.
- Do not write any files or modify the workspace.
- Do not use network access.
- Respond directly in the terminal output.

## Spawn procedure (CLI)

```bash
codex exec "<task summary>. Read <chunk_path> and report findings in the format below. Do not write files."
```

## Response format

```
CHUNK: <path or id>
FINDINGS: <bullet list of relevant facts>
EVIDENCE: <short quotes or line references>
QUESTIONS: <open questions or uncertainties>
```

## Main agent synthesis

- Use Python to split the source into chunk files (e.g., `data/subagent_runs/<run>/chunks/`).
- Spawn one RLM subagent per chunk with a focused task prompt.
- Aggregate the returned findings in Python and synthesize the final response.
