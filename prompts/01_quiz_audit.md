# Exercise 1 — Quiz-to-slide audit (MarkItDown)

**Server used:** `markitdown`
**Tool used:** `convert_to_markdown`
**Files:** `material/slides/Intro_to_MCP.pptx`, `material/quiz/Intro_to_MCP_Quiz.docx`

## What you are doing
You will have Claude Code read the slide deck *and* the quiz by converting both to
Markdown with MarkItDown, then check whether every quiz question can actually be
answered from the deck. Some questions were planted that cannot.

## Copy this prompt into Claude Code

```
Use the markitdown MCP server to convert these two files to Markdown:
  - material/slides/Intro_to_MCP.pptx
  - material/quiz/Intro_to_MCP_Quiz.docx

MarkItDown needs a URI, not a bare Windows path. Convert each local file using a
file URI of the form file:///C:/full/path/to/file (forward slashes).

Then audit the quiz against the deck and produce a Markdown report that contains:
  1. A table with one row per question (Q1-Q10) and these columns:
     Question | Answerable from deck? (Yes/No) | Slide number(s) that support it | Note
  2. For every question marked "No", explain what topic it asks about and why the
     deck does not cover it.
  3. Flag any question whose answer options are ambiguous or overlapping, and say
     which options collide.
  4. For each unanswerable or flawed question, suggest a replacement question that
     IS answerable from the deck, with four options and the correct answer marked.

Save the report to output/01_quiz_audit.md. Do not change the source files.
```

## How to check it worked
- Claude called `mcp__markitdown__convert_to_markdown` twice (you will see the tool
  calls, or `/mcp` afterwards shows the server was used).
- `output/01_quiz_audit.md` exists and contains a 10-row table.
- At least two questions are marked "No" (not answerable from the deck) and one
  question is flagged for ambiguous options.

## If MarkItDown errors
- "Error: URI is required" or a path error → you passed a Windows path. Use the
  `file:///C:/...` form with forward slashes (see the **Debug moment** callout in the
  guide).
- Empty output → the file is a scanned image or the path is wrong. Check the path.

> Expected result is recorded in `solutions/01_quiz_audit_expected.md` (trainer key).
