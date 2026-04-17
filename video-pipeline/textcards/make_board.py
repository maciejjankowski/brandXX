#!/usr/bin/env python3
"""Generate board HTML for each screenshot with tight crop + dark gradient bg."""
import os, sys

BASE = "/Users/mj/code/razem/active/outreach/brand24-video"
SHOTS = f"{BASE}/screenshots"
OUT = f"{BASE}/textcards"

# Each board: src, crop (x,y,w,h in source px), which defines what region to show.
# Screenshots are 1920x1080 source. Board shows that region scaled to fit.
BOARDS = [
    # (name, src_filename, crop_x, crop_y, crop_w, crop_h)
    ("board_mentions", "01-mentions-dashboard.png", 260, 120, 1180, 664),
    ("board_ai",       "03-ai-assistant.png",       320, 125, 1100, 620),
    ("board_topic",    "04-topic-analysis.png",     270, 190, 1180, 664),
    ("board_influencers","05-influencers.png",      270, 190, 1180, 664),
]

HTML_TMPL = """<!DOCTYPE html>
<html><head><style>
*{{margin:0;padding:0;box-sizing:border-box}}
html,body{{width:1920px;height:1080px;overflow:hidden;font-family:sans-serif}}
.bg{{width:100%;height:100%;background:radial-gradient(ellipse at 50% 45%, #1e2a4a 0%, #0a0e1a 55%, #040610 100%);display:flex;align-items:center;justify-content:center}}
.frame{{
  width:1680px;height:945px;
  border-radius:18px;
  overflow:hidden;
  box-shadow:0 40px 120px rgba(0,0,0,0.65), 0 0 0 1px rgba(255,255,255,0.08), inset 0 0 0 1px rgba(255,255,255,0.06);
  position:relative;
  background:#fff;
}}
.frame img{{
  position:absolute;
  left:{left}px;top:{top}px;
  width:{imgw}px;height:{imgh}px;
  image-rendering:-webkit-optimize-contrast;
}}
</style></head>
<body><div class="bg"><div class="frame"><img src="file://{src_path}"/></div></div></body></html>
"""

# Frame is 1680x945 (16:9). We show a crop (cx,cy,cw,ch) of the 1920x1080 source.
# To fit the crop exactly into the frame: scale source by (1680/cw).
# Then position source so (cx, cy) maps to (0, 0) of the frame.
FRAME_W, FRAME_H = 1680, 945

for name, fn, cx, cy, cw, ch in BOARDS:
    src_path = f"{SHOTS}/{fn}"
    # Scale source so that cw maps to FRAME_W
    scale = FRAME_W / cw
    imgw = int(1920 * scale)
    imgh = int(1080 * scale)
    left = int(-cx * scale)
    top = int(-cy * scale)

    html = HTML_TMPL.format(src_path=src_path, left=left, top=top, imgw=imgw, imgh=imgh)
    out_path = f"{OUT}/{name}.html"
    with open(out_path, "w") as f:
        f.write(html)
    print(f"wrote {out_path}")
