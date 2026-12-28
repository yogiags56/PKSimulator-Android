# Gameplay: Rubber Tree Cycle

## Interaction

A rubber tree is an interactable world object. The player taps its trunk/tree hit area and sees a context panel with its level, current state, progress, and available action. The current prototype uses direct tree selection; proximity gating can be added when interaction range is implemented.

## Tree state machine

```text
READY_TO_TAP
    ↓ tap action succeeds
COLLECTING
    ↓ collection game-time threshold reached
READY_TO_HARVEST
    ↓ player collects latex
RECOVERING
    ↓ recovery game-time threshold reached
READY_TO_TAP
```

Each tree owns its own state and progress. Harvesting one tree must not reset or advance another tree.

## Current prototype behavior

- Reusable scene: `scenes/interactables/rubber_tree.tscn`
- State logic: `scripts/systems/rubber_tree.gd`
- Context panel: `scripts/ui/rubber_tree_panel.gd`
- Trees are spawned individually by the test plantation.
- Prototype defaults: 120 in-game minutes to collect and 240 in-game minutes to recover.
- Prototype clock rate: 5 in-game minutes per real second while the game is running.
- Tree level increases the prototype latex yield by 10% per level above level 1.
- The prototype harvest action currently reports the yield in the context panel; inventory transfer is not implemented yet.

These values are temporary balancing values and should move to centralized data resources before production.

## Tapping minigame — prototype implemented

- [x] Show a guided tapping line on the trunk.
- [x] The player traces the line with touch or mouse input.
- [x] Calculate accuracy from deviation from the guide.
- [x] Convert accuracy into a quality grade and a modest yield/quality modifier.
- [x] A failed attempt should not create latex; communicate the result clearly.
- [ ] Tool level and player skill may influence tolerance or bonuses.

Suggested initial grade bands (subject to playtesting):

| Accuracy | Grade |
|---:|---|
| 95–100% | S |
| 85–94% | A |
| 70–84% | B |
| 50–69% | C |
| Below 50% | Failed |

## Latex accumulation

- Use the game's simulation clock, never real-world elapsed time.
- Current prototype advances each tree while the scene is running.
- A centralized clock and save-aware progression are required before sleeping, pausing, or loading saves can advance the process consistently.
- Accumulation duration and yield are balancing data, not hard-coded into UI.
- Do not allow repeated harvests from the same tree without a new successful tapping cycle.

## Harvest interaction

When the tree is ready, show a harvest action. Confirming harvest returns a latex quantity and moves the tree to RECOVERING. The next milestone must transfer this quantity to inventory and handle capacity/overflow.

## Tree recovery

After a configured in-game recovery period, the tree returns to READY_TO_TAP. Tree health/maintenance may affect yield or recovery in later versions.
