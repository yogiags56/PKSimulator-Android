extends Area2D

signal interacted

func _ready() -> void:
    input_event.connect(_on_input_event)
    queue_redraw()

func _draw() -> void:
    draw_rect(Rect2(-25, 10, 50, 8), Color("#59402b"))
    draw_rect(Rect2(-22, -20, 44, 32), Color("#a96f42"))
    draw_rect(Rect2(-28, -25, 56, 9), Color("#513522"))
    draw_rect(Rect2(-18, -13, 36, 15), Color("#e6c98d"))
    draw_string(ThemeDB.fallback_font, Vector2(-19, -2), "WARUNG", HORIZONTAL_ALIGNMENT_LEFT, 40, 9, Color("#39271d"))

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        interacted.emit()
    elif event is InputEventScreenTouch and event.pressed:
        interacted.emit()
