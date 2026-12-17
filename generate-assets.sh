#!/bin/sh
# Regenerates the raster images derived from static/images/stoat.svg,
# taking their text and sizes from hugo.toml.
# Needs hugo (install via mise), jq, ImageMagick (6 or 7) and the DejaVu Sans fonts.
set -e
cd "$(dirname "$0")"

config=$(hugo config --format json)
setting() {
	printf '%s' "$config" | jq -er "$1"
}
TITLE=$(setting .title)
SRC=static/$(setting .params.socialimage.src)
WIDTH=$(setting .params.socialimage.width)
HEIGHT=$(setting .params.socialimage.height)
TAGLINE=$(setting .params.socialimage.tagline)

if command -v magick >/dev/null 2>&1; then
	IM=magick
else
	IM=convert
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Link-preview image for LinkedIn, Slack and so on (they don't show SVG)
"$IM" -background none -density 300 static/images/stoat.svg -resize x220 "$work/logo.png"
"$IM" -background none -size 640x -font DejaVu-Sans -fill '#1c1a17' -pointsize 44 \
	caption:"$TAGLINE" "$work/tagline.png"
"$IM" -size "${WIDTH}x${HEIGHT}" xc:'#f7f3ec' -gravity northwest \
	"$work/logo.png" -geometry +70+205 -composite \
	"$work/tagline.png" -geometry +504+320 -composite \
	-font DejaVu-Sans-Bold -fill '#1c1a17' -pointsize 88 -annotate +500+195 "$TITLE" \
	-fill '#9a4a2a' -draw "rectangle 0,$((HEIGHT - 24)) $WIDTH,$HEIGHT" \
	-strip -depth 8 "$SRC"

echo "Wrote $SRC"
