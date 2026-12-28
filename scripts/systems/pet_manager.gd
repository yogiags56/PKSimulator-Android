extends Node

signal pet_stats_changed(hunger: float, affection: int)
signal pet_message(message: String)
signal cat_fed
signal cat_petted

var hunger: float = 75.0
var affection: int = 0
var food_stock: int = 3

func _ready() -> void:
    GameClock.day_changed.connect(_on_day_changed)

func _on_day_changed(_day: int) -> void:
    hunger = maxf(0.0, hunger - 25.0)
    pet_stats_changed.emit(hunger, affection)

func feed_cat() -> bool:
    if food_stock <= 0:
        pet_message.emit("Makanan kucing habis. Beli persediaan di toko.")
        return false
    if hunger >= 100.0:
        pet_message.emit("Kucing masih kenyang.")
        return false
    food_stock -= 1
    hunger = minf(100.0, hunger + 40.0)
    affection = mini(100, affection + 2)
    pet_stats_changed.emit(hunger, affection)
    cat_fed.emit()
    pet_message.emit("Kucing makan dengan lahap!")
    return true

func buy_food() -> bool:
    const FOOD_PRICE := 1500
    if not EconomyManager.debit(FOOD_PRICE):
        pet_message.emit("Uang Sono belum cukup untuk membeli makanan.")
        return false
    food_stock += 5
    pet_stats_changed.emit(hunger, affection)
    pet_message.emit("Makanan kucing bertambah 5 bungkus.")
    return true

func pet_cat() -> void:
    affection = mini(100, affection + 5)
    pet_stats_changed.emit(hunger, affection)
    cat_petted.emit()
    pet_message.emit("Sono mengelus kucing. Meong!")
 
func get_save_data() -> Dictionary:
    return {"hunger": hunger, "affection": affection, "food_stock": food_stock}

func load_save_data(data: Dictionary) -> void:
    hunger = clampf(float(data.get("hunger", 75.0)), 0.0, 100.0)
    affection = clampi(int(data.get("affection", 0)), 0, 100)
    food_stock = maxi(0, int(data.get("food_stock", 3)))
    pet_stats_changed.emit(hunger, affection)
