extends Node2D

## Temporary test plantation. Art will be replaced by production tiles and sprites.

const WORLD_SIZE := Vector2(1600, 1000)
const GRASS_A := Color("#527a3c")
const GRASS_B := Color("#608847")
const PATH := Color("#b99a67")
const TREE_TRUNK := Color("#765033")
const LEAF_DARK := Color("#245b35")
const LEAF_LIGHT := Color("#397d42")
const RUBBER_TREE_SCENE := preload("res://scenes/interactables/rubber_tree.tscn")
const RUBBER_BUYER_SCENE := preload("res://scenes/interactables/rubber_buyer.tscn")
const FARM_SHOPKEEPER_SCENE := preload("res://scenes/interactables/farm_shopkeeper.tscn")
const SONO_HOME_SCENE := preload("res://scenes/world/sono_home.tscn")
const HOME_SHOWER_SCENE := preload("res://scenes/world/home_shower.tscn")
const HOME_WARDROBE_SCENE := preload("res://scenes/world/home_wardrobe.tscn")
const WARDROBE_PANEL_SCRIPT := preload("res://scripts/ui/home_wardrobe_panel.gd")
const SHOWER_ACTIVITY_PANEL_SCRIPT := preload("res://scripts/ui/shower_activity_panel.gd")
const PET_CAT_SCENE := preload("res://scenes/interactables/pet_cat.tscn")
const VILLAGE_NPC_SCENE := preload("res://scenes/interactables/village_npc.tscn")
const VILLAGE_WARUNG_SCENE := preload("res://scenes/interactables/village_warung.tscn")
const BUILDING_ENTRANCE_SCRIPT := preload("res://scripts/world/building_entrance_door.gd")

func _ready() -> void:
    _create_world_bounds()
    _spawn_rubber_trees()
    _spawn_buyer()
    _spawn_shopkeeper()
    _spawn_home_exterior_and_entrance()
    _spawn_pet_cat()
    _spawn_village_npc()
    _spawn_village_warung()
    queue_redraw()


func _draw() -> void:
    _draw_grass_ground()
    _draw_dirt_paths()
    _draw_ground_details()

    if WeatherManager.is_raining():
        draw_rect(Rect2(0, 0, WORLD_SIZE.x, WORLD_SIZE.y), Color(0.12, 0.16, 0.24, 0.18))
    elif WeatherManager.current_weather == "cloudy":
        draw_rect(Rect2(0, 0, WORLD_SIZE.x, WORLD_SIZE.y), Color(0.18, 0.19, 0.20, 0.10))

func _draw_grass_ground() -> void:
    draw_rect(Rect2(Vector2.ZERO, WORLD_SIZE), Color("#527b43"))
    # Broad, irregular patches replace the old checkerboard pattern.
    for row in range(34):
        for column in range(54):
            var seed_value := float(row * 73 + column * 137)
            var px := float(column * 31) + fposmod(sin(seed_value * 0.73) * 17.0, 19.0)
            var py := float(row * 29) + fposmod(cos(seed_value * 0.41) * 13.0, 15.0)
            var shade := fposmod(abs(sin(seed_value * 0.19)) * 10.0, 1.0)
            var patch_color := Color("#5b8748").lerp(Color("#6b9652"), shade)
            draw_rect(Rect2(px, py, 17.0, 9.0), patch_color)
            if int(seed_value) % 4 == 0:
                draw_rect(Rect2(px + 4.0, py + 10.0, 3.0, 3.0), Color("#83a95a"))

func _draw_dirt_paths() -> void:
    # Main east-west village lane and the north-south connection.
    draw_rect(Rect2(0, 770, WORLD_SIZE.x, 150), Color("#a98252"))
    draw_rect(Rect2(0, 778, WORLD_SIZE.x, 5), Color("#c29a63"))
    draw_rect(Rect2(690, 400, 220, 370), Color("#a98252"))
    draw_rect(Rect2(698, 410, 6, 350), Color("#c29a63"))
    # Eastern village access and clearing.
    draw_rect(Rect2(1450, 250, 150, 520), Color("#a98252"))
    draw_rect(Rect2(1320, 250, 280, 210), Color("#71934e"))
    # Soft, broken grass edges keep the road from looking like a flat UI panel.
    for index in range(38):
        var x := float(index * 43)
        var offset := fposmod(abs(sin(float(index) * 2.7)) * 22.0, 20.0)
        draw_rect(Rect2(x, 756.0 + offset, 19.0, 8.0), Color("#527b43"))
        draw_rect(Rect2(x + 17.0, 920.0 - offset, 22.0, 7.0), Color("#527b43"))
    for index in range(9):
        var y := 420.0 + float(index * 39)
        var offset := fposmod(abs(cos(float(index) * 2.1)) * 16.0, 15.0)
        draw_rect(Rect2(674.0 + offset, y, 12.0, 18.0), Color("#527b43"))
        draw_rect(Rect2(914.0 - offset, y + 12.0, 12.0, 16.0), Color("#527b43"))

    # Small packed-earth marks on the road.
    for index in range(28):
        var px := fposmod(float(index * 97), WORLD_SIZE.x)
        var py := 790.0 + fposmod(float(index * 31), 112.0)
        draw_rect(Rect2(px, py, 5.0, 3.0), Color("#c49b68", 0.55))

func _draw_ground_details() -> void:
    # Sparse grass tufts and tiny flowers add texture without obscuring movement.
    for index in range(64):
        var px := fposmod(float(index * 113 + 41), WORLD_SIZE.x - 8.0)
        var py := fposmod(float(index * 67 + 23), WORLD_SIZE.y - 8.0)
        if py > 760.0 and py < 930.0:
            continue
        if px > 680.0 and px < 920.0 and py > 390.0 and py < 770.0:
            continue
        draw_rect(Rect2(px, py, 3.0, 7.0), Color("#315f36"))
        draw_rect(Rect2(px + 3.0, py + 2.0, 3.0, 5.0), Color("#79a953"))
        if index % 7 == 0:
            draw_rect(Rect2(px + 7.0, py + 1.0, 3.0, 3.0), Color("#e7c77a"))

    # Sono's house exterior: a distinct building shell with a front entrance.
    draw_rect(Rect2(700, 790, 200, 135), Color("#805438"))
    draw_rect(Rect2(680, 770, 240, 38), Color("#493124"))
    draw_rect(Rect2(712, 800, 176, 112), Color("#b88758"))
    draw_rect(Rect2(772, 850, 56, 75), Color("#4b3023"))
    draw_rect(Rect2(780, 857, 40, 68), Color("#9a6844"))
    draw_circle(Vector2(812, 892), 3.0, Color("#f0d18a"))
    draw_string(ThemeDB.fallback_font, Vector2(755, 755), "RUMAH SONO", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#fff0c9"))

    # A small wooden shed remains as a temporary structure until production art lands.
    draw_rect(Rect2(735, 485, 130, 90), Color("#704a2d"))
    draw_rect(Rect2(720, 470, 160, 24), Color("#4c3223"))
    draw_rect(Rect2(785, 525, 30, 50), Color("#35251d"))
    draw_string(ThemeDB.fallback_font, Vector2(735, 458), "GUDANG KEBUN", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#fff0c9"))
    # Warung clearing marker; the actual interactive warung scene is spawned separately.
    draw_rect(Rect2(1370, 285, 110, 75), Color("#9a6844"))
    draw_rect(Rect2(1358, 270, 134, 22), Color("#4c3223"))
    draw_rect(Rect2(1410, 322, 24, 38), Color("#35251d"))
    draw_string(ThemeDB.fallback_font, Vector2(1370, 258), "WARUNG DESA", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#fff0c9"))

func _spawn_rubber_trees() -> void:
    var tree_positions: Array[Vector2] = [
        Vector2(180, 180), Vector2(390, 180), Vector2(600, 180), Vector2(1010, 180), Vector2(1220, 180), Vector2(1430, 180),
        Vector2(180, 420), Vector2(390, 420), Vector2(600, 420), Vector2(1010, 420), Vector2(1220, 420), Vector2(1430, 420),
        Vector2(180, 650), Vector2(390, 650), Vector2(600, 650), Vector2(1010, 650), Vector2(1220, 650), Vector2(1430, 650)
    ]
    for index in range(tree_positions.size()):
        var tree: RubberTree = RUBBER_TREE_SCENE.instantiate()
        tree.position = tree_positions[index]
        tree.tree_level = 1 + (index % 3)
        tree.selected.connect(_on_tree_selected)
        add_child(tree)

func _on_tree_selected(tree: RubberTree) -> void:
    var panel := get_tree().get_first_node_in_group("rubber_tree_ui")
    if panel != null:
        panel.show_tree(tree)

func _create_world_bounds() -> void:
    _add_wall(Vector2(WORLD_SIZE.x / 2.0, -16), Vector2(WORLD_SIZE.x, 32))
    _add_wall(Vector2(WORLD_SIZE.x / 2.0, WORLD_SIZE.y + 16), Vector2(WORLD_SIZE.x, 32))
    _add_wall(Vector2(-16, WORLD_SIZE.y / 2.0), Vector2(32, WORLD_SIZE.y))
    _add_wall(Vector2(WORLD_SIZE.x + 16, WORLD_SIZE.y / 2.0), Vector2(32, WORLD_SIZE.y))

func _add_wall(wall_position: Vector2, wall_size: Vector2) -> void:
    var body := StaticBody2D.new()
    var collision := CollisionShape2D.new()
    var shape := RectangleShape2D.new()
    shape.size = wall_size
    collision.shape = shape
    body.position = wall_position
    body.add_child(collision)
    add_child(body)

func _spawn_buyer() -> void:
    var buyer: Area2D = RUBBER_BUYER_SCENE.instantiate()
    buyer.position = Vector2(800, 510)
    buyer.interacted.connect(_on_buyer_interacted)
    add_child(buyer)

func _on_buyer_interacted() -> void:
    var panel := get_tree().get_first_node_in_group("rubber_buyer_ui")
    if panel != null:
        panel.open_market()

func _spawn_shopkeeper() -> void:
    var shopkeeper: Area2D = FARM_SHOPKEEPER_SCENE.instantiate()
    shopkeeper.position = Vector2(890, 510)
    shopkeeper.interacted.connect(_on_shopkeeper_interacted)
    add_child(shopkeeper)

func _on_shopkeeper_interacted() -> void:
    var panel := get_tree().get_first_node_in_group("farm_shop_ui")
    if panel != null:
        panel.open_shop()

func _spawn_home_exterior_and_entrance() -> void:
    # Exterior building shell; household activities are intentionally not spawned outside.
    var door := Area2D.new()
    door.set_script(BUILDING_ENTRANCE_SCRIPT)
    door.position = Vector2(800, 790)
    door.interior_scene_path = "res://scenes/interiors/sono_house_interior.tscn"
    door.interior_spawn = Vector2(480, 390)
    var collision := CollisionShape2D.new()
    var shape := CircleShape2D.new()
    shape.radius = 92.0
    collision.shape = shape
    door.add_child(collision)
    add_child(door)

func _spawn_home() -> void:
    var home: Area2D = SONO_HOME_SCENE.instantiate()
    home.position = Vector2(800, 850)
    home.bed_interacted.connect(_on_bed_interacted)
    add_child(home)

func _on_bed_interacted() -> void:
    var player := get_tree().get_first_node_in_group("player")
    if player == null or not player.has_method("set_outfit"):
        return
    if player.global_position.distance_to(Vector2(800, 850)) > 150.0:
        return
    if player.get_outfit() == 0:
        var panel := get_tree().get_first_node_in_group("home_wardrobe_ui")
        if panel != null:
            panel.open_for_player(player)
        return
    var previous_outfit: int = player.get_outfit()
    player.set_outfit(3)
    await get_tree().create_timer(1.0).timeout
    LifeManager.rest_at_home()
    if is_instance_valid(player):
        player.set_outfit(previous_outfit)

func _spawn_home_shower() -> void:
    var shower: Area2D = HOME_SHOWER_SCENE.instantiate()
    shower.position = Vector2(730, 820)
    shower.shower_interacted.connect(_on_shower_interacted)
    add_child(shower)

func _on_shower_interacted() -> void:
    var player := get_tree().get_first_node_in_group("player")
    if player == null or player.global_position.distance_to(Vector2(730, 820)) > 100.0:
        return
    var panel := get_tree().get_first_node_in_group("shower_activity_ui")
    if panel != null:
        panel.open_for_player(player)

func _spawn_shower_activity_panel() -> void:
    var panel := SHOWER_ACTIVITY_PANEL_SCRIPT.new()
    panel.add_to_group("shower_activity_ui")
    add_child(panel)

func _spawn_home_wardrobe() -> void:
    var wardrobe: Area2D = HOME_WARDROBE_SCENE.instantiate()
    wardrobe.position = Vector2(870, 820)
    wardrobe.wardrobe_interacted.connect(_on_wardrobe_interacted)
    add_child(wardrobe)

func _on_wardrobe_interacted() -> void:
    var player := get_tree().get_first_node_in_group("player")
    if player == null or player.global_position.distance_to(Vector2(870, 820)) > 100.0:
        return
    var panel := get_tree().get_first_node_in_group("home_wardrobe_ui")
    if panel != null:
        panel.open_for_player(player)

func _spawn_wardrobe_panel() -> void:
    var panel := WARDROBE_PANEL_SCRIPT.new()
    panel.add_to_group("home_wardrobe_ui")
    add_child(panel)

func _spawn_pet_cat() -> void:
    var cat: Area2D = PET_CAT_SCENE.instantiate()
    cat.position = Vector2(735, 875)
    cat.interacted.connect(_on_pet_cat_interacted)
    add_child(cat)

func _on_pet_cat_interacted(_cat: Node) -> void:
    var panel := get_tree().get_first_node_in_group("pet_cat_ui")
    if panel != null:
        panel.open_pet_menu()

func _spawn_village_npc() -> void:
    var npc: Area2D = VILLAGE_NPC_SCENE.instantiate()
    npc.position = Vector2(1450, 400)
    npc.interacted.connect(_on_village_npc_interacted)
    add_child(npc)

func _on_village_npc_interacted(npc_name: String, lines: Array[String]) -> void:
    var panel := get_tree().get_first_node_in_group("village_dialogue_ui")
    if panel != null:
        panel.open_dialogue(npc_name, lines)

func _spawn_village_warung() -> void:
    var warung: Area2D = VILLAGE_WARUNG_SCENE.instantiate()
    warung.position = Vector2(1425, 315)
    warung.interacted.connect(_on_village_warung_interacted)
    add_child(warung)

func _on_village_warung_interacted() -> void:
    var panel := get_tree().get_first_node_in_group("village_warung_ui")
    if panel != null:
        panel.open_shop()
