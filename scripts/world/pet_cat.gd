extends Area2D

signal interacted(cat: Node)

@export var cat_name: String = "Belang"
@export var fur_color: Color = Color("#d9d1bd")
@export var patch_color: Color = Color("#5b5148")

func _ready() -> void:
    add_to_group("pet_cats")
    input_event.connect(_on_input_event)
    queue_redraw()

func _draw() -> void:
    # Shadow and compact pixel-art cat silhouette.
    draw_rect(Rect2(-17, 8, 34, 5), Color("#30432b"))
    draw_rect(Rect2(-15, -5, 30, 16), fur_color)
    draw_rect(Rect2(-12, -13, 8, 10), fur_color)
    draw_rect(Rect2(4, -13, 8, 10), fur_color)
    draw_rect(Rect2(-12, -13, 5, 6), patch_color)
    draw_rect(Rect2(7, -13, 5, 6), patch_color)
    draw_rect(Rect2(-10, -19, 20, 17), fur_color)
    draw_rect(Rect2(-10, -24, 7, 9), fur_color)
    draw_rect(Rect2(3, -24, 7, 9), fur_color)
    draw_rect(Rect2(-9, -24, 5, 6), patch_color)
    draw_rect(Rect2(4, -24, 5, 6), patch_color)
    draw_rect(Rect2(-6, -12, 3, 3), Color("#28231f"))
    draw_rect(Rect2(3, -12, 3, 3), Color("#28231f"))
    draw_rect(Rect2(-1, -7, 3, 2), Color("#bd7774"))
    draw_rect(Rect2(12, 0, 8, 4), patch_color)

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        interacted.emit(self)
    elif event is InputEventScreenTouch and event.pressed:
        interacted.emit(self)
