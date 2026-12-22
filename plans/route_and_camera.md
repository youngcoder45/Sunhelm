# A clear route to the sky bridge

## First play session

Start at the normal spawn in `scenes/game.tscn`. Use only movement and jump. Record where a new player stops, turns back, or has to jump without seeing the landing.

| Section | What to look for | First adjustment to try |
| --- | --- | --- |
| Starting ledge | The starting label overlaps the knight | Replace it with a small directional sign beside the ledge |
| Moving platform | A missed cycle leaves no obvious place to wait | Give the takeoff edge a flat waiting spot and show both ends of the trip |
| Right island | The player walks under the first sky step | Lead into Step1 with a rising coin trail and a distinct grass edge |
| Top of the bridge | The last four platforms overlap at the same height | Join them into a deliberate walkway with a beacon at the far end |

## Camera and HUD

1. Measure the level's visible edges at 4× zoom. Extend the background behind the new climb before setting camera limits so the player never sees an empty strip beyond the map.
2. Try 20 world pixels of horizontal look-ahead after sustained movement. Ease back to center when idle. Leave enough space above the knight to see the next 32-pixel rise.
3. Check the actual game window over snow and blue sky. Confirm the dark HUD panel contains the full hint and a two-digit score. Open the level in the editor separately and check that the overlay stays hidden.

## Ready when

- Finish from spawn without teleporting, including the approach to Step1. Repeat after missing the moving platform once.
- Complete a separate collection run. Account for all 24 coins, including the upper ice route, and confirm the exit also accepts a partial score.
- Check the HUD, exit marker and restart button at 1152×648 and in a smaller window. Record any remaining obstruction with a screenshot and location.
