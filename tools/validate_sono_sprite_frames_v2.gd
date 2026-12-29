@tool
extends EditorScript

const RESOURCE_PATH := "res://assets/sprites/sono/sono_work_frames_v2.tres"
const DIRECTIONS := ["down", "left", "up", "right"]

func _run() -> void:
    if not ResourceLoader.exists(RESOURCE_PATH):
        push_error("Sono v2 SpriteFrames resource not found: " + RESOURCE_PATH)
        return

    var frames := load(RESOURCE_PATH) as SpriteFrames
    if frames == null:
        push_error("Sono v2 resource is not a SpriteFrames resource.")
        return

    var failures: Array[String] = []
    for direction in DIRECTIONS:
        var idle_name := "idle_" + direction
        var walk_name := "walk_" + direction

        if not frames.has_animation(idle_name):
            failures.append(idle_name + " missing")
        elif frames.get_frame_count(idle_name) != 2:
            failures.append(idle_name + " must contain exactly 2 frames")

        if not frames.has_animation(walk_name):
            failures.append(walk_name + " missing")
        elif frames.get_frame_count(walk_name) != 4:
            failures.append(walk_name + " must contain exactly 4 frames")

    if not failures.is_empty():
        for failure in failures:
            push_error("Sono v2 validation: " + failure)
        return

    print("Sono v2 structure passed: 4 idle animations x 2 frames and 4 walk animations x 4 frames.")
    print("Visual quality, pose differences, transparency, and Android playback still require manual review.")
