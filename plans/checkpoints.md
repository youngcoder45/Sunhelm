# Checkpoint benches

Place the first bench on safe ground at the foot of the sky bridge. A lit lantern tells the player where they will return after a fall.

## Rules for the first version

| Event | Spawn and score |
| --- | --- |
| Fall before the bench | Return to the start with zero coins |
| Touch an unlit bench | Save its spawn marker and the current set of collected coins |
| Fall after activation | Restore the saved coins and put later pickups back in the world |
| Press R or choose Restart | Clear the bench and all coins, then begin at the original spawn |

## Implementation order

1. Add `scenes/checkpoint.tscn` with a player-only area, a safe `Marker2D` and lit/unlit visuals. Align the marker to the knight's feet, accounting for the offset collision shape.
2. Give each coin a stable ID within the level. In `scripts/game_manager.gd`, snapshot a copy of the collected IDs on first activation. Count the full level total before removing saved pickups.
3. Move death timing out of individual kill zones. Have the manager accept one transition from playing to dying or complete. Keep the snapshot in memory across a scene reload and clear it on a fresh run or level change.
4. On respawn, restore normal time, reset velocity and jump timers, and snap the camera to the spawn. Show a brief bench icon beside the counter.

## Play check

Activate with seven coins, collect two more and fall twice. Both retries should begin at seven with the same two coins available. Press R during slow motion and confirm a fresh 0/24 run. Walk through the bench twice and check that its cue plays once.
