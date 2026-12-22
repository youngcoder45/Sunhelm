# Changelog

The latest **up to 10 commits** are listed newest first. “Expected to work” describes what the committed files provide; “Verification” says what was actually checked. `This commit` is resolved to its short hash in the next commit because a commit cannot contain its own hash.

## This commit — Show the HUD only in play mode

- Changed: Moved HUD visibility control to a tool script that hides it while editing and shows it as the game scene enters the tree.
- Expected to work: The editor map stays unobstructed and the compact dark-backed HUD renders during play.
- Verification: Godot 4.7.1 imported the editor tool script without errors. A runtime check found the HUD and its coin label visible in the scene tree, with coin, completion, and restart checks passing. This Godot movie capture omits CanvasLayer output even for a minimal red rectangle, so on-screen HUD placement still needs a user/editor check.

## 64d4cc9 — Widen the new bridge steps

- Changed: Added a 64-pixel grass platform scene and used it for all nine sky-bridge steps.
- Expected to work: The climb gives the knight wider landing space without changing the original moving platform prefab.
- Verification: Godot 4.7.1 imported the scene, and a scripted headless playthrough climbed the steps and triggered the exit. Visual layout remains unverified; existing object/resource exit warnings remained.

## 018ad38 — Place the exit at the end of the bridge

- Changed: Moved the level exit to the last sky platform and removed the old end labels, which appeared before the route was complete.
- Expected to work: The knight reaches the completion trigger after the new climb instead of in midair above the old map.
- Verification: Godot 4.7.1 completed a 120-frame headless run and a targeted overlap check opened the relocated exit panel. A simulated jump from Step1 landed on Step2. Full bridge traversal and visual placement remain unverified; existing object/resource exit warnings remained.

## 03bff58 — Build a climb toward the exit

- Changed: Added a reusable nine-platform sky bridge from the right-hand terrain toward a new high section.
- Expected to work: The knight can begin climbing upward from the right side of the existing map. The exit is moved to the end of the route in the next commit.
- Verification: Godot 4.7.1 imported the bridge and completed a 120-frame headless run without scene/script errors; existing object/resource exit warnings remained. Jump reach needs a play check.

## 36a822e — Keep the HUD readable and out of the editor view

- Changed: Hid the saved HUD canvas in the editor, showed it at runtime, reduced text sizes, and added a dark backing with higher-contrast colors.
- Expected to work: The editor level view is unobstructed while the game shows a compact coin and controls panel over light terrain.
- Verification: Godot 4.7.1 completed a 120-frame headless run without script errors. Runtime layout still needs a visual check; existing object/resource exit warnings remained.

## cdc1036 — Add variable jump height and faster falling

- Changed: Cut upward velocity when jump is released, increased falling gravity to 1.45×, and capped fall speed at 480 px/s.
- Expected to work: Short presses produce lower jumps and descent is quicker without raising the initial jump speed.
- Verification: Godot 4.7.1 completed a 120-frame headless run outside the sandbox without script errors; existing object/resource exit warnings remained. Jump arcs and level reach need an in-editor play check.

## a1a4a1c — Buffer and forgive jumps

- Changed: Added 0.10-second coyote time and jump buffering to the player.
- Expected to work: Jump input just after leaving a ledge or just before landing still produces one jump.
- Verification: Godot 4.7.1 completed a 120-frame headless run outside the sandbox without script errors; existing object/resource exit warnings remained. Timing and feel need an in-editor play check.

## 52dd2e0 — Smooth horizontal movement

- Changed: Added separate ground/air acceleration and braking to the player while keeping the 130 px/s top speed.
- Expected to work: The knight ramps into movement and stops with frame-rate-independent braking, with reduced air control.
- Verification: Godot 4.7.1 completed a 120-frame headless run outside the sandbox without script errors; existing object/resource exit warnings remained. Feel and gap reach need an in-editor play check.

## 2d03db3 — Add a level exit

- Changed: Added a reusable exit area near the end labels and connected player entry to the completion panel. Updated player and development docs.
- Expected to work: Reaching the exit stops the level, shows collected/total coins, and offers restart.
- Verification: Godot 4.7.1 imported the scene and completed a 120-frame headless run. A later targeted headless overlap check opened the completion panel; a second check confirmed a coin scored once and restart reset the HUD and time scale. Visual gameplay remains unverified. Existing object/resource exit warnings remained.

## deace6a — Add level completion display

- Changed: Added a completion panel with coin total and restart button, plus a guarded completion method in the level manager.
- Expected to work: Calling `complete_level()` once pauses game time, shows the result, and offers a restart that restores normal time. The exit trigger is added in the next commit.
- Verification: Godot 4.7.1 completed a 120-frame headless run outside the sandbox without script errors; existing object/resource exit warnings remained. Completion interaction needs an in-editor play check.
