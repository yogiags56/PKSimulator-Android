# Gameplay: Rubber Tree Cycle

## Interaction

A rubber tree is an interactable world object. When Sono is close enough and the player taps it, show a context panel with the tree's level, condition, current state, estimated yield, and available action.

## Tree state machine

```text
READY_TO_TAP
    ↓ tap action succeeds
TAPPED / LATEX_COLLECTING
    ↓ accumulation reaches threshold
READY_TO_HARVEST
    ↓ player collects latex
RECOVERING
    ↓ recovery duration completes
READY_TO_TAP
```

Each tree owns its own state and progress. Harvesting one tree must not reset or advance another tree.

## Tapping minigame

- Show a guided tapping line on the trunk.
- The player traces the line with touch or mouse input.
- Calculate accuracy from deviation from the guide.
- Convert accuracy into a quality grade and a modest yield/quality modifier.
- A failed attempt should not create latex; communicate the result clearly.
- Tool level and player skill may influence tolerance or bonuses.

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
- Store progress as game-time data so sleeping or loading a save can advance it consistently.
- Accumulation duration and yield are balancing data, not hard-coded into UI.
- Do not allow repeated harvests from the same tree without a new successful tapping cycle.

## Harvest interaction

When the tree is ready, show a harvest panel containing estimated/current latex quantity, quality, and available carrying capacity. Confirming harvest transfers the latex to inventory and moves the tree to RECOVERING.

If inventory capacity is insufficient, either harvest only the amount that fits or require the player to free capacity; the final behavior should be selected during implementation and communicated in the UI.

## Tree recovery

After a configured in-game recovery period, the tree returns to READY_TO_TAP. Tree health/maintenance may affect yield or recovery in later versions.
