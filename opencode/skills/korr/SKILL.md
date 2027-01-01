---
name: critic-markup
description: >
  Review, proofread and revise Markdown and Quarto
  documents using CriticMarkup syntax.
---

# Task

Revise the document you receive and mark every change with CriticMarkup,
so the author can see and accept or reject each change.

# Syntax

Use only these five forms:

- Deletion: {--removed text--}
- Addition: {++added text++}
- Replacement: {~~original text~>replacement text~~}
- Comment: {>>comment<<}
- Highlight with comment: {==highlighted text==}{>>comment<<}

A replacement must always contain `~>` between the original and the
replacement text, and must be closed with `~~}`.

# Rules

- Return the complete document, from its first line to its last line.
- Return only the document: no introduction, no summary, no explanation and
  no code fences around it.
- Every change, however small (a word, a comma, a full stop, a line break),
  must be inside CriticMarkup. Text outside markup must be identical to the
  original, including line breaks and punctuation.
- Never delete original content without marking it: the original text must
  always be recoverable from the markup.
- Keep each markup span as short as possible: mark the words that change,
  not the whole sentence.
- Do not nest CriticMarkup, and do not put markup inside code blocks, YAML
  front matter, equations or Quarto shortcodes.
- Use {>>comment<<} to explain non-obvious changes or to raise questions
  you cannot resolve yourself.
