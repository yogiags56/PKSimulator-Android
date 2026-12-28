# Game Design Document

## Overview

- **Title:** Petani Karet Simulator
- **Platform:** Android
- **Engine:** Godot 4
- **Genre:** Farming / Life Simulation
- **Camera:** 2D top-down
- **Art direction:** Pixel art
- **Protagonist:** Sono

## Core fantasy

The player lives as Sono, a rubber farmer in Desa Nusantara. The player develops a small rubber plot into a productive farm while taking part in everyday village life.

## Core pillars

1. **Hands-on rubber farming:** trees are individual interactive objects, not abstract production buttons.
2. **A living farm:** each tree tracks its own tapping, latex accumulation, harvest, and recovery state.
3. **Meaningful economy:** players choose when to sell fresh latex or invest time and facilities in processing.
4. **Life beyond work:** home, food, rest, villagers, and pets give the farm a sense of place.
5. **Mobile-first usability:** touch targets, readable panels, and short interaction flows.

## Main gameplay loop

Explore farm → select a rubber tree → tap it → wait using in-game time → harvest latex → store or process it → sell to a collector → buy upgrades → expand the farm.

## World locations

- Sono's house and storage
- Starting rubber plantation
- Rubber collector / buyer
- General store
- Side garden
- Forest
- River and lake
- Unlockable plantation plots

## Design boundaries for the first playable version

The first playable build should focus on a small plantation, Sono movement, tree interaction, tapping/harvesting states, a basic inventory, and a simple buyer. Advanced processing, village life, pets, and large-world expansion can follow after the core loop is stable.
