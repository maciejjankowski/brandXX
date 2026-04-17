# Brand24 Dremel promo - how it was made

**Output:** `output/brand24-dremel-promo.mp4` - 11.8s, 1920x1080, silent.
**Date:** 2026-04-17.
**Total production time:** ~3 hours across 7 iterations (browsing threads in mean time, eating, bathroom, smoking, playing with the cat).

## Process

1. **Benchmark analysis.** Analyzed the reference Semrush remarketing video directly - no online tools, no third-party AI. Extracted the rhythm (text card / product screen / text card), typography language (single large word per frame, kinetic), colour logic (warm gradients for text, real UI for product), and the "works muted, no voiceover" principle.

2. **Storyboard.** Wrote a 12-shot storyboard (`2026-04-16_brand24-video-promo-storyboard.md`) before any pixels. Shot list, timings, copy, platform variants, A/B testing plan.

3. **Brand24 trial via Playwright.** Full automation: navigated to brand24.com, filled the signup form with Maciej's gmail, dismissed cookies, created a monitoring project for Dremel (three variants: `Dremel, #dremel, @dremel`), waited for the dashboard to populate (~3 min for real mentions to land).

4. **Screenshots via Playwright.** Viewport set to 1920x1080, iframes hidden via injected CSS, navigated to each of the five key screens (Mentions, Analysis, AI Brand Assistant, Topic Analysis, Influencers & Sources). For the AI Brand Assistant I typed a Dremel-specific question, waited for the full streamed response, then captured.

5. **Individual mention extraction.** To build the "stacked mentions" hero, I identified the DOM structure of mention cards (`article.sc-islFiG`), injected a DOM walker that wraps every occurrence of "Dremel" in a `<mark>` with yellow background, then for each chosen mention (Reddit, YouTube, Amazon, TikTok) scrolled it into view, took a viewport screenshot, and cropped to the element bounding box with ffmpeg.

6. **Text cards.** Wrote seven standalone HTML files with CSS gradients + 200-320px Helvetica Neue Black. Rendered each to 1920x1080 PNG via headless Chrome (`--screenshot` flag).

7. **Stack reveal.** Generated four HTML files (stack1-4) showing progressively more mention cards on a dark radial-gradient canvas. Rendered each to PNG. Hard-cut between states gives a bam-bam-bam-BAAAM rhythm as cards appear.

8. **Assembly.** `build.sh` wraps ffmpeg. Each shot becomes its own mp4 clip with the right motion (text cards get a 3-frame punch-in from 1.12x; product shots get Ken Burns or static holds). `concat` demuxer stitches everything, silent output.

9. **Iteration.** Seven versions. First draft had buzzing synth music, monotonous timing, and white backgrounds revealed by zoom. Feedback loop: cut the audio, rewrote timing to bam-bam-bam-BAAAM cadence, ditched the dark-frame composition (zoom ate the edges), replaced the plain mentions chart with the stacked-cards hero, yellow-highlighted "Dremel" throughout, removed a weak hero shot, rebalanced closing taps.

## Guidance from MJ (accents, not steps)

- Brand choice: Dremel, because of their Threads RTM style.
- "Anything goes" for music - which later became "cut it, it's buzzing."
- "Make the boards bigger or make the bg the same colour as the boards."
- "Same cadence for screenshots: bam bam bam BAAAM."
- "Crop individual comments out of Brand24 and stack them."
- "Highlight Dremel in yellow."
- Timing micro-adjustments on closing shots.

## Unsolved problem

**The white background on the mention cards is still there.** Brand24's UI is light-themed - the mention cards themselves have white internal backgrounds, and every time we tried to sit them on a dark canvas, ffmpeg's zoom filter would eat the dark edges and leave the white dominating the frame. We worked around it by (a) making the dark canvas composed, not ffmpeg-generated, and (b) avoiding zoom on the hero stack - but the cards themselves are still Brand24-white inside. The real fix is either a dark-theme mode for Brand24 or a custom re-skin with overlays, neither worth the effort for a single-take deliverable.

## What's in the repo

```
active/outreach/brand24-video/
├── build.sh                  # ffmpeg pipeline, idempotent
├── screenshots/              # raw captures + cropped mentions
├── textcards/                # HTML + rendered PNGs (text cards + stack states + boards)
├── frames/                   # intermediate per-shot mp4 clips
├── output/brand24-dremel-promo.mp4
└── PROCESS.md                # this file
```

Credentials for the trial account are in `.env.brand24-trial` (gitignored).
