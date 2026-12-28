extends CharacterBody2D

## Sono: mobile-first top-down player controller with a temporary procedural sprite.

@export var move_speed: float = 150.0

var facing: Vector2 = Vector2.DOWN
var _walk_clock: float = 0.0

const SKIN := Color("#d99a70")
const BEARD := Color("#33251f")
const SHIRT := Color("#315d9b")
const SHIRT_LIGHT := Color("#4779b6")
const TROUSERS := Color("#55412f")
const BOOTS := Color("#283d2e")
const HAIR := Color("#29221e")

func _ready() -> void:
    add_to_group("player")
    motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
    queue_redraw()

func _physics_process(delta: float) -> void:
    var input_vector := Input.get_vector("move_left", "move_right", "move_up", "move_down")
    velocity = input_vector * move_speed

    if input_vector.length_squared() > 0.01:
        facing = input_vector.normalized()
        _walk_clock += delta * 11.0
    else:
        _walk_clock = 0.0

    move_and_slide()
    queue_redraw()

func _draw() -> void:
    var bob := 1.0 if velocity.length_squared() > 1.0 and int(_walk_clock) % 2 == 0 else 0.0
    # Shadow
    draw_rect(Rect2(-13, 17, 26, 5), Color("#30432b"))
    # Boots and legs
    draw_rect(Rect2(-11, 10 + bob, 8, 10), TROUSERS)
    draw_rect(Rect2(3, 10 - bob, 8, 10), TROUSERS)
    draw_rect(Rect2(-12, 18 + bob, 10, 5), BOOTS)
    draw_rect(Rect2(2, 18 - bob, 10, 5), BOOTS)
    # Broad torso and round belly
    draw_rect(Rect2(-15, -7, 30, 21), SHIRT)
    draw_rect(Rect2(-17, -3, 34, 12), SHIRT_LIGHT)
    draw_rect(Rect2(-12, 9, 24, 4), Color("#47372b"))
    # Head, hair and full beard
    draw_rect(Rect2(-9, -24, 18, 17), SKIN)
    draw_rect(Rect2(-10, -27, 20, 6), HAIR)
    draw_rect(Rect2(-8, -19, 16, 11), BEARD)
    draw_rect(Rect2(-6, -12, 12, 5), BEARD)
    # Face details visible from the front; side/back remain readable silhouettes.
    if facing.y >= -0.4:
        draw_rect(Rect2(-5, -19, 2, 2), Color("#201a17"))
        draw_rect(Rect2(3, -19, 2, 2), Color("#201a17"))
    # Small shirt buttons
    draw_rect(Rect2(-1, -3, 2, 2), Color("#e7d7a4"))

    # Direction marker on back-facing view
    if facing.y < -0.4:
        draw_rect(Rect2(-7, -21, 14, 8), HAIR)

func get_facing_direction() -> Vector2:
    return facing
