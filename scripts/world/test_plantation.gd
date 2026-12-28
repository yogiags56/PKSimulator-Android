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
const PET_CAT_SCENE := preload("res://scenes/interactables/pet_cat.tscn")
const VILLAGE_NPC_SCENE := preload("res://scenes/interactables/village_npc.tscn")
const VILLAGE_WARUNG_SCENE := preload("res://scenes/interactables/village_warung.tscn")

func _ready() -> void:
    _create_world_bounds()
    _spawn_rubber_trees()
    _spawn_buyer()
    _spawn_shopkeeper()
    _spawn_home()
    _spawn_pet_cat()
    _spawn_village_npc()
    _spawn_village_warung()
    queue_redraw()

func _draw() -> void:
    for y in range(0, int(WORLD_SIZE.y), 32):
        for x in range(0, int(WORLD_SIZE.x), 32):
            var tint: Color = GRASS_A if ((x / 32 + y / 32) % 2 == 0) else GRASS_B
            draw_rect(Rect2(x, y, 31, 31), tint)

    if WeatherManager.is_raining():
        draw_rect(Rect2(0, 0, WORLD_SIZE.x, WORLD_SIZE.y), Color(0.12, 0.16, 0.24, 0.18))
    elif WeatherManager.current_weather == "cloudy":
        draw_rect(Rect2(0, 0, WORLD_SIZE.x, WORLD_SIZE.y), Color(0.18, 0.19, 0.20, 0.10))

    # Main dirt path and a small clearing near Sono's starting point.
    draw_rect(Rect2(0, 770, WORLD_SIZE.x, 150), PATH)
    draw_rect(Rect2(690, 400, 220, 370), PATH)
    # Village clearing on the eastern edge, connected by a dirt road.
    draw_rect(Rect2(1450, 250, 150, 420), PATH)
    draw_rect(Rect2(1320, 250, 280, 210), Color("#7d9a52"))
    draw_rect(Rect2(1370, 285, 110, 75), Color("#9a6844"))
    draw_rect(Rect2(1358, 270, 134, 22), Color("#4c3223"))
    draw_rect(Rect2(1410, 322, 24, 38), Color("#35251d"))
    draw_string(ThemeDB.fallback_font, Vector2(1370, 258), "WARUNG DESA", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#fff0c9"))

    # Simple wooden shed at the edge of the clearing.
    draw_rect(Rect2(735, 485, 130, 90), Color("#704a2d"))
    draw_rect(Rect2(720, 470, 160, 24), Color("#4c3223"))
    draw_rect(Rect2(785, 525, 30, 50), Color("#35251d"))
    draw_string(ThemeDB.fallback_font, Vector2(735, 458), "GUDANG KEBUN", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#fff0c9"))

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

func _spawn_home() -> void:
    var home: Area2D = SONO_HOME_SCENE.instantiate()
    home.position = Vector2(800, 850)
    home.bed_interacted.connect(_on_bed_interacted)
    add_child(home)

func _on_bed_interacted() -> void:
    var player := get_tree().get_first_node_in_group("player")
    if player == null:
        return
    if player.global_position.distance_to(Vector2(800, 850)) > 150.0:
        return
    LifeManager.rest_at_home()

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
