extends Node2D

## Minimal boot scene for the first Godot project milestone.
## Replace this placeholder with the interactive village scene in the next milestone.

const BACKGROUND := Color("#304b32")
const GRASS_A := Color("#527a3c")
const GRASS_B := Color("#608847")
const PANEL := Color("#26352b")
const CREAM := Color("#f3e7c5")
const ACCENT := Color("#e5c66d")

func _draw() -> void:
	var bounds := get_viewport_rect()
	draw_rect(bounds, BACKGROUND)

	# Simple pixel-style ground pattern; temporary until tileset integration.
	for y in range(0, int(bounds.size.y), 32):
		for x in range(0, int(bounds.size.x), 32):
			var tint: Color = GRASS_A if ((x / 32 + y / 32) % 2 == 0) else GRASS_B
			draw_rect(Rect2(x, y, 30, 30), tint)

	var panel_rect := Rect2(120, 95, bounds.size.x - 240, 350)
	draw_rect(panel_rect, PANEL)
	draw_rect(panel_rect, ACCENT, false, 4.0)

	var font: Font = ThemeDB.fallback_font
	draw_string(font, Vector2(165, 165), "PETANI KARET SIMULATOR", HORIZONTAL_ALIGNMENT_LEFT, -1, 34, CREAM)
	draw_string(font, Vector2(165, 215), "Sono's village life begins here.", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, ACCENT)
	draw_string(font, Vector2(165, 285), "Godot 4 | Android | 2D Top-Down", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, CREAM)
	draw_string(font, Vector2(165, 355), "Milestone 0: Project foundation", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, CREAM)

func _ready() -> void:
	queue_redraw()
