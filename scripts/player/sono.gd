extends CharacterBody2D

## Sono player controller. Procedural placeholder art supports outfit-state testing
## until the approved production sprite atlas is imported.

enum Outfit { WORK, HOME_SINGLET, HOME_SHIRTLESS, SLEEP }

signal bath_status_changed(is_bathed: bool)

@export var move_speed: float = 150.0
@export var starting_outfit: Outfit = Outfit.WORK

var facing: Vector2 = Vector2.DOWN
var outfit: Outfit = Outfit.WORK
var _walk_clock: float = 0.0
var has_bathed: bool = false
var activity_locked: bool = false
var _animated_sprite: AnimatedSprite2D

const WORK_SPRITE_FRAMES_PATH := "res://assets/sprites/sono/sono_work_frames_v2.tres"

const SKIN := Color("#d99a70")
const SKIN_LIGHT := Color("#e9ad83")
const BEARD := Color("#33251f")
const SHIRT := Color("#77736b")
const SHIRT_LIGHT := Color("#918b80")
const SINGLET := Color("#eee5d3")
const SHORTS := Color("#34465f")
const TROUSERS := Color("#705238")
const BOOTS := Color("#354b2b")
const HAIR := Color("#29221e")
const CAP := Color("#8a6938")

func _ready() -> void:
    add_to_group("player")
    motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
    set_outfit(starting_outfit)
    _animated_sprite = get_node_or_null("AnimatedSprite2D") as AnimatedSprite2D
    _load_work_sprite_frames_if_available()
    _update_sprite_animation()

func _physics_process(delta: float) -> void:
    if activity_locked:
        velocity = Vector2.ZERO
        move_and_slide()
        _update_sprite_animation()
        return
    var input_vector := Input.get_vector("move_left", "move_right", "move_up", "move_down")
    velocity = input_vector * move_speed

    if input_vector.length_squared() > 0.01:
        facing = input_vector.normalized()
        _walk_clock += delta * 11.0
    else:
        _walk_clock = 0.0

    move_and_slide()
    _update_sprite_animation()
    queue_redraw()

func set_outfit(next_outfit: Outfit) -> void:
    outfit = next_outfit
    _update_sprite_animation()
    queue_redraw()

func get_outfit() -> Outfit:
    return outfit

func take_shower() -> void:
    set_bathed(true)
    set_activity_locked(false)

func set_activity_locked(value: bool) -> void:
    activity_locked = value
    if value:
        velocity = Vector2.ZERO

func set_bathed(value: bool) -> void:
    if has_bathed == value:
        return
    has_bathed = value
    bath_status_changed.emit(has_bathed)


func _draw() -> void:
    # Keep procedural art as fallback until real SpriteFrames are assigned.
    # The current atlas only contains the work outfit. Home and sleep outfits
    # deliberately keep using the procedural drawing until their own atlases exist.
    if outfit == Outfit.WORK and _has_configured_sprite() and _animated_sprite.visible:
        return
    var moving := velocity.length_squared() > 1.0
    var bob := 1.0 if moving and int(_walk_clock) % 2 == 0 else 0.0
    var is_home := outfit != Outfit.WORK
    var is_shirtless := outfit == Outfit.HOME_SHIRTLESS or outfit == Outfit.SLEEP

    # Shadow and legs: home outfits use shorts and bare feet.
    draw_rect(Rect2(-14, 17, 28, 5), Color("#30432b"))
    if is_home:
        draw_rect(Rect2(-12, 9 + bob, 10, 11), SHORTS)
        draw_rect(Rect2(2, 9 - bob, 10, 11), SHORTS)
        draw_rect(Rect2(-10, 19 + bob, 7, 3), SKIN)
        draw_rect(Rect2(3, 19 - bob, 7, 3), SKIN)
    else:
        # Rubber-farm workwear: brown cargo trousers and green rubber boots.
        draw_rect(Rect2(-11, 10 + bob, 8, 10), TROUSERS)
        draw_rect(Rect2(3, 10 - bob, 8, 10), TROUSERS)
        draw_rect(Rect2(-12, 13 + bob, 5, 4), Color("#8b6945"))
        draw_rect(Rect2(7, 13 - bob, 5, 4), Color("#8b6945"))
        draw_rect(Rect2(-12, 18 + bob, 10, 5), BOOTS)
        draw_rect(Rect2(2, 18 - bob, 10, 5), BOOTS)

    # Broad torso and rounded belly retain Sono's approved chubby silhouette.
    if outfit == Outfit.WORK:
        draw_rect(Rect2(-15, -7, 30, 21), SHIRT)
        draw_rect(Rect2(-17, -3, 34, 12), SHIRT_LIGHT)
        draw_rect(Rect2(-12, 9, 24, 4), Color("#47372b"))
        draw_rect(Rect2(-1, -3, 2, 2), Color("#e7d7a4"))
    elif outfit == Outfit.HOME_SINGLET:
        draw_rect(Rect2(-16, -7, 32, 22), SKIN)
        draw_rect(Rect2(-12, -8, 24, 19), SINGLET)
        draw_rect(Rect2(-15, -7, 5, 9), SINGLET)
        draw_rect(Rect2(10, -7, 5, 9), SINGLET)
        draw_rect(Rect2(-12, 10, 24, 4), SKIN)
    else:
        # Shirtless relaxed / sleep look with a visible rounded belly.
        draw_rect(Rect2(-16, -7, 32, 22), SKIN)
        draw_rect(Rect2(-14, -4, 28, 14), SKIN_LIGHT)
        draw_rect(Rect2(-12, 10, 24, 4), SKIN)

    # Direction-aware head rendering. Back view hides the face; side views
    # shift facial details toward the direction Sono is facing.
    var facing_back := facing.y < -0.4
    var facing_side := absf(facing.x) > absf(facing.y)
    var side_sign := 1.0 if facing.x >= 0.0 else -1.0
    draw_rect(Rect2(-9, -24, 18, 17), SKIN)
    if facing_back:
        draw_rect(Rect2(-11, -26, 22, 13), HAIR)
        draw_rect(Rect2(-9, -17, 18, 8), BEARD)
    elif facing_side:
        draw_rect(Rect2(-10, -27, 20, 8), HAIR)
        draw_rect(Rect2(-7, -20, 14, 12), BEARD)
        draw_rect(Rect2(side_sign * 6.0 - 1.0, -19, 3, 3), SKIN_LIGHT)
        draw_rect(Rect2(side_sign * 3.0 - 1.0, -19, 2, 2), Color("#201a17"))
    else:
        draw_rect(Rect2(-10, -27, 20, 6), HAIR)
        draw_rect(Rect2(-8, -19, 16, 11), BEARD)
        draw_rect(Rect2(-6, -12, 12, 5), BEARD)
        draw_rect(Rect2(-5, -19, 2, 2), Color("#201a17"))
        draw_rect(Rect2(3, -19, 2, 2), Color("#201a17"))

    if outfit == Outfit.WORK:
        # Broad jungle-hat brim remains visible from front, side, and back.
        draw_rect(Rect2(-15, -29, 30, 4), Color("#6f542f"))
        draw_rect(Rect2(-11, -34, 22, 8), CAP)
        draw_rect(Rect2(-10, -29, 20, 2), Color("#a9854b"))
        if facing_back:
            draw_rect(Rect2(-8, -27, 16, 2), Color("#594326"))
        else:
            draw_rect(Rect2(-8, -26, 16, 2), Color("#594326"))

func _load_work_sprite_frames_if_available() -> void:
    if _animated_sprite == null or _animated_sprite.sprite_frames != null:
        return
    if not ResourceLoader.exists(WORK_SPRITE_FRAMES_PATH):
        return

    var loaded_frames := load(WORK_SPRITE_FRAMES_PATH) as SpriteFrames
    if loaded_frames == null:
        push_warning("Sono work SpriteFrames resource exists but could not be loaded.")
        return

    _animated_sprite.sprite_frames = loaded_frames
    _animated_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
    _animated_sprite.visible = true

func _has_configured_sprite() -> bool:
    return _animated_sprite != null and _animated_sprite.sprite_frames != null

func _update_sprite_animation() -> void:
    if not _has_configured_sprite():
        return

    # Never show the work-outfit atlas while Sono is wearing home/sleep clothes.
    if outfit != Outfit.WORK:
        _animated_sprite.visible = false
        return

    var direction_name := "down"
    if absf(facing.x) > absf(facing.y):
        direction_name = "right" if facing.x > 0.0 else "left"
    else:
        direction_name = "down" if facing.y >= 0.0 else "up"

    var animation_name := ("walk_" if velocity.length_squared() > 1.0 else "idle_") + direction_name
    if _animated_sprite.sprite_frames.has_animation(animation_name):
        if _animated_sprite.animation != animation_name or not _animated_sprite.is_playing():
            _animated_sprite.play(animation_name)
        _animated_sprite.visible = true
    else:
        # Missing directional animation: retain procedural fallback.
        _animated_sprite.visible = false

func get_facing_direction() -> Vector2:
    return facing
