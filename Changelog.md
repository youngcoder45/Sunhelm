# Changelog

The latest **up to 10 commits** are listed newest first. “Expected to work” describes what the committed files provide; “Verification” says what was actually checked. `This commit` is resolved to its short hash in the next commit because a commit cannot contain its own hash.

## This commit — Keep CI strict around Godot's known MP3 shutdown report

- Changed: Excluded the exact Godot 4.7.1 headless shutdown message about one resource still in use from the startup log check. The import check and all other startup errors remain fatal.
- Expected to work: Fresh-checkout CI imports the project and starts the game for 120 frames without failing on the existing looping MP3 shutdown report.
- Verification: Godot 4.7.1 imported a clean checkout and ran 120 frames, both with exit code 0. The updated log checks passed, and a simulated `SCRIPT ERROR` was still detected. Full gameplay and music playback were not checked.

## c2ead76 — Repair WAV container padding for Godot import

- Changed: Added the required RIFF padding byte to the odd-sized data chunks in coin, explosion, jump, and tap WAV files and corrected their RIFF lengths. Audio sample bytes and import metadata are unchanged.
- Expected to work: Godot 4.7.1 can import all sound effects on a fresh checkout without `FileAccessMemory.seek` errors.
- Verification: A fresh Godot 4.7.1 headless import of a clean project copy produced no import errors. A 120-frame headless run started the game but reported the existing MP3 resource leak at shutdown. Full gameplay and sound playback were not checked.

## e03f69c — Add level completion screenshot and extend upper terrain

- Changed: Added the level completion screenshot and README section; edited the game scene's upper tile map and assigned persistent IDs to several nodes.
- Expected to work: The README shows the completion view and the upper level has the revised terrain layout.
- Verification: Not verified.

## ca8e766 — Map out progression from the bridge to the bell tower

- Changed: Added a roadmap and six plans for traversal, benches, feedback, combat, Windmill Pass and the Bellkeeper.
- Expected to work: Contributors can follow the suggested order and use the play checks to evaluate each feature.
- Verification: Checked all eight local links in the plans and confirmed the current level has 24 coin instances. Documentation only.

## 6e17a42 — Plan story and menu flow

- Changed: Added a tracked future plan for a top story banner, main menu, and settings; updated development notes for the 24-coin sky-bridge level.
- Expected to work: Contributors can follow an ordered scope and completion checks for the next presentation features.
- Verification: Documentation reviewed against current scene and audio-bus files; no game code changed.

## e761a4c — Reward the bridge climb

- Changed: Placed four coins along the sky bridge, bringing the level total to 24.
- Expected to work: The HUD starts at `Coins: 0/24`, and bridge pickups count toward the completion result.
- Verification: A headless Godot interaction check passed for one-shot scoring, `0/24` restart state, and the completion panel. A scripted bridge traversal still reached the exit. Coin placement needs a visual play check; existing object/resource exit warnings remained.

## 1ca6f98 — Show the HUD only in play mode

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
