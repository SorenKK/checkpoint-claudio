#!/bin/bash
# checkpoint-claudio hook
# Injects a checkpoint reminder before every Claude response,
# but only when checkpoint_claudio/ exists in the current directory.

if [ -d "checkpoint_claudio" ]; then
  LATEST=$(ls checkpoint_claudio/checkpoint*.md 2>/dev/null | sort -V | tail -1)
  if [ -n "$LATEST" ]; then
    LINES=$(wc -l < "$LATEST")
    echo "CHECKPOINT RULE (mandatory): If your previous response modified, created, or deleted any project file, append an entry NOW to ${LATEST} before answering. Format strictly:"
    echo "## [$(date '+%Y-%m-%d %H:%M')] - <short title>"
    echo "- What: <what was done>"
    echo "- Files: <affected files>"
    echo "- Why: <reason>"
    if [ "$LINES" -gt 200 ]; then
      NEXT=$(echo "$LATEST" | sed 's/checkpoint\([0-9]*\)\.md/checkpoint$((\1+1)).md/')
      echo "WARNING: ${LATEST} has ${LINES} lines (>200). After this entry, rotate: create ${NEXT} and continue there."
    fi
  fi
fi
