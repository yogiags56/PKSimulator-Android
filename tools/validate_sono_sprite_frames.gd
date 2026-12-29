@tool
extends EditorScript

## Run after build_sono_sprite_frames.gd to verify the generated resource.
const RESOURCE_PATH := "res://assets/sprites/sono/sono_work_frames.tres"
const REQUIRED_ANIMATIONS := [
    "idle_down", "idle_left", "idle_up", "idle_right",
    "walk_down", "walk_left", "walk_up", "walk_right"
]

func _run() -> void:
    if not ResourceLoader.exists(RESOURCE_PATH):
        push_error("Sono SpriteFrames resource is missing: " + RESOURCE_PATH)
        return

    var frames := load(RESOURCE_PATH) as SpriteFrames
    if frames == null:
        push_error("Resource exists but is not a SpriteFrames resource.")
        return

    var failures: Array[String] = []
    for animation_name in REQUIRED_ANIMATIONS:
        if not frames.has_animation(animation_name):
            failures.append(animation_name + ": missing animation")
            continue
        var count := frames.get_frame_count(animation_name)
        if count < 1:
            failures.append(animation_name + ": contains no frames")

    if not failures.is_empty():
        for failure in failures:
            push_error("Sono validation: " + failure)
        return

    print("Sono SpriteFrames validation passed: all 8 directional animations exist and contain at least one frame.")
    print("Reminder: one frame per direction is a placeholder, not a complete idle or walk cycle.")
