extends Node

## Lightweight inventory singleton. Weight is measured in kilograms.

signal inventory_changed
signal capacity_changed

@export var backpack_capacity_kg: float = 30.0
@export var storage_capacity_kg: float = 500.0

var backpack: Array[Dictionary] = []
var storage: Array[Dictionary] = []

func _ready() -> void:
    _ensure_latex_stack(backpack)

func get_weight(items: Array[Dictionary]) -> float:
    var total := 0.0
    for item in items:
        total += float(item.get("weight", 0.0)) * int(item.get("quantity", 0))
    return snappedf(total, 0.01)

func get_backpack_weight() -> float:
    return get_weight(backpack)

func get_storage_weight() -> float:
    return get_weight(storage)

func add_latex(amount_kg: float, quality: String = "B") -> float:
    if amount_kg <= 0.0:
        return 0.0
    var total_free := maxf(0.0, backpack_capacity_kg - get_backpack_weight()) + maxf(0.0, storage_capacity_kg - get_storage_weight())
    if amount_kg > total_free:
        return 0.0
    var bag_free := maxf(0.0, backpack_capacity_kg - get_backpack_weight())
    var bag_amount := minf(amount_kg, bag_free)
    var storage_amount := amount_kg - bag_amount
    if bag_amount > 0.0:
        _add_to_stack(backpack, "fresh_latex_" + quality.to_lower(), "Lateks segar (" + quality + ")", bag_amount, 1.0, quality)
    if storage_amount > 0.0:
        _add_to_stack(storage, "fresh_latex_" + quality.to_lower(), "Lateks segar (" + quality + ")", storage_amount, 1.0, quality)
    inventory_changed.emit()
    return snappedf(amount_kg, 0.01)

func remove_latex(quality: String, quantity_kg: float) -> float:
    if quantity_kg <= 0.0:
        return 0.0
    var item_id := "fresh_latex_" + quality.to_lower()
    var remaining := quantity_kg
    var removed := 0.0
    for items in [backpack, storage]:
        var index := _find_item(items, item_id)
        if index == -1:
            continue
        var item: Dictionary = items[index]
        var take := minf(remaining, float(item.get("quantity", 0.0)))
        item["quantity"] = snappedf(float(item.get("quantity", 0.0)) - take, 0.01)
        remaining -= take
        removed += take
        if float(item["quantity"]) <= 0.001:
            items.remove_at(index)
        if remaining <= 0.001:
            break
    if removed > 0.0:
        inventory_changed.emit()
    return snappedf(removed, 0.01)

func get_total_latex_quantity(quality: String) -> float:
    return snappedf(
        get_latex_quantity(quality, "backpack") + get_latex_quantity(quality, "storage"),
        0.01
    )

func get_latex_quantity(quality: String, location: String = "backpack") -> float:
    var items := backpack if location == "backpack" else storage
    var index := _find_item(items, "fresh_latex_" + quality.to_lower())
    return 0.0 if index == -1 else float(items[index].get("quantity", 0.0))

func transfer_to_storage(item_id: String, quantity_kg: float) -> float:
    return _transfer(backpack, storage, item_id, quantity_kg, storage_capacity_kg)

func transfer_to_backpack(item_id: String, quantity_kg: float) -> float:
    return _transfer(storage, backpack, item_id, quantity_kg, backpack_capacity_kg)

func _transfer(source: Array[Dictionary], destination: Array[Dictionary], item_id: String, requested: float, capacity: float) -> float:
    if requested <= 0.0:
        return 0.0
    var source_index := _find_item(source, item_id)
    if source_index == -1:
        return 0.0
    var source_item: Dictionary = source[source_index]
    var available := float(source_item.get("quantity", 0.0))
    var free_capacity := maxf(0.0, capacity - get_weight(destination))
    var moved := minf(requested, minf(available, free_capacity))
    if moved <= 0.0:
        return 0.0
    source_item["quantity"] = snappedf(available - moved, 0.01)
    if float(source_item["quantity"]) <= 0.001:
        source.remove_at(source_index)
    _add_to_stack(destination, item_id, str(source_item.get("name", "Lateks segar")), moved, float(source_item.get("weight", 1.0)), str(source_item.get("quality", "B")))
    inventory_changed.emit()
    return snappedf(moved, 0.01)

func get_items_summary(items: Array[Dictionary]) -> String:
    if items.is_empty():
        return "Kosong"
    var lines: PackedStringArray = []
    for item in items:
        lines.append("%s: %.2f kg" % [str(item.get("name", "Barang")), float(item.get("quantity", 0.0))])
    return "\n".join(lines)

func _ensure_latex_stack(items: Array[Dictionary]) -> void:
    pass

func _find_item(items: Array[Dictionary], item_id: String) -> int:
    for i in range(items.size()):
        if str(items[i].get("id", "")) == item_id:
            return i
    return -1

func _add_to_stack(items: Array[Dictionary], item_id: String, item_name: String, quantity: float, weight: float, quality: String) -> void:
    var index := _find_item(items, item_id)
    if index == -1:
        items.append({"id": item_id, "name": item_name, "quantity": snappedf(quantity, 0.01), "weight": weight, "quality": quality})
    else:
        items[index]["quantity"] = snappedf(float(items[index]["quantity"]) + quantity, 0.01)
