extends Node

signal stamina_changed(current: float, maximum: float)
signal rested

@export var max_stamina: float = 100.0
@export var movement_drain_per_second: float = 2.0
var stamina: float = 100.0
var _drain_accumulator := 0.0

func _process(delta: float) -> void:
    var player := get_tree().get_first_node_in_group("player") as CharacterBody2D
    if player != null and player.velocity.length_squared() > 1.0:
        _drain_accumulator += delta * movement_drain_per_second
        if _drain_accumulator >= 1.0:
            var drain := floor(_drain_accumulator)
            _drain_accumulator -= drain
            set_stamina(stamina - drain)

func set_stamina(value: float) -> void:
    stamina = clampf(value, 0.0, max_stamina)
    stamina_changed.emit(stamina, max_stamina)

func can_work() -> bool:
    return stamina > 0.0

func rest_until_morning() -> void:
    GameClock.advance_to_morning()
    set_stamina(max_stamina)
    rested.emit()

func get_stamina_text() -> String:
    return "%d / %d" % [roundi(stamina), roundi(max_stamina)]
