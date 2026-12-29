# World Interior and Building Interaction

## Design rule

Buildings are destinations with interiors, not clickable shop buttons. The player must enter a building through its doorway before interacting with any object or NPC inside.

## Shared flow

1. Sono approaches the visible entrance from outside.
2. An entrance interaction prompt appears only when Sono is within the doorway's interaction range.
3. Activating the entrance transitions to that building's interior scene.
4. Sono appears at a defined interior spawn point, facing into the room.
5. Interior objects and NPCs can be interacted with only while the interior scene is active and Sono is close enough.
6. The exit doorway returns Sono to the exterior spawn point, preserving the correct position and facing direction.

## Building requirements

### Sono's house

Exterior:
- A visible front door is the only normal entrance.
- Bathroom, wardrobe, bed, cat and other household interactions must not be reachable from outside.

Interior:
- Traditional bathroom with a water cistern (bak) and dipper (gayung), not a shower head or bathtub.
- Wardrobe for player-selected outfit changes.
- Bed for sleeping and resting.
- Household cat and other furniture/interactions where appropriate.
- Shower, wardrobe and bed panels open only when Sono is inside and near the relevant object.

### Plantation warehouse

Exterior:
- Enter through the warehouse door.
- No storage panel opens from touching the exterior building art.

Interior:
- Storage shelves / inventory area.
- Equipment and supply interaction points.
- Latex transfer and storage interactions belong here.

### Village warung

Exterior:
- Enter through the warung door.
- Buying food or drinks is not possible from the road or by touching the building sprite.

Interior:
- Warung keeper stands behind a counter.
- Sono approaches the keeper/counter and interacts to open the shop panel.
- Purchases update money and carried meal stock.

### Rubber collector

Exterior:
- Collector's building has a visible entrance and exit.

Interior:
- Pak Nur stands at a counter.
- Selling latex is available only by approaching and interacting with Pak Nur inside.

## Technical architecture

- Each building is a separate exterior/interior scene pair.
- Use a reusable entrance/exit controller or a consistent scene-transition API.
- The transition API records the exterior return position and the interior spawn marker.
- Interactable objects are placed in interior scenes, not spawned on the exterior map.
- Interior interactions must check both scene context and proximity.
- Keep player inventory, money, life stats, tree states and save data in autoload managers so they persist across scene changes.
- Avoid direct UI opening from exterior building Area2D input events.
- Mobile controls and camera must continue working after scene changes.

## Acceptance checks

- Tapping a building wall or roof does nothing.
- Approaching the door exposes the entrance action.
- Entering loads the correct interior and positions Sono at the interior spawn.
- Shop, shower, bed, wardrobe and storage cannot be used from outside.
- Interior NPC/object panels open only when Sono is near the corresponding target.
- Exiting returns Sono to the exterior at the correct door location.
- Money, inventory, meal stock, life stats and rubber tree progress remain intact after entering and exiting.
- No interior scene is considered complete until these checks are tested in Godot on the target mobile layout.

## Implementation order

1. Build and validate the reusable entrance/exit transition.
2. Implement Sono's house interior first.
3. Move bathroom, wardrobe, bed and cat interactions into the house interior.
4. Implement the warung interior and move the keeper inside.
5. Implement the collector interior and move Pak Nur inside.
6. Implement the warehouse interior and its storage interactions.
7. Remove the old exterior direct-interaction handlers after each interior path is verified.
