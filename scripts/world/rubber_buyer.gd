extends Area2D

signal interacted

@export var npc_name: String = "Pak Nur"

func _ready() -> void:
    input_event.connect(_on_input_event)
    queue_redraw()

func _draw() -> void:
    # Temporary pixel-art buyer NPC: cap, shirt, face and counter marker.
    draw_rect(Rect2(-13, 12, 26, 7), Color("#30432b"))
    draw_rect(Rect2(-12, -16, 24, 29), Color("#8c593b"))
    draw_rect(Rect2(-10, -29, 20, 18), Color("#d99a70"))
    draw_rect(Rect2(-12, -32, 24, 7), Color("#293c2c"))
    draw_rect(Rect2(-8, -39, 16, 9), Color("#405b39"))
    draw_rect(Rect2(-9, -16, 18, 9), Color("#33251f"))
    draw_rect(Rect2(-5, -23, 2, 2), Color("#201a17"))
    draw_rect(Rect2(3, -23, 2, 2), Color("#201a17"))
    draw_rect(Rect2(-24, 18, 48, 5), Color("#e5c66d"))

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        interacted.emit()
    elif event is InputEventScreenTouch and event.pressed:
        interacted.emit()
