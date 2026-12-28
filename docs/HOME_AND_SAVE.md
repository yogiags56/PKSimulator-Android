# Home and Save System

- Sono's prototype home is placed at world position (800, 850) in the test plantation.
- Touching the bed interaction area while Sono is within 150 world units advances to 06:00 and restores stamina.
- Save data is written to user://petani_karet_save.json using JSON.
- Version 1 stores game day/time, stamina, wallet/market day, backpack and warehouse inventory, upgrade levels, Sono's position, and rubber tree state/progress/quality.
- The life HUD provides save and load buttons. Resting at home also triggers a save.
- Save format versioning is present; migration between versions is not implemented yet.
- This prototype has not yet been runtime-tested in Godot or on Android. Tree ordering must remain stable between save and load until persistent tree IDs are introduced.
