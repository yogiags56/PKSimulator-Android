extends Area2D

signal interacted(npc_name: String, lines: Array[String])

@export var npc_name := "Pak Darto"
@export var dialogue: Array[String] = [
    "Pagi, Sono! Bagaimana hasil sadapan hari ini?",
    "Kalau hujan deras, hati-hati jalan kebun bisa licin.",
    "Jangan lupa istirahat. Kebun bisa menunggu."
]

func _ready() -> void:
    input_event.connect(_on_input_event)
    queue_redraw()

func _draw() -> void:
    draw_rect(Rect2(-13, 15, 26, 5), Color("#39452d"))
    draw_rect(Rect2(-12, -2, 24, 20), Color("#8b5638"))
    draw_rect(Rect2(-9, -20, 18, 19), Color("#c98f68"))
    draw_rect(Rect2(-10, -23, 20, 7), Color("#33271f"))
    draw_rect(Rect2(-10, -8, 20, 6), Color("#49352b"))
    draw_rect(Rect2(-6, -13, 3, 3), Color("#211a17"))
    draw_rect(Rect2(3, -13, 3, 3), Color("#211a17"))
    draw_rect(Rect2(-4, -4, 8, 3), Color("#33251f"))
    draw_string(ThemeDB.fallback_font, Vector2(-32, -31), npc_name, HORIZONTAL_ALIGNMENT_LEFT, 90, 11, Color("#fff0c9"))

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        interacted.emit(npc_name, dialogue)
    elif event is InputEventScreenTouch and event.pressed:
        interacted.emit(npc_name, dialogue)
