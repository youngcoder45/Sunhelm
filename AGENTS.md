# Agent instructions

## Project context

- This is a Godot 4.7 2D platformer. Open the repository root `project.godot` in Godot.
- The main scene is `scenes/game.tscn`. Reusable objects live in `scenes/`; their GDScript lives in `scripts/`.
- Asset paths use the existing directory name `assests/`. Do not rename it without updating every reference.
- Preserve source art, audio, font files, `.import` metadata, and the asset credit file. Do not replace or remove credits when adding assets.

## Editing scenes and scripts

- Keep node paths, signal connections, input action names, and scene resource references in sync when editing a scene or its script.
- Use Godot's existing `jump`, `move_left`, and `move_right` input actions, or document any new actions and their defaults.
- Keep gameplay changes compatible with the current pixel-art scale and collision setup.
- Treat `.godot/` as generated cache. Do not commit its contents.

## Commit cadence

- **Commit after each significant change.** In game code files (`.gd`, `.tscn`, and gameplay-related project configuration), make a commit whenever a change adds or removes about 20 lines. Do not accumulate multiple such chunks into one commit.
- Commit immediately after adding a new sprite, sound, music track, font, scene, or other game asset/content item, together with its required imports, scene references, and credits.
- Also commit a complete, reviewable feature or fix as its own commit, even if it is under 20 lines. Documentation-only edits can be grouped into a coherent documentation commit.
- Before committing, inspect the diff and make sure unrelated user changes are not included. Use a specific commit message describing the change.

## Verification

- For gameplay or scene changes, run the project with Godot when available and check the relevant scene or behavior.
- Do not claim a change was tested unless the relevant command or in-editor check was actually performed.
- Update `README.md` or `docs/DEVELOPMENT.md` when player-facing controls, features, setup, or known limitations change.

## Graphify

- Graphify is installed locally. Its first run was `graphify extract . --code-only --no-cluster`, which wrote `graphify-out/graph.json`.
- That run produced **0 nodes and 0 edges** because this Graphify version does not classify Godot `.gd` or `.tscn` files. Do not treat its graph as coverage of this game or use an empty query result as evidence that code is absent.
- Once Graphify supports GDScript and Godot scenes, rerun extraction and use `graphify query "question" --budget 2000` for focused context before opening large files. Until then, use `rg` and Godot MCP project tools for code and scene relationships.
- Keep `graphify-out/` generated and ignored by Git.
