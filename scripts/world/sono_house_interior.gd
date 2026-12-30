extends Node2D

const SHOWER_SCENE := preload("res://scenes/world/home_shower.tscn")
const WARDROBE_SCENE := preload("res://scenes/world/home_wardrobe.tscn")
const SHOWER_PANEL_SCRIPT := preload("res://scripts/ui/shower_activity_panel.gd")
const WARDROBE_PANEL_SCRIPT := preload("res://scripts/ui/home_wardrobe_panel.gd")
const BED_SCRIPT := preload("res://scripts/world/interior_bed.gd")
const EXIT_SCRIPT := preload("res://scripts/world/interior_exit_door.gd")
const PET_CAT_SCENE := preload("res://scenes/interactables/pet_cat.tscn")

func _ready() -> void:
    _spawn_room_walls()
    _spawn_exit()
    _spawn_shower()
    _spawn_wardrobe()
    _spawn_bed()
    _spawn_pet_cat()
    _spawn_activity_panels()
    queue_redraw()

func _draw() -> void:
    draw_rect(Rect2(0, 0, 960, 540), Color("#6d523b"))
    draw_rect(Rect2(28, 28, 904, 484), Color("#c7a77a"))
    draw_rect(Rect2(28, 28, 904, 28), Color("#805a3d"))
    draw_rect(Rect2(28, 484, 904, 28), Color("#805a3d"))
    draw_rect(Rect2(28, 28, 28, 484), Color("#805a3d"))
    draw_rect(Rect2(904, 28, 28, 484), Color("#805a3d"))
    draw_string(ThemeDB.fallback_font, Vector2(390, 82), "RUMAH SONO", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#493426"))
    draw_rect(Rect2(100, 150, 190, 120), Color("#806044"))
    draw_rect(Rect2(110, 160, 170, 100), Color("#b8d5d8"))
    draw_string(ThemeDB.fallback_font, Vector2(125, 292), "KAMAR MANDI", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#493426"))
    draw_rect(Rect2(680, 145, 150, 190), Color("#704a32"))
    draw_rect(Rect2(692, 157, 126, 166), Color("#b4875c"))
    draw_line(Vector2(755, 157), Vector2(755, 323), Color("#503322"), 5.0)
    draw_string(ThemeDB.fallback_font, Vector2(700, 354), "LEMARI", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#493426"))
    draw_rect(Rect2(370, 330, 220, 100), Color("#805236"))
    draw_rect(Rect2(385, 342, 190, 76), Color("#d6c4a1"))
    draw_string(ThemeDB.fallback_font, Vector2(405, 500), "PINTU KELUAR", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#493426"))

func _spawn_room_walls() -> void:
    _add_wall(Vector2(480, 28), Vector2(904, 28))
    _add_wall(Vector2(28, 270), Vector2(28, 484))
    _add_wall(Vector2(932, 270), Vector2(28, 484))
    _add_wall(Vector2(230, 512), Vector2(404, 28))
    _add_wall(Vector2(730, 512), Vector2(404, 28))

func _add_wall(wall_position: Vector2, wall_size: Vector2) -> void:
    var body := StaticBody2D.new()
    body.position = wall_position
    var collision := CollisionShape2D.new()
    var shape := RectangleShape2D.new()
    shape.size = wall_size
    collision.shape = shape
    body.add_child(collision)
    add_child(body)

func _spawn_exit() -> void:
    var door := Area2D.new()
    door.set_script(EXIT_SCRIPT)
    door.position = Vector2(480, 455)
    _add_click_shape(door, 48.0)
    add_child(door)

func _spawn_shower() -> void:
    var shower: Area2D = SHOWER_SCENE.instantiate()
    shower.position = Vector2(200, 215)
    shower.shower_interacted.connect(_on_shower_interacted)
    add_child(shower)

func _spawn_wardrobe() -> void:
    var wardrobe: Area2D = WARDROBE_SCENE.instantiate()
    wardrobe.position = Vector2(755, 240)
    wardrobe.wardrobe_interacted.connect(_on_wardrobe_interacted)
    add_child(wardrobe)

func _spawn_bed() -> void:
    var bed := Area2D.new()
    bed.set_script(BED_SCRIPT)
    bed.position = Vector2(480, 360)
    _add_click_shape(bed, 100.0)
    add_child(bed)

func _add_click_shape(area: Area2D, radius: float) -> void:
    var collision := CollisionShape2D.new()
    var shape := CircleShape2D.new()
    shape.radius = radius
    collision.shape = shape
    area.add_child(collision)

func _spawn_activity_panels() -> void:
    var shower_panel := SHOWER_PANEL_SCRIPT.new()
    shower_panel.add_to_group("shower_activity_ui")
    add_child(shower_panel)
    var wardrobe_panel := WARDROBE_PANEL_SCRIPT.new()
    wardrobe_panel.add_to_group("home_wardrobe_ui")
    add_child(wardrobe_panel)

func _on_shower_interacted() -> void:
    var player := get_tree().get_first_node_in_group("player")
    var panel := get_tree().get_first_node_in_group("shower_activity_ui")
    if player != null and panel != null and player.global_position.distance_to(Vector2(200, 215)) <= 110.0:
        panel.open_for_player(player)

func _on_wardrobe_interacted() -> void:
    var player := get_tree().get_first_node_in_group("player")
    var panel := get_tree().get_first_node_in_group("home_wardrobe_ui")
    if player != null and panel != null and player.global_position.distance_to(Vector2(755, 240)) <= 110.0:
        panel.open_for_player(player)

func _spawn_pet_cat() -> void:
    var cat: Area2D = PET_CAT_SCENE.instantiate()
    cat.position = Vector2(480, 245)
    cat.wander_bounds = Rect2(350, 170, 260, 170)
    cat.interacted.connect(_on_pet_cat_interacted)
    add_child(cat)

func _on_pet_cat_interacted(_cat: Node) -> void:
    var panel := get_tree().get_first_node_in_group("pet_cat_ui")
    if panel != null:
        panel.open_pet_menu()
