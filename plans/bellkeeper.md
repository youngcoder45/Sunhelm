# The Bellkeeper

At the top of the mill, the keeper guards the bell that can relight the valley. Build the encounter after the sword, dash and bench work together.

## One arena, three readable attacks

| Warning | Attack | Safe response |
| --- | --- | --- |
| The keeper raises the clapper overhead | A floor shockwave travels out from the strike | Jump the wave, then land a swing |
| The keeper leans back and scrapes the floor | A charge ends against the opposite wall | Jump over the charge or pogo on the helmet |
| Dust falls under two marked beams | Loose bell fragments fall vertically | Move into the clear lane and wait for the landing |

## First encounter

1. Add `scenes/boss_arena.tscn` with a bench outside, an entrance gate and a camera that keeps both walls visible. Close the gate only after the knight is safely inside.
2. In `scenes/bellkeeper.tscn`, start with six hits to win. Teach the wave and charge separately with a visible recovery after each attack. Introduce falling fragments at half health.
3. Keep one attack active at a time. Start each warning at 0.7 seconds and tune after observing first attempts. Use pose and sound together so the warning survives muted audio.
4. On defeat, cancel hazards, open the exit and ring the bell once. Use the [story banner](future_features.md) for a short closing line after danger has passed.

## Play check

Win once without pogo or healing. Retry after dying during each attack and check for lingering hazards, duplicate music and stuck gates. Confirm the last hit cannot damage the knight after the victory cue.
