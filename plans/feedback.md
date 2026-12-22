# Sound and feedback

Make important events recognizable even when the player is watching the next landing. Start with the sounds in `assests/sounds/`.

| Event | Sound | Visual cue |
| --- | --- | --- |
| Jump actually begins | `jump.wav` | Small dust burst at the feet |
| Hard landing | Quiet `tap.wav` | Two dust puffs spreading outward |
| Coin collected | Existing `coin.wav` | Brief gold glint at the pickup |
| Bench activated | `power_up.wav` | Lantern lights and stays lit |
| Player hurt | `hurt.wav` | Brief outline and knockback |

## Implementation order

1. Change the music autoload in `scenes/music.tscn` to a non-positional audio player routed to the existing Music bus. Route effects to SFX. Check the mix on the far side of the bridge.
2. Trigger jump audio when the buffer is consumed. For landings, store vertical speed before movement and fire once when returning to the floor after a fast fall.
3. Once sword combat exists, try a 40 ms impact pause and a one-pixel camera kick. Give the level controller ownership of time changes so an impact cannot undo a pause or completion. Respect the shake setting.

## Play check

Mute each bus separately. Try a buffered jump, an unsuccessful midair jump press and a ride on the moving platform. Listen for extra taps or jump sounds. With audio muted and shake off, verify that pickup, damage and bench activation remain distinguishable.
