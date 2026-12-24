# Sunhelm

Sunhelm is a small 2D pixel-art platformer made with Godot 4.7. Guide the knight across platforms, collect coins, and avoid patrolling slimes. Climb the sky bridge at the right side of the level and reach its exit, or restart after hitting a hazard or falling into the kill zone.

## Screenshots

**Starting area**

![The knight at the starting point above a slime and the first coins](Screenshots/Main_Page.png)

**Platform crossing**

![The knight on a floating platform between two coin-lined ledges](Screenshots/game_play1.png)

**Later level area**

![The knight beside a cluster of coins and a purple mushroom](Screenshots/game_play2.png)

**Slime encounter**

![The knight approaching two slimes on an icy section of the level](Screenshots/Monster_fight.png)

**Level Completion**

![Exit Door](Screenshots/LevelComplete.png)

## Play

1. Install [Godot 4.7](https://godotengine.org/download/) or a compatible later Godot 4 release.
2. Clone this repository and import the project by opening the root `project.godot` file in Godot.
3. Press **F6** to run the current scene or **F5** to run the project.

Controls:

- **A / Left Arrow**: move left
- **D / Right Arrow**: move right
- **W / Space**: jump
- **R**: restart the level

## Project layout

```text
assests/     Sprites, sound effects, music, fonts, and asset credits
scenes/      Godot scenes for the level and reusable game objects
scripts/     GDScript for the player, enemies, pickups, and score
project.godot
```

The spelling `assests/` is part of the existing resource paths. Keep it as-is unless you update all scene and import references together.

## Main pieces

- `scenes/game.tscn` is the main level, selected in `project.godot`.
- `scenes/player.tscn` and `scripts/player.gd` implement movement and animations.
- `scenes/slime.tscn` and `scripts/slime.gd` implement a simple patrol enemy.
- `scenes/coin.tscn` awards points and plays a pickup animation and sound.
- `scenes/hud.tscn` keeps the coin count and control hint visible on screen.
- `scenes/level_exit.tscn` opens the completion panel when the knight reaches the exit.
- `scenes/killzone.tscn` slows time briefly, then reloads the level.
- `scenes/music.tscn` is registered as the `Music` autoload.

## Development

Godot imports source assets into the local `.godot/` directory. That cache is generated on each machine and is ignored by Git; source assets and their `.import` metadata remain in the repository. See [AGENTS.md](AGENTS.md) for project conventions and commit cadence. See [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) for improvement ideas and optional Graphify setup.

## Asset credits

The included asset pack credits and license notes are in [`assests/LICENSE & CREDITS.txt`](<assests/LICENSE & CREDITS.txt>). The file states that the pack assets are CC0 and lists the original sprite, sound, music, and font creators. Keep those credits with the assets.

## License

The project code and documentation are available under the [MIT License](LICENSE). Bundled third-party assets retain the licensing and attribution stated in the asset credits file above.
