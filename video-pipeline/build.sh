#!/bin/bash
# Brand24 Dremel promo v4 - bam-bam-bam-BAAAM throughout, full-bleed boards
set -euo pipefail

BASE=/Users/mj/code/razem/active/outreach/brand24-video
CARDS=$BASE/textcards
SHOTS=$BASE/screenshots
CLIPS=$BASE/frames
OUT=$BASE/output
FPS=30
W=1920
H=1080

rm -f $CLIPS/*.mp4

# --- Text card: hard punch-in (scale-in snap), hold tight ---
make_punch () {
  local IN=$1 DUR=$2 OUT_FILE=$3
  local FRAMES=$(awk "BEGIN{printf \"%d\", ${DUR} * ${FPS}}")
  local SNAP=3
  ffmpeg -y -loop 1 -i "$IN" \
    -vf "scale=${W}*2:${H}*2,zoompan=z='if(lt(on,${SNAP}),1.12-0.04*on,1.0)':d=${FRAMES}:x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':s=${W}x${H}:fps=${FPS},format=yuv420p" \
    -t "$DUR" -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -r $FPS "$OUT_FILE" 2>/dev/null
}

# --- Board: raw screenshot with tight crop, scaled to fill 1920x1080. Static hold. ---
# Args: IN DUR OUT_FILE CROP(w:h:x:y)
make_board () {
  local IN=$1 DUR=$2 OUT_FILE=$3 CROP=$4
  ffmpeg -y -loop 1 -i "$IN" \
    -vf "crop=${CROP},scale=${W}:${H}:flags=lanczos,format=yuv420p" \
    -t "$DUR" -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -r $FPS "$OUT_FILE" 2>/dev/null
}

# --- Board flash: same as board but with a snap-in on first 3 frames for "bam" feel ---
make_flash () {
  local IN=$1 DUR=$2 OUT_FILE=$3 CROP=$4
  local FRAMES=$(awk "BEGIN{printf \"%d\", ${DUR} * ${FPS}}")
  local SNAP=3
  ffmpeg -y -loop 1 -i "$IN" \
    -vf "crop=${CROP},scale=${W}*2:${H}*2,zoompan=z='if(lt(on,${SNAP}),1.08-0.027*on,1.0)':d=${FRAMES}:x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':s=${W}x${H}:fps=${FPS},format=yuv420p" \
    -t "$DUR" -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -r $FPS "$OUT_FILE" 2>/dev/null
}

# Tight crops - each one targets ONE readable piece of data.
# Source screenshots are 1920x1080. Format W:H:X:Y, all 16:9.
# Mentions: chart + Reddit "Dremel rescue" post
CROP_MENTIONS="1160:653:280:200"
# AI: user Q + brand assistant answer intro + first topic heading
CROP_AI="1100:619:320:130"
# Topic: top 2 topic rows - "Repair and Modification 117 / 1.5M / 33.3%"
CROP_TOPIC="1200:675:280:290"
# Influencers: top 4 rows with big reach numbers
CROP_INFLUENCERS="1200:675:280:200"

# ===================================================================
# TIMING: bam-bam-bam-BAAAM, bam-bam-bam-BAAAM, bam-BAAAM, FIN
# ===================================================================
#  1 bam    card1   "They're talking"           0.50s
#  2 bam    card2   "about your brand"          0.50s
#  3 bam    card3   "right now."                0.80s   (held beat)
#  4 BAAAM  mentions board                      2.00s   (product reveal)
#  5 bam    card6   "See what AI says"          1.10s   (longer per feedback)
#  6 bam    topic flash (117 mentions / 33%)    0.55s
#  7 bam    influencer flash (big reach)        0.55s
#  8 BAAAM  AI Brand Assistant hero             2.90s   (money shot)
#  9 bam    card10  "Know what they're saying"  0.70s
# 10 BAAAM  card11  "before they stop."         1.20s
# 11 FIN    end card                            2.20s
# Total: 13.00s
# ===================================================================

echo "[1/11] bam - They're talking"
make_punch "$CARDS/card1.png" 0.50 "$CLIPS/01.mp4"
echo "[2/11] bam - about your brand"
make_punch "$CARDS/card2.png" 0.50 "$CLIPS/02.mp4"
echo "[3/11] bam - right now."
make_punch "$CARDS/card3.png" 0.80 "$CLIPS/03.mp4"
echo "[4a/11] mention stack - card 1 (reddit)"
make_punch "$CARDS/stack1.png" 0.45 "$CLIPS/04a.mp4"
echo "[4b/11] mention stack - card 2 (youtube)"
make_punch "$CARDS/stack2.png" 0.40 "$CLIPS/04b.mp4"
echo "[4c/11] mention stack - card 3 (amazon)"
make_punch "$CARDS/stack3.png" 0.40 "$CLIPS/04c.mp4"
echo "[4d/11] BAAAM - full stack hold"
make_punch "$CARDS/stack4.png" 1.85 "$CLIPS/04d.mp4"
echo "[5/11] bam - See what AI says"
make_punch "$CARDS/card6.png" 1.10 "$CLIPS/05.mp4"
echo "[6/11] bam - topic flash"
make_flash "$SHOTS/04-topic-analysis.png" 0.55 "$CLIPS/06.mp4" "$CROP_TOPIC"
echo "[7/11] bam - influencer flash"
make_flash "$SHOTS/05-influencers.png" 0.55 "$CLIPS/07.mp4" "$CROP_INFLUENCERS"
echo "[9/11] bam - Know what they're saying"
make_punch "$CARDS/card10.png" 1.40 "$CLIPS/09.mp4"
echo "[10/11] BAAAM - before they stop."
make_punch "$CARDS/card11.png" 1.00 "$CLIPS/10.mp4"
echo "[11/11] FIN - end card"
make_punch "$CARDS/card12.png" 2.20 "$CLIPS/11.mp4"

# Concat
echo "[concat] building master (silent)"
LIST=$CLIPS/list.txt
> $LIST
for n in 01 02 03 04a 04b 04c 04d 05 06 07 09 10 11; do
  echo "file '$CLIPS/${n}.mp4'" >> $LIST
done

ffmpeg -y -f concat -safe 0 -i $LIST -c copy "$OUT/brand24-dremel-promo.mp4" 2>/dev/null

echo ""
echo "DONE. Output: $OUT/brand24-dremel-promo.mp4"
ffprobe -v error -show_entries format=duration -of default=nw=1 "$OUT/brand24-dremel-promo.mp4"
