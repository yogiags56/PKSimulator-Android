# Economy and Trading

## Currency

The game uses Indonesian rupiah (Rp) for player-facing prices.

## Inventory categories

- Fresh latex
- Processed rubber sheets
- Seeds and farm supplies
- Food and consumables
- Materials and other goods

Items should have explicit stack limits and weight values where appropriate. The backpack and home storage have separate capacities.

## Selling

The player visits the rubber collector (initial NPC concept: Pak Nur), chooses an item and quantity, reviews the unit price and total, then confirms the sale.

Fresh latex can be sold directly. Processing into rubber sheets is a later feature that may require equipment, input quantity, and in-game processing time.

## Price model

Market prices may change by in-game day within configured bounds. Quality can modify the sale price, but should not multiply rewards so aggressively that early progression becomes trivial.

All prices, price ranges, and quality multipliers must live in centralized balance data rather than UI scripts.

## Purchases and upgrades

The general store sells tools and supplies. Upgrade purchases must check the player's funds, apply the upgrade once, and provide clear feedback.

Potential upgrades:
- Tapping knife: tapping quality/efficiency
- Latex container: collection capacity
- Backpack: carrying capacity
- Boots: movement speed
- Tree care: productivity
- Warehouse: storage capacity
- Processing equipment: processing speed/capacity

## Initial balancing note

Numbers shown in early mockups are placeholders for prototyping, not final economic truth. Playtesting should determine yields, time costs, item weights, prices, and upgrade costs together.
