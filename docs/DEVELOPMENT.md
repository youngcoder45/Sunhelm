# Development notes

## Current game loop

The current level combines platform traversal, a single jump action, 24 animated coins that increment the score, and slimes that patrol between raycast collision points. The right side now has a sky bridge leading to the exit. A screen HUD shows the coin count; the exit area opens a completion panel with restart. Contact with a kill zone disables the player's collision shape, slows the game briefly, then reloads the current scene. Music is loaded through the `Music` autoload.

## Feature ideas

These ideas fit the current code and scene structure:

1. **Checkpoint and respawn:** save progress during the expanded climb so a late fall does not reset the entire level.
2. **Lives and damage feedback:** replace instant restart on enemy contact with hearts, a short invulnerability window, and a clear game-over screen.
3. **Story and menus:** add a compact story banner, a main screen, and settings as described in [`plans/future_features.md`](../plans/future_features.md).
4. **More levels:** split the large main scene into authored level scenes and add a transition/level selector.
5. **Power-ups:** use the existing fruit and power-up sound assets for temporary abilities such as a higher jump or speed boost.
6. **Enemy variety:** use the second slime sprite and add distinct movement or attack patterns.
7. **Better score HUD:** show a live coin count, total coins in the level, and a restart prompt after death.
8. **Polish and accessibility:** add pause/restart controls, volume settings, remappable actions, and sound/visual feedback for damage and pickups.

Start with a visual play check of the bridge, then a checkpoint and improved damage feedback. See [`plans/future_features.md`](../plans/future_features.md) for the later story and menu sequence.

## Graphify (optional code map)

Graphify is an optional developer tool for building a searchable graph of source-code relationships. It is not needed to import or run the game. This repository does not currently include a Graphify configuration or generated graph, so install and configure the Graphify tool you intend to use according to its own current documentation. Then point its source scan at this repository, focusing on `scripts/` and optionally scene resource references. Keep generated output in `.graphify/` or `graphify-out/`; those paths are ignored by `.gitignore`.

No Graphify executable or project-local setup was available during this repository inspection, so no generated graph is checked in. If Graphify supports GDScript or Godot scenes in your version, confirm the detected file types before relying on its results; otherwise use it for GDScript text relationships only.

## Godot editor integration

This repository does not define a Godot MCP server or editor connector. You can still use the installed Godot editor to inspect and run the game. For an MCP workflow, install a Godot MCP server/bridge that explicitly supports your Godot version, then register its launch command in the MCP client you use (for example, the client's MCP server settings). The exact command and settings format depend on the chosen bridge and client; there is no project-specific connector configuration to copy from this repository. Grant it access only to this project and verify the bridge can read the project before enabling scene edits or remote actions.

## Useful local commands

With Godot on `PATH`, run the main project in the editor:

```sh
godot --path .
```

Run without opening a window:

```sh
godot --headless --path . --editor --quit
```

The headless editor command can perform/import project resources, but it does not replace an in-game visual or gameplay check.
