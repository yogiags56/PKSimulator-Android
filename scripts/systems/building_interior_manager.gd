extends Node

## Keeps the player and global systems alive while swapping the visible world layer.

var _active_interior: Node2D
var _exterior_world: Node2D
var _player: CharacterBody2D
var _return_position := Vector2.ZERO

func enter_interior(interior_scene_path: String, exterior_world: Node2D, player: CharacterBody2D, interior_spawn: Vector2) -> bool:
    if _active_interior != null or not is_instance_valid(exterior_world) or not is_instance_valid(player):
        return false
    if not ResourceLoader.exists(interior_scene_path):
        push_error("Interior scene not found: " + interior_scene_path)
        return false
    var packed := load(interior_scene_path) as PackedScene
    if packed == null:
        push_error("Interior scene could not be loaded: " + interior_scene_path)
        return false
    var interior := packed.instantiate() as Node2D
    if interior == null:
        push_error("Interior root must be Node2D: " + interior_scene_path)
        return false

    _exterior_world = exterior_world
    _player = player
    _return_position = player.global_position
    exterior_world.visible = false
    exterior_world.process_mode = Node.PROCESS_MODE_DISABLED
    interior.z_index = 0
    get_tree().current_scene.add_child(interior)
    _active_interior = interior
    player.global_position = interior_spawn
    player.velocity = Vector2.ZERO
    var camera := player.get_node_or_null("Camera2D") as Camera2D
    if camera != null:
        camera.reset_smoothing()
    return true

func exit_interior(exterior_door_position: Vector2 = Vector2.ZERO) -> bool:
    if _active_interior == null or not is_instance_valid(_player) or not is_instance_valid(_exterior_world):
        return false
    _active_interior.queue_free()
    _active_interior = null
    _exterior_world.visible = true
    _exterior_world.process_mode = Node.PROCESS_MODE_INHERIT
    _player.global_position = _return_position if exterior_door_position == Vector2.ZERO else exterior_door_position
    _player.velocity = Vector2.ZERO
    var camera := _player.get_node_or_null("Camera2D") as Camera2D
    if camera != null:
        camera.reset_smoothing()
    var entrance_controls := get_tree().get_first_node_in_group("building_entrance_controls") as CanvasLayer
    if entrance_controls != null:
        entrance_controls.visible = true
    _player = null
    _exterior_world = null
    return true

func is_inside_building() -> bool:
    return _active_interior != null
