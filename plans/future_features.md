# Future presentation and menu plan

These are planned features. The current priority is to confirm the extended level's visual layout and movement feel in the Godot editor before adding new screens.

## Story shown above gameplay

Use short story beats displayed in a top-center banner, above the play area. Keep the coin HUD at the top left. The banner needs a dark background, high-contrast text, and a maximum of two short lines so it does not hide jumps or enemies. On a narrow window, place it below the HUD.

Proposed premise: the Sunhelm has gone dark, and the knight climbs toward a beacon while gathering lost sparks. Treat the wording as draft story text until the game's theme is settled.

Implementation steps:

1. Add `scenes/story_banner.tscn` and a small script that queues text, shows it for a configurable time, and allows a skip/advance input.
2. Add trigger areas at safe locations: the opening, the beginning of the sky bridge, and the exit approach. Pause movement or place triggers where reading cannot cause a death.
3. Store story beats as data rather than hard-coded text in the level scene, so later levels can reuse the banner.
4. Add a setting to reduce or disable automatic story pauses while keeping the text available from a journal or replay menu.

Done when each beat appears once at its trigger, can be read without obscuring hazards, and can be skipped with both keyboard and controller input.

## Main screen before the game

Add `scenes/main_menu.tscn` as the project entry scene with **Play**, **Settings**, and **Quit**. Use existing pixel fonts and a small animated knight or level backdrop. Move the current level to a named level scene only when the menu flow is ready, and ensure **Play** loads it with score and time scale reset.

Done when a fresh launch opens the menu, keyboard/controller focus is visible, Play starts the level, and returning from settings restores menu focus.

## Settings screen

Add `scenes/settings_menu.tscn`, reachable from the main screen and pause menu. Start with Music and SFX volume controls using the existing audio buses, fullscreen/windowed mode, and a screen shake toggle. Save choices in `user://settings.cfg` and restore them at startup. Add control remapping after the core input actions settle.

Done when settings persist across launches, can be changed without a mouse, and the screen shake toggle affects all future camera effects.

## Recommended order

1. Visual play check and level balance, then checkpoint/respawn.
2. Main menu and pause flow.
3. Settings and saved preferences.
4. Story banner and final story text.
