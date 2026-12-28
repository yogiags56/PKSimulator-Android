extends Area2D

signal shower_interacted

func _ready() -> void:
    input_event.connect(_on_input_event)
    queue_redraw()

func _draw() -> void:
    draw_rect(Rect2(-20, -18, 40, 44), Color("#7aa9b8"))
    draw_rect(Rect2(-14, -12, 28, 32), Color("#b8d9dc"))
    draw_rect(Rect2(-7, -25, 14, 8), Color("#647f88"))
    draw_string(ThemeDB.fallback_font, Vector2(-27, 39), "KAMAR MANDI", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#fff0c9"))

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        shower_interacted.emit()
    elif event is InputEventScreenTouch and event.pressed:
        shower_interacted.emit()
