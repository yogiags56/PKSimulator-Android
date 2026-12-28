extends CanvasLayer

var panel: PanelContainer
var title_label: Label
var status_label: Label

func _ready() -> void:
    _build_ui()
    WeatherManager.weather_changed.connect(_on_weather_changed)
    _on_weather_changed(WeatherManager.current_weather, WeatherManager.get_display_name())

func _build_ui() -> void:
    panel = PanelContainer.new()
    panel.set_anchors_preset(Control.PRESET_TOP_LEFT)
    panel.position = Vector2(12, 12)
    panel.custom_minimum_size = Vector2(175, 65)
    add_child(panel)
    var column := VBoxContainer.new()
    panel.add_child(column)
    title_label = Label.new()
    title_label.text = "CUACA KEBUN"
    column.add_child(title_label)
    status_label = Label.new()
    column.add_child(status_label)

func _on_weather_changed(weather_id: String, display_name: String) -> void:
    var symbol := "☀" if weather_id == "sunny" else "☁" if weather_id == "cloudy" else "🌧"
    status_label.text = symbol + " " + display_name
