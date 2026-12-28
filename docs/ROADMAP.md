# Development Roadmap

## Milestone 0 — Project foundation
- [x] Initialize Godot 4 project configuration
- [x] Add boot scene and placeholder screen
- [x] Document game concept and architecture
- [ ] Open and run project in Godot editor to verify import and runtime

## Visual redesign — foundation
- [x] Approve detailed pixel-art direction with 2D top-down camera
- [x] Document visual direction and first-area layout
- [x] Replace checkerboard test ground with varied grass patches, dirt-path edging, and sparse ground details
- [ ] Replace procedural ground with a production terrain tileset
- [ ] Create production Sono sprite sheet with four-direction idle/walk animation
- [ ] Replace placeholder home, warehouse, and warung drawings with modular pixel-art scenes
- [ ] Validate visual readability and performance on Android

## Sono outfit states
- [x] Define canonical work, home-singlet, home-shirtless, and sleep outfit states
- [x] Add a procedural placeholder outfit switch API to Sono (set_outfit / get_outfit)
- [x] Switch Sono to casual clothing near the home area and back to work clothes outside
- [x] Add sleep outfit before resting and casual outfit after waking
- [ ] Add an explicit wardrobe choice between singlet and shirtless home outfits
- [ ] Replace procedural outfit drawings with production transparent sprite frames
- [ ] Add dedicated home activities and sleep animation

## Home shower and manual wardrobe
- [x] Remove automatic outfit switching based on distance from home
- [x] Add interactive shower point at Sono's home
- [x] Require bathing before selecting a different outfit
- [x] Add manual wardrobe choices: singlet, shirtless, and work clothes
- [x] Clear the bath-ready state after changing into work clothes
- [x] Preserve the selected outfit after waking up
- [ ] Add a clear shower / wardrobe status indicator and validate interaction distances
- [ ] Test the complete before-work and after-work routine in Godot on Android

## Milestone 1 — Player and test environment
- [x] Implement Sono movement and collision (initial prototype)
- [x] Add a small test plantation (placeholder pixel map)
- [x] Add camera follow and mobile touch controls (initial prototype)
- [ ] Replace procedural placeholder with production Sono sprite and directional animations
- [ ] Verify movement and touch controls in Godot Editor and Android export

## Milestone 2 — Rubber tree interaction
- [x] Create reusable rubber tree scene
- [x] Add independent per-tree state machine
- [x] Add tree selection and context panel
- [x] Add basic tap and harvest actions
- [ ] Add tapping-line accuracy minigame
- [ ] Add harvest transfer into inventory
- [ ] Validate touch picking and UI layout on Android

## Milestone 3 — Latex and inventory
- [ ] Implement a centralized in-game clock and offline/save-aware accumulation
- [ ] Implement harvest inventory transfer
- [ ] Add item stacks, weight, and capacity
- [ ] Add storage and overflow handling

## Milestone 4 — Economy
- [x] Add collector NPC and sale UI (initial prototype)
- [x] Add daily market prices (prototype deterministic day cycle)
- [ ] Add general store and purchases

## Milestone 5 — Progression
- [x] Add tools and upgrades (initial prototype; persistence and balance testing pending)
- [ ] Add tree care and plantation expansion
- [x] Add initial home and bed interaction
- [x] Add JSON save/load for core player progress (prototype; validation pending)
- [ ] Add dedicated home storage and save migration

## Milestone 6 — Life simulation
- [x] Add prototype hunger, meal stock, eating, and warung meal purchase
- [x] Add hunger and stamina requirements/costs for rubber-tree work
- [ ] Add home activities and food
- [x] Add prototype day/night clock, stamina, and rest (home/bed restriction pending)
- [x] Add first village clearing, warung placeholder, and interactive villager dialogue
- [x] Add interactive warung with stamina-restoring food and drink
- [ ] Expand villagers, weather effects, and additional locations
- [x] Add first interactive pet cat with feeding and affection prototype
- [x] Add wandering, simple movement animation, feeding/petting reactions, and shop food purchase

## Release preparation
- [ ] Android input and aspect-ratio testing
- [ ] Performance and memory profiling on target devices
- [ ] Save migration and recovery tests
- [ ] Export and installable APK/AAB validation
