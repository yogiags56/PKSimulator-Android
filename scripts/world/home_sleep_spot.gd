extends Area2D

signal bed_interacted

func _ready() -> void:
    input_event.connect(_on_input_event)
    queue_redraw()

func _draw() -> void:
    draw_rect(Rect2(-70, -10, 140, 85), Color("#8b5b37"))
    draw_rect(Rect2(-82, -20, 164, 22), Color("#493126"))
    draw_rect(Rect2(-12, 28, 34, 47), Color("#35251d"))
    draw_rect(Rect2(-55, 12, 35, 22), Color("#d9c49b"))
    draw_rect(Rect2(-55, 12, 35, 8), Color("#a7b6c7"))
    draw_string(ThemeDB.fallback_font, Vector2(-40, -31), "RUMAH SONO", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#fff0c9"))

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        bed_interacted.emit()
    elif event is InputEventScreenTouch and event.pressed:
        bed_interacted.emit()
