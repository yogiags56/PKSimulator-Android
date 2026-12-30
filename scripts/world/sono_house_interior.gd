extends Node2D

const SHOWER_SCENE := preload("res://scenes/world/home_shower.tscn")
const WARDROBE_SCENE := preload("res://scenes/world/home_wardrobe.tscn")
const SHOWER_PANEL_SCRIPT := preload("res://scripts/ui/shower_activity_panel.gd")
const WARDROBE_PANEL_SCRIPT := preload("res://scripts/ui/home_wardrobe_panel.gd")
const BED_SCRIPT := preload("res://scripts/world/interior_bed.gd")
const EXIT_SCRIPT := preload("res://scripts/world/interior_exit_door.gd")
const PET_CAT_SCENE := preload("res://scenes/interactables/pet_cat.tscn")

const ROOM_SIZE := Vector2(960, 540)
const SHOWER_POS := Vector2(190, 190)
const WARDROBE_POS := Vector2(815, 205)
const BED_POS := Vector2(670, 205)
const CAT_POS := Vector2(735, 390)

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
    # Main room and warm timber floor.
    draw_rect(Rect2(Vector2.ZERO, ROOM_SIZE), Color("#6d523b"))
    draw_rect(Rect2(28, 28, 904, 484), Color("#c7a77a"))
    for y in range(70, 480, 48):
        draw_line(Vector2(45, y), Vector2(915, y), Color("#b89469", 0.55), 2.0)
        for x in range(130 + (y % 3) * 55, 900, 250):
            draw_line(Vector2(x, y), Vector2(x, y + 46), Color("#b18a60", 0.45), 1.0)

    # Perimeter walls and windows.
    draw_rect(Rect2(28, 28, 904, 28), Color("#805a3d"))
    draw_rect(Rect2(28, 484, 904, 28), Color("#805a3d"))
    draw_rect(Rect2(28, 28, 28, 484), Color("#805a3d"))
    draw_rect(Rect2(904, 28, 28, 484), Color("#805a3d"))
    draw_rect(Rect2(370, 31, 150, 8), Color("#8dc0c4"))
    draw_rect(Rect2(374, 34, 142, 3), Color("#d8eeee"))

    draw_string(ThemeDB.fallback_font, Vector2(405, 82), "RUMAH SONO", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#493426"))

    _draw_bathroom()
    _draw_bedroom()
    _draw_kitchen()
    _draw_cat_corner()
    _draw_exit_area()
    _draw_decor()

func _draw_bathroom() -> void:
    # Bathroom occupies the upper-left corner, separated visually from the living area.
    draw_rect(Rect2(72, 105, 245, 195), Color("#789da0"))
    draw_rect(Rect2(82, 115, 225, 175), Color("#b9d2cb"))
    draw_rect(Rect2(82, 115, 225, 22), Color("#527a7b"))
    draw_string(ThemeDB.fallback_font, Vector2(145, 145), "KAMAR MANDI", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#294b4d"))
    # Traditional water cistern (bak), dipper and soap shelf; no shower head or bathtub.
    draw_rect(Rect2(100, 175, 62, 72), Color("#6c8584"))
    draw_rect(Rect2(106, 181, 50, 60), Color("#4f7779"))
    draw_ellipse_placeholder(Vector2(131, 181), Vector2(25, 8), Color("#a8d4d2"))
    draw_arc(Vector2(190, 205), 15.0, 0.0, TAU, 24, Color("#d9e9d9"), 4.0)
    draw_line(Vector2(190, 205), Vector2(201, 187), Color("#805638"), 5.0)
    draw_rect(Rect2(235, 170, 48, 10), Color("#805638"))
    draw_rect(Rect2(245, 158, 14, 12), Color("#d7a65f"))
    draw_rect(Rect2(266, 158, 12, 12), Color("#f1dfb7"))
    draw_rect(Rect2(72, 105, 245, 6), Color("#426e70"))
    draw_string(ThemeDB.fallback_font, Vector2(105, 274), "BAK AIR • GAYUNG • SABUN", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#294b4d"))

func _draw_bedroom() -> void:
    draw_rect(Rect2(605, 105, 290, 230), Color("#b9956b", 0.5))
    draw_rect(Rect2(630, 142, 190, 112), Color("#70452f"))
    draw_rect(Rect2(640, 151, 170, 94), Color("#d9c8a5"))
    draw_rect(Rect2(640, 151, 170, 28), Color("#8fa8b9"))
    draw_rect(Rect2(650, 157, 52, 18), Color("#e5d9c3"))
    draw_rect(Rect2(730, 157, 52, 18), Color("#e5d9c3"))
    draw_string(ThemeDB.fallback_font, Vector2(680, 275), "TEMPAT TIDUR", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#493426"))
    # Wardrobe against the right wall, with a clear approach space in front.
    draw_rect(Rect2(820, 125, 78, 145), Color("#704a32"))
    draw_rect(Rect2(827, 132, 64, 131), Color("#b4875c"))
    draw_line(Vector2(859, 134), Vector2(859, 260), Color("#503322"), 4.0)
    draw_circle(Vector2(851, 198), 3.0, Color("#f2d28c"))
    draw_circle(Vector2(867, 198), 3.0, Color("#f2d28c"))
    draw_string(ThemeDB.fallback_font, Vector2(824, 290), "LEMARI", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#493426"))

func _draw_kitchen() -> void:
    # Compact kitchen on the lower-left, away from the bathroom and front door.
    draw_rect(Rect2(75, 330, 285, 125), Color("#b28b62", 0.45))
    draw_rect(Rect2(92, 340, 245, 48), Color("#805638"))
    draw_rect(Rect2(100, 346, 229, 34), Color("#c49a6b"))
    draw_rect(Rect2(105, 395, 92, 48), Color("#6b4932"))
    draw_rect(Rect2(111, 401, 80, 36), Color("#a9784e"))
    draw_rect(Rect2(220, 395, 105, 48), Color("#6b4932"))
    draw_rect(Rect2(227, 401, 91, 36), Color("#a9784e"))
    # Stove and cooking pot.
    draw_rect(Rect2(245, 349, 58, 29), Color("#3e4140"))
    draw_circle(Vector2(274, 363), 10.0, Color("#252b2a"))
    draw_circle(Vector2(274, 360), 7.0, Color("#8a8d82"))
    draw_rect(Rect2(260, 340, 28, 8), Color("#4c514d"))
    draw_string(ThemeDB.fallback_font, Vector2(105, 425), "DAPUR", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#493426"))
    # Small dining table and two stools.
    draw_rect(Rect2(390, 345, 105, 72), Color("#805638"))
    draw_rect(Rect2(398, 353, 89, 56), Color("#c49a6b"))
    draw_rect(Rect2(405, 365, 24, 18), Color("#eee0c1"))
    draw_rect(Rect2(452, 365, 24, 18), Color("#eee0c1"))
    draw_circle(Vector2(420, 435), 12.0, Color("#70452f"))
    draw_circle(Vector2(465, 435), 12.0, Color("#70452f"))
    draw_string(ThemeDB.fallback_font, Vector2(400, 332), "MEJA MAKAN", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#493426"))

func _draw_cat_corner() -> void:
    # Cat station is in the lower-right, with two separate bowls.
    draw_rect(Rect2(625, 340, 250, 125), Color("#d2b98c", 0.45))
    draw_rect(Rect2(685, 420, 58, 24), Color("#6b7e8a"))
    draw_rect(Rect2(690, 418, 48, 15), Color("#9ec7d1"))
    draw_rect(Rect2(770, 420, 58, 24), Color("#a56d4a"))
    draw_rect(Rect2(775, 418, 48, 15), Color("#d5a06c"))
    draw_circle(Vector2(714, 421), 4.0, Color("#dceff0"))
    draw_circle(Vector2(799, 421), 4.0, Color("#f3e2c5"))
    draw_string(ThemeDB.fallback_font, Vector2(680, 455), "AIR MINUM", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#294b4d"))
    draw_string(ThemeDB.fallback_font, Vector2(770, 455), "MAKANAN", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#493426"))
    draw_rect(Rect2(835, 355, 38, 30), Color("#805638"))
    draw_rect(Rect2(840, 360, 28, 20), Color("#c49a6b"))
    draw_string(ThemeDB.fallback_font, Vector2(833, 400), "STOK", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#493426"))

func _draw_exit_area() -> void:
    draw_rect(Rect2(420, 470, 120, 14), Color("#805638"))
    draw_string(ThemeDB.fallback_font, Vector2(445, 465), "PINTU KELUAR", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#493426"))

func _draw_decor() -> void:
    # A small rug and potted plants make the room feel lived in without blocking movement.
    draw_rect(Rect2(360, 170, 150, 100), Color("#9b6b4c"))
    draw_rect(Rect2(370, 180, 130, 80), Color("#c99a70"))
    draw_rect(Rect2(76, 72, 24, 24), Color("#805638"))
    draw_circle(Vector2(88, 70), 15.0, Color("#477b43"))
    draw_rect(Rect2(875, 72, 24, 24), Color("#805638"))
    draw_circle(Vector2(887, 70), 15.0, Color("#477b43"))

func _draw_ellipse_placeholder(center: Vector2, radii: Vector2, color: Color) -> void:
    draw_set_transform(center, 0.0, radii / Vector2(1.0, 1.0))
    draw_circle(Vector2.ZERO, 1.0, color)
    draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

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
    var shower = SHOWER_SCENE.instantiate()
    shower.position = SHOWER_POS
    shower.connect("shower_interacted", Callable(self, "_on_shower_interacted"))
    add_child(shower)

func _spawn_wardrobe() -> void:
    var wardrobe = WARDROBE_SCENE.instantiate()
    wardrobe.position = WARDROBE_POS
    wardrobe.connect("wardrobe_interacted", Callable(self, "_on_wardrobe_interacted"))
    add_child(wardrobe)

func _spawn_bed() -> void:
    var bed := Area2D.new()
    bed.set_script(BED_SCRIPT)
    bed.position = BED_POS
    _add_click_shape(bed, 92.0)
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
    if player != null and panel != null and player.global_position.distance_to(SHOWER_POS) <= 125.0:
        panel.open_for_player(player)

func _on_wardrobe_interacted() -> void:
    var player := get_tree().get_first_node_in_group("player")
    var panel := get_tree().get_first_node_in_group("home_wardrobe_ui")
    if player != null and panel != null and player.global_position.distance_to(WARDROBE_POS) <= 125.0:
        panel.open_for_player(player)

func _spawn_pet_cat() -> void:
    var cat = PET_CAT_SCENE.instantiate()
    cat.position = CAT_POS
    cat.set("wander_bounds", Rect2(625, 350, 245, 95))
    cat.connect("interacted", Callable(self, "_on_pet_cat_interacted"))
    add_child(cat)

func _on_pet_cat_interacted(_cat: Node) -> void:
    var panel := get_tree().get_first_node_in_group("pet_cat_ui")
    if panel != null:
        panel.open_pet_menu()
