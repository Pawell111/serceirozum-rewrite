# Serce i Rozum — pygame-ce port (Windows 10/11)

A faithful Python 3.11+ / [pygame-ce](https://pyga.me) port of the 2011
Polish Android game **Serce i Rozum** ("Heart and Mind"), rebuilt from the
apktool decompilation that ships in this repository (`serceirozum_decomp/`).
Single-player, fully offline, everything (level select, saving, ranking)
local — per the port decisions: all content unlocked locally, simple local
nickname, local saves/scores.

## Quick start

```bat
:: from the repository root (Windows; same commands on Linux/macOS)
py -3 -m pip install -r src\requirements.txt
py -3 src\main.py
```

On first launch the game derives its asset tree (`src/assets/`,
`src/data/`) from `serceirozum_decomp/` automatically (a few seconds, one
time only; see `src/prepare_assets.py`). After that the game starts
instantly. Saves land in `src/saves/data.json`.

## Controls

| Input | Action |
|---|---|
| Mouse click / drag | touch equivalent (menus, joystick, buttons) |
| Arrow keys / WASD | move (same action codes as the on-screen joystick) |
| Enter / Space / E | "enter" action |
| Left Ctrl / F | fire (Serce: bow, Rozum: pick up / put down) |
| Esc | BACK key: pause while playing, menu when paused |
| Window resize | letterboxed 800x480 logical canvas (original coordinates) |

The on-screen joystick and fire/enter buttons work with the mouse exactly
like the original touch UI.

## What is ported

Everything that makes the game a game, 1:1 from the smali:

- the whole engine: 40 FPS variable-timestep loop (`MainThread`), deferred
  state switches (`GameManager.changeStat`), touch routing, camera, white
  frame clear;
- `TiledMap` + binary `.MAP` parser, tile/mask layers, 29px tiles
  (`SIZE_VIEW_VAL = 29`), `speedFactor = 1.0`;
- the full entity set via `BonusFactory`: both heroes (Serce with bow and
  swimming, Rozum with shield, diving and big-box carrying), enemies
  (snail, eye, robot, bird), platforms, levers, computers, keys and locks,
  doors, sponges, trampolines, launchers, matches, collectibles, keypad,
  level exits, water, ladders, event wiring;
- collision system with `PRECISION = 10` subdivision and the original
  int/float arithmetic;
- all in-canvas screens: main menu, loader, HUD (time, heads, pause),
  pause / game-over / win overlays with the original button geometry;
- all Activity screens rebuilt as in-canvas screens with the original
  layouts and Polish texts: level grid, options (music track / music /
  sfx / dialogs), nickname, local ranking, save-score, about;
- audio: all 85 WAVs through per-role channels mirroring `Sfx` players
  (music loops at volume 0.25, one-shot effect channels, ...);
- saves: identical keys and **string** values (`sfxon`, `musicon`,
  `musicid`, `dialon`, `zapiss`, `nick`/`login`, `setsetset`,
  `levels`, `status<levelId>`) in one JSON file.

Removed cleanly (dead server / ads): `engine/net/*`, SmartAdServer
interstitials and banners, the Facebook share button, `KupActivty` paid
flow, `RejestrationActivty` (never in the manifest), `MenuManager`,
`TouchPanelZagraj`, `TouchPanelOpcjeZapisu`, `TouchPanelManagerPopap`
(all verified unreferenced in the smali — dead code).

Every module header names the smali class/method it ports; the analysis
docs in `src/docs/` trace every claim back to the decompilation.

## Layout

```
src/
  main.py               entry point (bootstraps assets, then runs)
  prepare_assets.py     one-time asset derivation from serceirozum_decomp/
  requirements.txt      pygame-ce
  game/
    main_loop.py        MainGamePanel + MainThread + StartActivty (App)
    game_manager.py     GameManager (state machine core)
    tiled_map.py        AbstractMap + TiledMap
    load_map.py         LoadMAP (.MAP binary parser)
    level_def.py        LevelDef / SpriteDef / Texts / End / Levels
    static_ids.py       StaticIDMap (verbatim id constants)
    images.py           MyBitmap / ImageCache / LoadMapBitmap
    animation.py        Animation
    sprite.py           Sprite / Tiled
    collision.py        SpriteColision + SpriteColisionAction
    pad.py              on-screen joystick (Pad)
    sfx.py              Sfx (pygame.mixer)
    save.py             DataStatic save/load (local JSON)
    data_static.py      DataStatic constants
    panel_images.py     UI bitmap access by R.drawable id
    sprites/            player_base, serce, rozum, boxes, enemies, bonus,
                        factory (BonusFactory), math_tool
    ui/                 panel widgets + screens (port of engine/touchpanel
                        and the Android Activities)
  data/                 level JSONs, sprite_def, generated tables (derived)
  assets/               img/ (game art), img/ui/ (hdpi UI), audio/ (wav)
  docs/                engine analysis + state map + port notes
  tests/                smoke + integration tests (headless)
```

`src/data/` and `src/assets/` are generated on first run from
`serceirozum_decomp/` and are not committed.

## Tests

```bat
py -3 src\tests\test_sprites_smoke.py
py -3 src\tests\test_game_integration.py
```

The integration test boots the real game headlessly, walks
menu -> nick -> level grid -> gameplay -> pause -> game-over -> win ->
next level, and loads/updates/draws every bundled level (and verifies the
faithful offline behavior for the server-gated ones).

## Fidelity notes

See `src/docs/03_port_notes.md` for the complete list of port decisions,
known quirks kept on purpose, and the Java-field/method name collisions
resolved during the port.
