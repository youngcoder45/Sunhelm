# Windmill Pass

The sky bridge beacon lights a distant mill. The next level asks the knight to restart its sails and ride a lift to the bell tower.

## Room sequence

| Room | Main route | Optional challenge |
| --- | --- | --- |
| Mill yard | Walk under the first wheel and find the dash pickup | Jump between spokes for a coin |
| Flour loft | Dash over a shallow trough with a walk-back ramp | Chain a pogo and dash to reach a high shelf |
| Sail house | Time a crossing between gusts, then light the bench | Open a ladder back to the yard |
| Bell lift | Strike the brake lever to start the lift | Take the outside platforms to a hidden cache |

## Build order

1. Extract shared HUD, restart and level-loading responsibilities from `scenes/game.tscn`. Keep each level's player spawn, coin list, hazards and exit local. Add a Next Level button alongside Restart at the first exit.
2. Block out `scenes/levels/windmill_pass.tscn` with existing tiles. Prototype a dash on Shift at 320 px/s for 0.15 seconds, once per airtime with a grounded cooldown. Measure the actual distance against walls before sizing the trough.
3. Signal gust direction with moving cloth and drifting flour before wind applies force. Put a sheltered waiting spot before each crossing. Keep the return ladder open through bench retries.
4. Reserve wall jumps for a later optional shaft. Add them only if the shelf needs a second approach after playtesting.

## Play check

Enter from the first exit and verify a fresh counter, normal game speed and a working camera. Miss the first dash, recover on foot, reach the bench and retry the lift. Confirm the main route works without pogo and the shortcut cannot trap a returning player.
