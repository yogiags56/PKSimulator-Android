extends Node

signal time_changed(hour: int, minute: int, day: int)
signal day_changed(day: int)

@export var real_seconds_per_game_minute: float = 1.0
var day: int = 1
var minute_of_day: int = 6 * 60
var _accumulator := 0.0

func _process(delta: float) -> void:
    _accumulator += delta
    while _accumulator >= real_seconds_per_game_minute:
        _accumulator -= real_seconds_per_game_minute
        advance_minutes(1)

func advance_minutes(amount: int) -> void:
    if amount <= 0:
        return
    var previous_day := day
    var total := minute_of_day + amount
    day += int(floor(float(total) / 1440.0))
    minute_of_day = posmod(total, 1440)
    if day != previous_day:
        for _i in range(day - previous_day):
            EconomyManager.advance_market_day()
        day_changed.emit(day)
    time_changed.emit(get_hour(), get_minute(), day)

func get_hour() -> int:
    return int(minute_of_day / 60)

func get_minute() -> int:
    return minute_of_day % 60

func get_time_text() -> String:
    return "%02d:%02d" % [get_hour(), get_minute()]

func advance_to_morning() -> void:
    var minutes := 0
    if minute_of_day < 6 * 60:
        minutes = 6 * 60 - minute_of_day
    else:
        minutes = 1440 - minute_of_day + 6 * 60
    advance_minutes(minutes)
