# Time and Life Simulation

## Prototype clock
- Game starts at 06:00 on Day 1.
- GameClock is the single source of truth for day and time.
- Prototype speed: one game minute per real second.
- Crossing midnight advances the market day.

## Stamina
- Sono starts with 100 stamina.
- Walking drains stamina at 2 points per real second.
- Stamina is clamped between 0 and 100.
- Rest restores stamina to full and advances the clock to 06:00.

## Current limitations
- Rest is currently exposed as a demo HUD action and is not yet restricted to a bed/home.
- Clock and stamina are not yet persisted in save data.
- Work actions are not yet blocked when stamina reaches zero; this is a UI/gameplay integration task.
- Clock rate and stamina drain are prototype balancing values.
