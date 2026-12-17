# TRAINER KEY — Exercise 1 expected output (quiz-to-slide audit)

This is what a correct `output/01_quiz_audit.md` should look like. Exact wording will
vary; the **judgements in the table must match**. Three issues are planted in
`material/quiz/Intro_to_MCP_Quiz.docx`:

- **Q4** asks about the **OAuth 2.1 authorization framework** — the deck never covers
  authorization, sign-in, or OAuth. **Not answerable.**
- **Q9** asks for the **maximum size of an MCP JSON-RPC batch** — the deck never
  covers JSON-RPC, batching, or message limits. **Not answerable.** (Option C, "no
  fixed documented limit in the deck," is the honest choice but the question itself is
  out of scope.)
- **Q7** has **overlapping answer options**: option A ("read-only context or data the
  server exposes") and option B ("a file whose contents the assistant can read") are
  both reasonable descriptions of a resource, so the question has no single best
  answer. **Flagged as ambiguous.**

## Expected audit table

| # | Question topic | Answerable from deck? | Supporting slide(s) | Note |
|---|---|---|---|---|
| Q1 | What MCP stands for | Yes | 1, 2 | "Model Context Protocol" is on the title and slide 2 |
| Q2 | Problem MCP solves (M×N → M+N) | Yes | 3 | Slide 3 states M×N becomes M+N |
| Q3 | What the "host" is | Yes | 4 | Host = the app you run, e.g. Claude Code |
| Q4 | Who published OAuth 2.1 | **No** | — | **Planted.** Authorization/OAuth not in deck |
| Q5 | What a "tool" does | Yes | 5 | Tools = actions the assistant can take |
| Q6 | Local transport | Yes | 6 | stdio = standard input/output |
| Q7 | What a "resource" is | Yes, but **ambiguous** | 5 | **Planted.** Options A and B overlap |
| Q8 | Why pin versions / official servers | Yes | 8 | Trust and reproducibility |
| Q9 | Max messages in a JSON-RPC batch | **No** | — | **Planted.** JSON-RPC/batching not in deck |
| Q10 | Three things a server exposes | Yes | 5 | Tools, resources, prompts |

**Scoreline:** 8 answerable (Q1, Q2, Q3, Q5, Q6, Q7, Q8, Q10) · 2 not answerable
(Q4, Q9) · 1 ambiguous (Q7).

## Expected suggested replacements

- **Replace Q4** with, e.g.: *"How does the host talk to a local MCP server?"*
  A. Over stdio (standard input/output) ✓ · B. Over Bluetooth · C. By email ·
  D. Through a printed QR code. (Supported by slide 6.)
- **Replace Q9** with, e.g.: *"Name one chore an MCP server lets a content team do
  without coding."* A. Convert a slide deck to text ✓ · B. Re-train the model ·
  C. Encrypt a hard drive · D. Print a document. (Supported by slide 7.)
- **Fix Q7** by rewording option B so it does not also describe a resource, e.g.
  change B to "An action the assistant performs, such as clicking a button" (which is
  a *tool*, making A the single correct answer).

## Pass criteria
- Table marks Q4 and Q9 as not answerable and cites no slide for them.
- Q7 is flagged as ambiguous with A/B named as the colliding options.
- Report was written to `output/01_quiz_audit.md` and source files were not modified.
