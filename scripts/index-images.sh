#!/bin/bash
rm _photos/* assets/photos/* assets/thumbnails/* 2>/dev/null || true
for src in photos/*; do
	name="$(basename "$src")"
	asset="assets/photos/$name"
	thumb="assets/thumbnails/$name"
	magick "$src" -auto-orient -strip "assets/photos/$name" 2>/dev/null
	magick "$asset" -thumbnail 'x512>' "$thumb" 2>/dev/null
	read width height < <(identify -format '%w %h' "$asset" 2>/dev/null)
	read thumb_width thumb_height < <(identify -format '%w %h' "$thumb" 2>/dev/null)
	printf -- \
		'---\nimage: %s\nthumbnail: %s\nwidth: %s\nheight: %s\nthumb_width: %s\nthumb_height: %s\n---\n' \
		"$asset" "$thumb" "$width" "$height" "$thumb_width" "$thumb_height" \
		> "_photos/$name.markdown"
done
