# Weather System

- WeatherManager selects one deterministic weather type per in-game day: sunny, cloudy, or rainy.
- Weather changes when GameClock emits day_changed.
- WeatherHUD displays the current condition.
- The test plantation receives a subtle overlay tint for cloudy and rainy weather.
- Weather is not yet included in save data; current weather is recalculated from the day on startup.
- Rain currently has no gameplay effect on tapping, latex yield, stamina, or movement.
- This is a prototype and has not been runtime-tested in Godot or on Android.
