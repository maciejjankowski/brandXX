# brandXX

Two-part deliverable for a Brand24 recruitment round, April 2026.

Both parts were built end-to-end by one person working with Claude as the pair. No online video tools, no online design tools, no LinkedIn-slop generators. Everything below is either handwritten or produced by local scripts in this repo (ffmpeg + headless Chrome + Playwright).

---

## Part 1 — Decision-making process

A proposal for Brand24 on how to capture, remember, and retrieve decisions so the same questions stop resurfacing. Built on top of a live framework (nSENS → the-template → RAZEM) with 300+ decisions already logged in production use.

- **Presentation (primary):** https://maciejjankowski.com/razem/brand24-knowledge-management.html — slide form, readable in 5 minutes.
- **[decision-process/one-pager.md](decision-process/one-pager.md)** — full written proposal (backup, deeper detail). Problem, three-layer architecture (capture / memory / retrieval), decision card fields, AI persona layer, 30-day pilot plan, success metrics.

Start with the presentation. Open the one-pager if you want the long-form.

---

## Part 2 — Video pipeline

A 30-second remarketing video for Brand24 (using Dremel monitoring data, because of their excellent real-time-marketing presence on Threads). Produced in ~3 hours across 7 iterations, no external tools.

- **[video-pipeline/PROCESS.md](video-pipeline/PROCESS.md)** — how the video was made, start to finish. What was automated, what was handwritten, what didn't work, what's still unsolved.
- **[video-pipeline/storyboard.md](video-pipeline/storyboard.md)** — the original 12-shot storyboard, written before any pixels. Shot list, timings, copy, production options.
- **[video-pipeline/build.sh](video-pipeline/build.sh)** — the ffmpeg assembly pipeline. Idempotent. Reads text cards + screenshots + stack states, outputs the master mp4.
- **[video-pipeline/textcards/](video-pipeline/textcards/)** — HTML templates for kinetic text cards and the stacked mention reveals.
- **[video-pipeline/screenshots/](video-pipeline/screenshots/)** — raw captures from a Brand24 trial account monitoring Dremel, plus individual mention cards extracted with yellow "Dremel" highlights.
- **[video-pipeline/output/brand24-dremel-promo.mp4](video-pipeline/output/brand24-dremel-promo.mp4)** — the final video, 11.8s, silent, 1920x1080.

---

## Philosophy

Both parts share the same bet: **the tool should earn its keep by surviving the first real use, not by looking impressive in a demo.** The decision card earns its keep when someone actually finds a decision from six months ago; the video pipeline earns its keep when a second iteration takes minutes, not hours.

Everything here is reproducible. `build.sh` rebuilds the video. The decision card template drops into any tool Brand24 already uses. Iteration is the feature.
