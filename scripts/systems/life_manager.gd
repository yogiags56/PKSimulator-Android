extends Node

signal stamina_changed(current: float, maximum: float)
signal hunger_changed(current: float, maximum: float)
signal rested
signal life_message(message: String)

@export var max_stamina: float = 100.0
@export var movement_drain_per_second: float = 2.0
@export var max_hunger: float = 100.0
var stamina: float = 100.0
var hunger: float = 100.0
var meal_stock: int = 0
var _drain_accumulator := 0.0

func _ready() -> void:
    GameClock.time_changed.connect(_on_time_changed)

func _process(delta: float) -> void:
    var player := get_tree().get_first_node_in_group("player") as CharacterBody2D
    if player != null and player.velocity.length_squared() > 1.0:
        _drain_accumulator += delta * movement_drain_per_second
        if _drain_accumulator >= 1.0:
            var drain := floor(_drain_accumulator)
            _drain_accumulator -= drain
            set_stamina(stamina - drain)

func _on_time_changed(hour: int, minute: int, _day: int) -> void:
    if minute == 0 and hour % 3 == 0:
        set_hunger(hunger - 5.0)

func set_stamina(value: float) -> void:
    stamina = clampf(value, 0.0, max_stamina)
    stamina_changed.emit(stamina, max_stamina)

func set_hunger(value: float) -> void:
    hunger = clampf(value, 0.0, max_hunger)
    hunger_changed.emit(hunger, max_hunger)

func can_work() -> bool:
    return stamina >= 5.0 and hunger > 0.0

func spend_work_stamina(amount: float) -> bool:
    if amount <= 0.0:
        return true
    if hunger <= 0.0:
        life_message.emit("Sono terlalu lapar untuk bekerja. Makan terlebih dahulu.")
        return false
    if stamina < amount:
        life_message.emit("Stamina Sono tidak cukup untuk bekerja. Istirahat atau makan dahulu.")
        return false
    set_stamina(stamina - amount)
    return true

func buy_meal() -> bool:
    const MEAL_PRICE := 2500
    if not EconomyManager.debit(MEAL_PRICE):
        life_message.emit("Uang Sono belum cukup untuk membeli nasi bungkus.")
        return false
    meal_stock += 1
    life_message.emit("Nasi bungkus disimpan. Persediaan: %d." % meal_stock)
    return true

func eat_meal() -> bool:
    if meal_stock <= 0:
        life_message.emit("Tidak ada makanan. Kunjungi warung desa.")
        return false
    if hunger >= max_hunger and stamina >= max_stamina:
        life_message.emit("Sono belum perlu makan.")
        return false
    meal_stock -= 1
    set_hunger(hunger + 35.0)
    set_stamina(stamina + 15.0)
    life_message.emit("Sono makan nasi bungkus. Lapar berkurang dan stamina pulih.")
    return true

func rest_at_home() -> void:
    GameClock.advance_to_morning()
    set_stamina(max_stamina)
    set_hunger(hunger - 10.0)
    rested.emit()

func get_stamina_text() -> String:
    return "%d / %d" % [roundi(stamina), roundi(max_stamina)]

func get_hunger_text() -> String:
    return "%d / %d" % [roundi(hunger), roundi(max_hunger)]

func get_save_data() -> Dictionary:
    return {"stamina": stamina, "hunger": hunger, "meal_stock": meal_stock}

func load_save_data(data: Dictionary) -> void:
    set_stamina(float(data.get("stamina", 100.0)))
    set_hunger(float(data.get("hunger", 100.0)))
    meal_stock = maxi(0, int(data.get("meal_stock", 0)))
