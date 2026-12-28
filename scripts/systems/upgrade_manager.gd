extends Node

signal upgrades_changed
signal purchase_result(upgrade_id: String, success: bool, message: String)

const DEFINITIONS := {
    "knife": {"name": "Pisau Sadap", "base_cost": 12000, "description": "Mempermudah minigame sadap.", "max_level": 3},
    "bucket": {"name": "Ember Getah", "base_cost": 9000, "description": "Meningkatkan hasil lateks 10% per level.", "max_level": 3},
    "backpack": {"name": "Ransel Besar", "base_cost": 15000, "description": "Menambah kapasitas ransel 15 kg per level.", "max_level": 3},
    "boots": {"name": "Sepatu Bot", "base_cost": 11000, "description": "Meningkatkan kecepatan berjalan Sono.", "max_level": 3},
    "warehouse": {"name": "Gudang Luas", "base_cost": 25000, "description": "Menambah kapasitas gudang 250 kg per level.", "max_level": 3}
}

var levels: Dictionary = {"knife": 0, "bucket": 0, "backpack": 0, "boots": 0, "warehouse": 0}

func _ready() -> void:
    _apply_upgrades()

func get_level(upgrade_id: String) -> int:
    return int(levels.get(upgrade_id, 0))

func get_cost(upgrade_id: String) -> int:
    if not DEFINITIONS.has(upgrade_id):
        return -1
    var definition: Dictionary = DEFINITIONS[upgrade_id]
    var level := get_level(upgrade_id)
    if level >= int(definition["max_level"]):
        return -1
    return int(definition["base_cost"]) * (level + 1)

func buy(upgrade_id: String) -> bool:
    if not DEFINITIONS.has(upgrade_id):
        purchase_result.emit(upgrade_id, false, "Upgrade tidak ditemukan.")
        return false
    var cost := get_cost(upgrade_id)
    if cost < 0:
        purchase_result.emit(upgrade_id, false, "Upgrade sudah mencapai level maksimum.")
        return false
    if not EconomyManager.debit(cost):
        purchase_result.emit(upgrade_id, false, "Uang Sono belum cukup.")
        return false
    levels[upgrade_id] = get_level(upgrade_id) + 1
    _apply_upgrades()
    upgrades_changed.emit()
    purchase_result.emit(upgrade_id, true, "Berhasil membeli " + str(DEFINITIONS[upgrade_id]["name"]) + ".")
    return true

func _apply_upgrades() -> void:
    InventoryManager.backpack_capacity_kg = 30.0 + get_level("backpack") * 15.0
    InventoryManager.storage_capacity_kg = 500.0 + get_level("warehouse") * 250.0
    InventoryManager.capacity_changed.emit()
    var player := get_tree().get_first_node_in_group("player")
    if player != null:
        player.move_speed = 150.0 + get_level("boots") * 15.0

func get_latex_yield_multiplier() -> float:
    return 1.0 + get_level("bucket") * 0.10

func get_tapping_tolerance_bonus() -> float:
    return float(get_level("knife")) * 5.0
