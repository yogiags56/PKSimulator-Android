extends Node

signal weather_changed(weather_id: String, display_name: String)

const WEATHER := {
    "sunny": {"name": "Cerah", "rain": false},
    "cloudy": {"name": "Mendung", "rain": false},
    "rainy": {"name": "Hujan", "rain": true}
}
var current_weather: String = "sunny"

func _ready() -> void:
    GameClock.day_changed.connect(_on_day_changed)
    set_weather_for_day(GameClock.day)

func _on_day_changed(day: int) -> void:
    set_weather_for_day(day)

func set_weather_for_day(day: int) -> void:
    var options := ["sunny", "cloudy", "rainy", "sunny", "cloudy"]
    current_weather = options[posmod(day * 7 + 3, options.size())]
    weather_changed.emit(current_weather, get_display_name())

func get_display_name() -> String:
    return str(WEATHER.get(current_weather, WEATHER["sunny"])["name"])

func is_raining() -> bool:
    return bool(WEATHER.get(current_weather, WEATHER["sunny"])["rain"])
