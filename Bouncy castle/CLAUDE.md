# Bouncy Castle

A physics-based 2D platformer built with **GameMaker Studio 2** (IDE 2026.1.1.34), written in **GML**. The project file is `Bouncy castle.yyp` (its internal `%Name` is still "BLANK GAME" from the old `BLANK GAME.yyp` — that deletion is a pending git change). Uses the `io.gamemaker.sdfshaders` extension package.

## Repo layout

- `objects/<name>/` — one folder per object: `<name>.yy` (JSON metadata: sprite, physics properties, event list) plus one `.gml` file per event (`Create_0`, `Step_0`, `Alarm_0`, `Mouse_53` = global left mouse pressed, `Draw_64` = draw GUI).
- `rooms/<name>/<name>.yy` — room definitions (levels).
- `sprites/`, `fonts/`, `sounds/` — art (`*_spr`), `score_font`, and `death_snd`.
- No build/test CLI — running the game means opening `Bouncy castle.yyp` in the GameMaker IDE.

## How the game works

- **Player** (`objects/player_obj/`): A/D keys apply physics impulses (`Step_0.gml`). Touching any wall/stair variant sets `tg = true`, which arms a mouse dash: clicking (in `Mouse_53.gml`) launches the player toward the cursor with a 100000-force impulse and resets `tg`.
- **Bouncy vs solid surfaces**: physics is enabled in rooms (gravity Y=100, 0.1 px/m). Static blocks with `physicsRestitution` 0.75 are bouncy (`wall_obj`, `stairs_obj`); 0.0 restitution blocks are not (`wall_2_obj`, `stairs_2_obj`). The player is a dynamic body (density 100).
- **Hazards**: `spike_obj`, `saw_x_obj` (horizontal patrol), `saw_y_obj` (vertical patrol) — saws bounce off invisible `saw_stopper_obj` markers. All kill instantly: play `death_snd`, then `room_restart()`. `Lava_obj` freezes player input (`stop = 1`) and kills via alarm after 1 second.
- **Coins**: `coin_obj` = +1, `Emerald_coin_obj` = +10. Both use GameMaker's built-in global `score` variable.
- **Exit gates**: `gate_obj` / `gate_2_obj` only let the player through when no coins remain in the room; then a 0.5s alarm calls `room_goto_next()`.
- **Gate teleport system**: `gate_spawner_obj` (placed outside the level) records its position into `global.g_x` / `global.g_y`. `controller_obj` is an in-level trigger block: when the player touches it, all `gate_2_obj` instances teleport to that recorded position (`controller_obj/Step_0.gml`). `controller_obj` also draws the "Coins: N" HUD (`Draw_64.gml`).

## Levels

Room order: `Room1` → `Room6` (the real levels), then `level_in_progress` (placeholder) and `test_level_not_to_be_used` (dedicated testing level).

## Conventions & gotchas

- Mixed naming: mostly `snake_case` (`player_obj`), but some PascalCase (`Lava_obj`, `Emerald_coin_obj`, `Torch_obj`). Match the existing name of whatever you're editing.
- Code style: no semicolons, lots of blank lines. Keep it consistent.
- Editing `.gml` files is safe (close the project in the IDE first if it's open). Hand-editing `.yy` / `.yyp` JSON is risky — adding/removing resources requires updating the `resources` list in `Bouncy castle.yyp`; prefer doing that through the GameMaker IDE.
- `.gitignore` excludes `*.resource_order`, `Build/`, and OS junk files.
