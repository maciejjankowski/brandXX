#!/usr/bin/env python3
"""Generate 4 state HTML files for stacked mentions reveal."""

BASE = "/Users/mj/code/razem/active/outreach/brand24-video"
SHOTS = f"{BASE}/screenshots"
OUT = f"{BASE}/textcards"

# 4 cards. (filename, height)
CARDS = [
    ("mention-reddit.png", 220),
    ("mention-youtube.png", 242),
    ("mention-amazon.png", 220),
    ("mention-tiktok.png", 242),
]

CARD_W = 1010
GAP = 16
STACK_H = sum(h for _, h in CARDS) + GAP * (len(CARDS) - 1)
TOP_MARGIN = (1080 - STACK_H) // 2
LEFT = (1920 - CARD_W) // 2

# Compute each card's y position
positions = []
y = TOP_MARGIN
for fn, h in CARDS:
    positions.append((fn, y, h))
    y += h + GAP

CSS_BASE = """
*{margin:0;padding:0;box-sizing:border-box}
html,body{width:1920px;height:1080px;overflow:hidden;font-family:sans-serif}
.bg{width:100%;height:100%;background:radial-gradient(ellipse at 50% 45%, #1e2a4a 0%, #0a0e1a 55%, #040610 100%);position:relative}
.card{
  position:absolute;
  left:""" + str(LEFT) + """px;
  width:""" + str(CARD_W) + """px;
  border-radius:12px;
  overflow:hidden;
  box-shadow:0 16px 48px rgba(0,0,0,0.55), 0 0 0 1px rgba(255,255,255,0.08);
}
.card img{width:100%;display:block}
"""

for n in range(1, len(CARDS) + 1):
    cards_html = ""
    for i in range(n):
        fn, y, h = positions[i]
        cards_html += f'<div class="card" style="top:{y}px;height:{h}px"><img src="file://{SHOTS}/{fn}"/></div>\n'
    html = f"""<!DOCTYPE html>
<html><head><style>{CSS_BASE}</style></head>
<body><div class="bg">
{cards_html}
</div></body></html>"""
    with open(f"{OUT}/stack{n}.html", "w") as f:
        f.write(html)
    print(f"wrote stack{n}.html with {n} cards")
