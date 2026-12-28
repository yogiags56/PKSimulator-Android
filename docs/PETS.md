# Pet Cat System

- Belang spawns in Sono's yard and wanders within the configured yard rectangle.
- Procedural pixel-art animation includes walking bob, alternating legs, and a swaying tail.
- Feeding and petting trigger brief cat reactions through PetManager signals.
- Hunger ranges from 0 to 100; it decreases by 25 each in-game day.
- Feeding consumes one food, restores 40 hunger, and adds 2 affection.
- Petting adds 5 affection.
- The farm supply shop sells 5 food portions for Rp 1.500, provided Sono has enough money.
- Pet hunger, affection, food stock, and cat position are included in save data.
- Current limits: one cat, no pathfinding around obstacles, no full sleep animation, no sound, and no Godot/Android runtime verification.
