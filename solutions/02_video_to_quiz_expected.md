# TRAINER KEY — Exercise 2 expected output (video → notes + MCQs)

Learners may use the live YouTube transcript (video: *Building Agents with Model
Context Protocol*, Mahesh Murag / Anthropic) **or** the local fallback
(`material/transcripts/fallback_lecture_transcript.txt`). The notes below are built
from the **fallback transcript**, so they are the reliable reference. If a learner
used the live video, the specific wording and timestamps will differ — grade on
**structure and correctness**, not exact matches.

## What a correct `output/02_video_to_quiz.md` contains

**1. Summary (5–8 sentences)** covering: MCP is one shared standard that lets any AI
assistant use any tool; it replaces M×N custom integrations with M+N; the three roles
are host, client, and server; servers expose tools, resources, and prompts; local
servers talk over stdio; and content teams can convert documents, pull transcripts,
and QA web pages without coding — safely, with approval and version pinning.

**2. Key points with timestamps** (from the fallback transcript), for example:
- [01:05] Before MCP, each assistant-to-tool connection was custom-built (M×N).
- [01:40] MCP turns M×N into M+N by wrapping each tool once in a standard shape.
- [02:20] Host = the app you run (Claude Code); client = connector inside it; server = does the work.
- [04:30] Servers expose **tools** (actions)…
- [05:00] …**resources** (read-only data)…
- [05:30] …and **prompts** (reusable templates).
- [06:05] Local servers use the **stdio** transport; remote servers use HTTP.
- [07:40] You approve every tool call; prefer official servers; pin versions; treat web/video text as data.

**3. Five MCQs** — answerable from the transcript, correct letter varied, each with a
one-line explanation. Model set:

1. What does MCP turn M×N integrations into? → **B. M+N** *(each tool is wrapped once in a shared standard).* 
2. Which role is the application the user runs? → **C. The host** *(Claude Code is the host in this lab).* 
3. What is a "tool" in MCP? → **A. An action the assistant can take** *(e.g., convert a file).* 
4. Which transport do the lab's local servers use? → **D. stdio** *(standard input/output on your machine).* 
5. What are the three things a server can expose? → **B. Tools, resources, and prompts** *(act, inform, template).* 

## Pass criteria
- All three sections present; key points carry timestamps.
- Exactly five MCQs, each with four options, a marked answer, and an explanation.
- The correct answers are **not** all the same letter.
- File saved to `output/02_video_to_quiz.md`.
