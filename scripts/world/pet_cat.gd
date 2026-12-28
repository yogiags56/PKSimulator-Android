extends Area2D

signal interacted(cat: Node)

@export var cat_name: String = "Belang"
@export var fur_color: Color = Color("#d9d1bd")
@export var patch_color: Color = Color("#5b5148")
@export var wander_bounds := Rect2(650, 785, 300, 170)
@export var walk_speed: float = 34.0

var _target_position := Vector2.ZERO
var _idle_timer := 1.5
var _walk_phase := 0.0
var _tail_phase := 0.0
var _facing := 1.0
var _action := "idle"
var _action_timer := 0.0
var _rng := RandomNumberGenerator.new()

func _ready() -> void:
    add_to_group("pet_cats")
    _rng.randomize()
    _target_position = global_position
    input_event.connect(_on_input_event)
    PetManager.cat_fed.connect(_on_fed)
    PetManager.cat_petted.connect(_on_petted)
    queue_redraw()

func _process(delta: float) -> void:
    _tail_phase += delta * 5.0
    if _action_timer > 0.0:
        _action_timer = maxf(0.0, _action_timer - delta)
        if _action_timer == 0.0:
            _action = "idle"
    elif _action == "idle":
        _idle_timer -= delta
        if _idle_timer <= 0.0:
            _choose_wander_target()
    elif _action == "walk":
        var offset := _target_position - global_position
        if offset.length() < 5.0:
            _action = "idle"
            _idle_timer = _rng.randf_range(1.5, 4.0)
        else:
            _facing = signf(offset.x) if absf(offset.x) > 1.0 else _facing
            global_position += offset.normalized() * walk_speed * delta
            _walk_phase += delta * 12.0
    queue_redraw()

func _choose_wander_target() -> void:
    _target_position = Vector2(
        _rng.randf_range(wander_bounds.position.x, wander_bounds.end.x),
        _rng.randf_range(wander_bounds.position.y, wander_bounds.end.y)
    )
    _action = "walk"

func _draw() -> void:
    var bob := 1.0 if _action == "walk" and int(_walk_phase) % 2 == 0 else 0.0
    var leg_shift := 2.0 if _action == "walk" and int(_walk_phase) % 2 == 0 else -1.0
    var tail_sway := sin(_tail_phase) * 3.0
    draw_rect(Rect2(-17, 8, 34, 5), Color("#30432b"))
    # Tail sways while idle and walking.
    draw_rect(Rect2(12 * _facing, 0 + tail_sway, 10 * _facing, 4), patch_color)
    # Legs animate in alternating pairs.
    draw_rect(Rect2(-11, 7 + bob + leg_shift, 7, 7), fur_color)
    draw_rect(Rect2(4, 7 + bob - leg_shift, 7, 7), fur_color)
    draw_rect(Rect2(-15, -5 + bob, 30, 16), fur_color)
    draw_rect(Rect2(-12, -13 + bob, 8, 10), fur_color)
    draw_rect(Rect2(4, -13 + bob, 8, 10), fur_color)
    draw_rect(Rect2(-12, -13 + bob, 5, 6), patch_color)
    draw_rect(Rect2(7, -13 + bob, 5, 6), patch_color)
    draw_rect(Rect2(-10, -19 + bob, 20, 17), fur_color)
    draw_rect(Rect2(-10, -24 + bob, 7, 9), fur_color)
    draw_rect(Rect2(3, -24 + bob, 7, 9), fur_color)
    draw_rect(Rect2(-9, -24 + bob, 5, 6), patch_color)
    draw_rect(Rect2(4, -24 + bob, 5, 6), patch_color)
    draw_rect(Rect2(-6, -12 + bob, 3, 3), Color("#28231f"))
    draw_rect(Rect2(3, -12 + bob, 3, 3), Color("#28231f"))
    draw_rect(Rect2(-1, -7 + bob, 3, 2), Color("#bd7774"))
    if _action == "eat":
        draw_rect(Rect2(-4, 1, 8, 3), Color("#bd7774"))
    elif _action == "sleep":
        draw_rect(Rect2(-7, -10, 14, 2), Color("#28231f"))

func _on_fed() -> void:
    _action = "eat"
    _action_timer = 2.0
    _target_position = global_position

func _on_petted() -> void:
    _action = "idle"
    _action_timer = 1.2
    _target_position = global_position

func get_save_data() -> Dictionary:
    return {"x": global_position.x, "y": global_position.y}

func load_save_data(data: Dictionary) -> void:
    global_position = Vector2(float(data.get("x", global_position.x)), float(data.get("y", global_position.y)))
    _target_position = global_position

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
    if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
        interacted.emit(self)
    elif event is InputEventScreenTouch and event.pressed:
        interacted.emit(self)
