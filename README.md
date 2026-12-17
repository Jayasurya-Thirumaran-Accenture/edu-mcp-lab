# edu-mcp-lab — Connecting Claude Code to Your Content Tools with MCP

A hands-on starter repo for **content developers and trainers** (no coding required).
You will connect three ready-made MCP servers to **Claude Code** and use them on real
teaching material: audit a quiz against a slide deck, turn a lecture video into notes
and quiz questions, and QA an HTML guide in a real browser.

> **The analogy for the whole lab:** Claude Code is a colleague in a room that holds
> only your project folder. Each MCP server is a key to another room — one full of
> documents, one with a web browser in it. *You* choose which keys the colleague gets,
> and every door that is opened is written down in a log.

## What's in here

| Path | What it is |
|---|---|
| `material/slides/Intro_to_MCP.pptx` | Sample 9-slide deck on MCP basics (original content) |
| `material/quiz/Intro_to_MCP_Quiz.docx` | 10-question quiz (some questions are *deliberately* off-topic) |
| `material/transcripts/fallback_lecture_transcript.txt` | Backup lecture transcript if YouTube is blocked |
| `material/guides/prelab_setup.html` | 3-tab HTML guide with *deliberate* defects to find |
| `prompts/` | The exact prompt to paste for each of the three exercises |
| `solutions/` | **Trainer-only** answer keys (what each exercise should produce) |
| `scripts/verify_setup.ps1` | Checks your tools are installed; prints PASS/FAIL |
| `.mcp.json.example` | The finished server config — you build your own `.mcp.json` in the lab |
| `.claude/settings.json` | A least-privilege permission baseline (no MCP tools allowed yet) |
| `output/` | Everything Claude Code generates goes here (git-ignored) |

## Prerequisites

- **Claude Code** installed and signed in
- **Git**
- **Python 3.10+** with **uv** (provides `uvx`)
- **Node.js 20+** (provides `npx`)
- A code editor (VS Code or similar)

Windows + PowerShell is the primary platform for this lab. macOS/Linux work too; a few
commands have a short "on macOS/Linux" note in the guide.

## Fork-and-go

1. **Fork** this repo on GitHub, then clone your fork:
   ```
   git clone https://github.com/<your-username>/edu-mcp-lab.git
   cd edu-mcp-lab
   ```
2. **Verify your tools** (Windows PowerShell):
   ```
   powershell -ExecutionPolicy Bypass -File .\scripts\verify_setup.ps1
   ```
   Every line should say `[PASS]`. Fix any `[FAIL]` line, reopen PowerShell, re-run.

   > macOS/Linux: there is no `.ps1` here; check by hand with
   > `python3 --version; uv --version; node --version; npx --version; claude --version`.
3. **Follow the hands-on guide** (`MCP_Content_Team_Hands-on`, provided separately as
   `.docx`/`.html`). It walks you through building `.mcp.json`, approving the servers,
   and running the three exercises below.

## The three exercises

1. **Quiz-to-slide audit** (MarkItDown) — convert the deck and quiz to Markdown and
   check that every quiz question can be answered from the deck. → `prompts/01_quiz_audit.md`
2. **Lecture video → notes + MCQs** (YouTube Transcript) — pull a talk's transcript and
   draft study notes and questions. → `prompts/02_video_to_quiz.md`
3. **HTML guide QA** (Playwright) — open the setup guide in a browser and find every
   defect. → `prompts/03_guide_qa.md`

## Pinned server versions (set at build time)

| Server | Launch command |
|---|---|
| `markitdown` | `uvx markitdown-mcp==0.0.1a9` |
| `youtube-transcript` | `npx -y @kimtaeyoon83/mcp-server-youtube-transcript@0.1.1` |
| `playwright` | `npx @playwright/mcp@0.0.87` |

> On native Windows, the two `npx` servers are wrapped as `cmd /c npx ...` in
> `.mcp.json`. See `.mcp.json.example`.

## Safety notes
- Only connect **official / well-known** servers, and **pin the version**.
- Content from the web, a video, or a PDF can contain hidden instructions — treat it as
  **data, not orders**.
- Never paste learner personal information into an MCP tool.
- Keep secrets out of `.mcp.json`; use environment variables or
  `.claude/settings.local.json` (git-ignored).

---
Sample content is original teaching material, released CC BY 4.0. Trainers: keep the
`solutions/` folder out of the learner-facing hand-out.
