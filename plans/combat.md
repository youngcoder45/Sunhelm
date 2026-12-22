# Sword strikes and pogo jumps

Build a short practice lane beside the main route. Put a green slime on flat ground and a spring target below an optional coin ledge. Leave a safe way back down.

## First playable swing

1. Propose J for `attack` and S or Down for `aim_down`. Add the actions to `project.godot`, the controls guide and the remapping screen when available.
2. In `scenes/player.tscn`, anchor a reusable `attack_hitbox.tscn` to the visible sword hand. Mirror the hitbox with facing. Try 60 ms of wind-up, 90 ms of contact and 150 ms of recovery. Track targets already struck during this swing.
3. Replace the slime's lethal contact zone with separate damage and hurt areas. Keep pits lethal. Start with one hit to defeat a green slime and three hearts for the player. Give the knight 0.8 seconds of immunity after taking a hit.
4. Move patrol logic into physics updates and check the floor ahead. Resolve a successful sword hit before contact damage on the same tick so a clean strike feels fair.

## Turn the strike into a jump

While airborne, Down plus attack aims below the feet. On a confirmed hit, apply an upward impulse of 260 px/s once per swing. Keep it independent of jump release and clear buffered jumps. Give the practice target a distinct spring animation.

Only after the first lane feels reliable, try a purple slime that crouches before leaping. Let three successful strikes earn one stationary heal. Cancel healing on damage and spend the charge only when a heart is restored.

## Play check

Swing through a target in both directions, miss a downward strike, then bounce onto the coin ledge. Check that a miss gives no lift, one hit gives one bounce, and sustained overlap costs one heart per immunity window. Finish the original route without swinging.
