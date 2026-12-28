extends Area2D

signal wardrobe_interacted

func _ready() -> void:
    input_event.connect(_on_input_event)
    queue_redraw()

func _draw() -> void:
    draw_rect(Rect2(-24, -30, 48, 60), Color("#805638"))
    draw_rect(Rect2(-18, -24, 36, 48), Color("#bd9567"))
    draw_rect(Rect2(-3, -24, 3, 48), Color("#805638"))
    draw_circle(Vector2(11, 0), 2.5, Color("#f2d28c"))
    draw_string(ThemeDB.fallback_font, Vector2(-30, 44), "LEMARI", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#fff0c9"))

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        wardrobe_interacted.emit()
    elif event is InputEventScreenTouch and event.pressed:
        wardrobe_interacted.emit()
