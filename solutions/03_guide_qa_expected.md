# TRAINER KEY — Exercise 3 expected output (HTML guide QA)

`material/guides/prelab_setup.html` has **four planted defects**. A correct
`output/03_guide_qa.md` finds all four and locates each one. Playwright should also
save one screenshot per tab into `output/`.

## The four planted defects

| # | Tab / location | Defect | How Claude detects it | Fix |
|---|---|---|---|---|
| 1 | **Troubleshoot** tab (tab 3) | **Empty content panel.** `<section id="panel-trouble">` has no content. | After clicking tab 3 the snapshot shows an empty panel / no text. | Add the troubleshooting content. |
| 2 | **Install tools** tab (tab 1) | **Broken link (404).** The "two-minute terminal primer" link points to `docs/terminal_basics.html`, which does not exist. | Navigating/clicking the link yields file-not-found. | Fix the href or create the page. |
| 3 | **Install tools** tab (tab 1) | **Image missing alt text.** The "How the pieces connect" diagram `<img>` has no `alt` attribute. | DOM snapshot shows an `img` with no accessible name. | Add descriptive `alt` text. |
| 4 | **Verify** tab (tab 2) | **Command referenced but not in a code block.** Step 3 says to run *"the claude mcp doctor command"* in prose, but that command appears in no `<pre>`/code block. | The text names a command that is not in any copyable code block (and is not a real Claude Code command). | Put a valid, copyable command in a code block, or remove the step. |

## Notes for the trainer
- The tabs switch with plain JavaScript (`.tab-btn` click handlers), so Playwright can
  click each tab by its visible label — this is intentional and part of the exercise.
- The diagram image **does** load (`images/setup_diagram.png` exists); its *only*
  problem is the missing `alt`. If a learner also reports a broken image, that is a
  false positive — the file is present.
- Learners occasionally also flag that `claude mcp doctor` is not a real command. That
  is a fair bonus observation but defect #4 as written is about it not being in a code
  block.

## Pass criteria
- All four defects above are reported, each with its tab/section named.
- Three screenshots (one per tab) saved under `output/`.
- Report saved to `output/03_guide_qa.md`.
