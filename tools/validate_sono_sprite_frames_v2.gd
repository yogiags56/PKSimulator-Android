@tool
extends EditorScript

const RESOURCE_PATH := "res://assets/sprites/sono/sono_work_frames_v2.tres"
const DIRECTIONS := ["down", "left", "up", "right"]
const IDLE_FRAME_COUNT := 2
const WALK_FRAME_COUNT := 4
const IDLE_FPS := 2.0
const WALK_FPS := 8.0
const EXPECTED_REGION_SIZE := Vector2(128.0, 128.0)

func _run() -> void:
    if not ResourceLoader.exists(RESOURCE_PATH):
        push_error("Sono v2 SpriteFrames resource not found: " + RESOURCE_PATH)
        return

    var frames := load(RESOURCE_PATH) as SpriteFrames
    if frames == null:
        push_error("Sono v2 resource is not a SpriteFrames resource.")
        return

    var failures: Array[String] = []
    var checked_frames := 0

    for direction in DIRECTIONS:
        checked_frames += _validate_animation(
            frames, "idle_" + direction, IDLE_FRAME_COUNT, IDLE_FPS, failures
        )
        checked_frames += _validate_animation(
            frames, "walk_" + direction, WALK_FRAME_COUNT, WALK_FPS, failures
        )

    if not failures.is_empty():
        for failure in failures:
            push_error("Sono v2 validation: " + failure)
        push_error("Sono v2 validation failed with " + str(failures.size()) + " issue(s).")
        return

    print("Sono v2 structure passed: 8 animations, " + str(checked_frames) + " frames.")
    print("Idle: 2 frames at 2 FPS; walk: 4 frames at 8 FPS; all animations loop.")
    print("This checks resource structure only. Visual quality and Android playback still need manual testing.")

func _validate_animation(
    frames: SpriteFrames,
    animation_name: String,
    expected_count: int,
    expected_speed: float,
    failures: Array[String]
) -> int:
    if not frames.has_animation(animation_name):
        failures.append(animation_name + " is missing")
        return 0

    var actual_count := frames.get_frame_count(animation_name)
    if actual_count != expected_count:
        failures.append(
            animation_name + " has " + str(actual_count) +
            " frames; expected " + str(expected_count)
        )

    var actual_speed := frames.get_animation_speed(animation_name)
    if not is_equal_approx(actual_speed, expected_speed):
        failures.append(
            animation_name + " speed is " + str(actual_speed) +
            " FPS; expected " + str(expected_speed)
        )

    if not frames.get_animation_loop(animation_name):
        failures.append(animation_name + " is not set to loop")

    for frame_index in range(actual_count):
        var texture := frames.get_frame_texture(animation_name, frame_index)
        if texture == null:
            failures.append(animation_name + " frame " + str(frame_index) + " has no texture")
            continue

        var atlas_frame := texture as AtlasTexture
        if atlas_frame == null:
            failures.append(animation_name + " frame " + str(frame_index) + " is not an AtlasTexture")
            continue

        if atlas_frame.atlas == null:
            failures.append(animation_name + " frame " + str(frame_index) + " has no atlas texture")
        if atlas_frame.region.size != EXPECTED_REGION_SIZE:
            failures.append(animation_name + " frame " + str(frame_index) + " has an unexpected region size")

    return actual_count
