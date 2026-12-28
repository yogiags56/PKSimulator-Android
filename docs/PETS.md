# Pet Cat Prototype

- One cat named Belang spawns in Sono's yard.
- The cat is a reusable Area2D scene with a procedural pixel-art placeholder.
- Tapping the cat opens a care panel.
- PetManager tracks hunger (0-100), affection (0-100), and food stock.
- Hunger decreases by 25 at each new in-game day; feeding consumes one food and restores 40 hunger.
- Petting increases affection by 5; feeding increases affection by 2.
- Pet state is included in save data.
- Current limitations: single stationary cat, fixed starting food stock, no shop purchase integration, no movement/animation/pathfinding, and no runtime validation in Godot or Android.
