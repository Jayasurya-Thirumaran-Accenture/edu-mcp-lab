# Exercise 2 — Lecture video to notes + MCQs (YouTube Transcript)

**Server used:** `youtube-transcript`
**Tool used:** `get_transcript`
**Video:** *Building Agents with Model Context Protocol* — Mahesh Murag, Anthropic (AI Engineer)
**URL:** https://www.youtube.com/watch?v=kQmXtrmQ5Zg
**Fallback file:** `material/transcripts/fallback_lecture_transcript.txt`

## What you are doing
You will have Claude Code pull the captions/transcript of a real, public MCP talk,
then turn it into study material: a short summary, timestamped key points, and five
multiple-choice questions.

## Copy this prompt into Claude Code

```
Use the youtube-transcript MCP server to fetch the transcript of this video:
  https://www.youtube.com/watch?v=kQmXtrmQ5Zg

From the transcript, create study notes and save them to output/02_video_to_quiz.md
with these sections:
  1. Summary — 5 to 8 sentences capturing the main ideas.
  2. Key points — a bulleted list, each point tagged with an approximate timestamp
     from the transcript (for example "[12:30] ...").
  3. Quiz — 5 multiple-choice questions that test the main ideas. Each question has
     four options (A-D) with the correct answer marked. Vary which letter is correct
     (do not make it "A" every time) and add a one-line explanation under each answer.

Keep every question answerable from the transcript itself.
```

## Fallback — if the transcript tool is blocked or the video has no captions
Some networks block YouTube, the server may be rate-limited, or a video may ship
without captions. If `get_transcript` errors, paste this instead:

```
The YouTube Transcript server could not fetch the transcript. Use the local fallback
instead: read material/transcripts/fallback_lecture_transcript.txt and build the same
output (Summary, timestamped Key points, and 5 MCQs) into output/02_video_to_quiz.md.
```

## How to check it worked
- You saw a `get_transcript` tool call (or used the fallback file).
- `output/02_video_to_quiz.md` has all three sections.
- The 5 questions do not all have the same correct letter, and each has an explanation.

> Expected result (built from the fallback transcript) is in
> `solutions/02_video_to_quiz_expected.md` (trainer key).
