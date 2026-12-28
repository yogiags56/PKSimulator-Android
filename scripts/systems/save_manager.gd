extends Node

const SAVE_PATH := "user://petani_karet_save.json"
signal save_completed(success: bool, message: String)
signal load_completed(success: bool, message: String)

func save_game() -> bool:
    var player := get_tree().get_first_node_in_group("player")
    var tree_data: Array[Dictionary] = []
    for tree in get_tree().get_nodes_in_group("rubber_trees"):
        tree_data.append(tree.get_save_data())
    var data := {
        "version": 1,
        "clock": {"day": GameClock.day, "minute_of_day": GameClock.minute_of_day},
        "life": {"stamina": LifeManager.stamina},
        "economy": {"balance": EconomyManager.balance, "market_day": EconomyManager.market_day},
        "inventory": {"backpack": InventoryManager.backpack, "storage": InventoryManager.storage},
        "upgrades": UpgradeManager.levels,
        "player": {"position_x": player.global_position.x, "position_y": player.global_position.y} if player != null else {},
        "trees": tree_data,
        "pet": PetManager.get_save_data(),
        "pet_cats": _get_pet_cat_data()
    }
    var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
    if file == null:
        save_completed.emit(false, "Tidak dapat membuka file penyimpanan.")
        return false
    file.store_string(JSON.stringify(data))
    file.close()
    save_completed.emit(true, "Permainan berhasil disimpan.")
    return true

func load_game() -> bool:
    if not FileAccess.file_exists(SAVE_PATH):
        load_completed.emit(false, "Belum ada data penyimpanan.")
        return false
    var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
    if file == null:
        load_completed.emit(false, "File penyimpanan tidak dapat dibaca.")
        return false
    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()
    if typeof(parsed) != TYPE_DICTIONARY or int(parsed.get("version", 0)) != 1:
        load_completed.emit(false, "Format save tidak dikenal atau rusak.")
        return false
    var data: Dictionary = parsed
    var clock: Dictionary = data.get("clock", {})
    GameClock.day = maxi(1, int(clock.get("day", 1)))
    GameClock.minute_of_day = posmod(int(clock.get("minute_of_day", 360)), 1440)
    var life: Dictionary = data.get("life", {})
    LifeManager.set_stamina(float(life.get("stamina", 100.0)))
    var economy: Dictionary = data.get("economy", {})
    EconomyManager.balance = maxi(0, int(economy.get("balance", 25000)))
    EconomyManager.market_day = maxi(1, int(economy.get("market_day", GameClock.day)))
    EconomyManager.refresh_market()
    var inventory: Dictionary = data.get("inventory", {})
    InventoryManager.backpack.assign(inventory.get("backpack", []))
    InventoryManager.storage.assign(inventory.get("storage", []))
    InventoryManager.inventory_changed.emit()
    var upgrades: Dictionary = data.get("upgrades", {})
    for key in UpgradeManager.levels.keys():
        UpgradeManager.levels[key] = clampi(int(upgrades.get(key, 0)), 0, int(UpgradeManager.DEFINITIONS[key]["max_level"]))
    UpgradeManager._apply_upgrades()
    var player := get_tree().get_first_node_in_group("player")
    if player != null:
        var player_data: Dictionary = data.get("player", {})
        player.global_position = Vector2(float(player_data.get("position_x", player.global_position.x)), float(player_data.get("position_y", player.global_position.y)))
    var saved_trees: Array = data.get("trees", [])
    var trees := get_tree().get_nodes_in_group("rubber_trees")
    for i in range(mini(saved_trees.size(), trees.size())):
        trees[i].load_save_data(saved_trees[i])
    PetManager.load_save_data(data.get("pet", {}))
    _load_pet_cat_data(data.get("pet_cats", []))
    GameClock.time_changed.emit(GameClock.get_hour(), GameClock.get_minute(), GameClock.day)
    load_completed.emit(true, "Permainan berhasil dimuat.")
    return true

func _get_pet_cat_data() -> Array[Dictionary]:
    var result: Array[Dictionary] = []
    for cat in get_tree().get_nodes_in_group("pet_cats"):
        result.append(cat.get_save_data())
    return result

func _load_pet_cat_data(saved_cats: Array) -> void:
    var cats := get_tree().get_nodes_in_group("pet_cats")
    for i in range(mini(saved_cats.size(), cats.size())):
        cats[i].load_save_data(saved_cats[i])
