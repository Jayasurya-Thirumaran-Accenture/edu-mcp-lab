# Exercise 3 — HTML guide QA (Playwright)

**Server used:** `playwright`
**Tools used:** browser navigate / snapshot / click / take screenshot
**File under test:** `material/guides/prelab_setup.html`

## What you are doing
You will have Claude Code open a local HTML page in a real browser, click through its
three tabs, and find the things that are broken. The page has several deliberate
defects for you to catch.

## First time only — install the browser
The Playwright server downloads a browser the first time it runs. If a tool call says
the browser is not installed, run this once in PowerShell:

```
npx playwright install chromium
```

## Copy this prompt into Claude Code

```
Use the playwright MCP server to open this local file in the browser:
  material/guides/prelab_setup.html
(open it with a file:///C:/... URL pointing at the file in this repo).

It is a 3-tab setup guide ("Install tools", "Verify", "Troubleshoot"). Do a quality
check:
  1. Click each of the three tabs and take a page snapshot after each click.
  2. Find every defect on the page. Specifically check for:
     - any tab whose content panel is empty,
     - any link that leads to a missing page (404 / file not found),
     - any image that is missing alt text,
     - any step that tells the reader to run a command that is not shown in a
       copy-pasteable code block.
  3. Take a screenshot of each tab and save the screenshots into output/.
  4. Write a QA report to output/03_guide_qa.md listing each defect with: the tab or
     section it is on, what is wrong, and how to fix it.

Report the exact tab names and link text so a content editor can find each issue.
```

## How to check it worked
- You saw Playwright tool calls (navigate, click, snapshot, screenshot).
- Screenshots for all three tabs are in `output/`.
- `output/03_guide_qa.md` lists **four** distinct defects (see the trainer key).

## If the browser will not start
- "browser is not installed" → run `npx playwright install chromium` (above), then retry.
- The page opens but tabs do not switch → confirm you opened the file from this repo
  (the tabs use plain JavaScript that needs the page's own `<script>` to load).

> Expected result is in `solutions/03_guide_qa_expected.md` (trainer key).
