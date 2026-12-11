# Serce i Rozum — Screen/State Map & Class Catalog (Stage a)

Companion to `01_engine_analysis.md`. All transitions verified against smali.

---

## 1. Two UI layers

The original mixes **two kinds of screens**:

- **In-canvas panels** (`engine/touchpanel/TouchPanel` subclasses) drawn by the game loop inside `StartActivty`'s `MainGamePanel`. Managed by `GameManager` via two references:
  - `tmp` — the *overlay* panel (menu / pause / game over / win / popup / event panel). Drawn on top; when non-null it receives all touch input first.
  - `tmgame` — the *in-game HUD* (`TouchPanelManager`), only active while unpaused.
- **Native Android Activities** (level grid, options, ranking, about, save score, buy) shown on top of the canvas, returning results via `setResult` codes.

The port replaces Activities with in-canvas screens that reproduce layout/logic 1:1; the `tmp`/`tmgame` structure is kept as-is in Python.

---

## 2. State diagram

```mermaid
stateDiagram-v2
    [*] --> CanvasMenu : app start (StartActivty hosts MainGamePanel)

    state "Canvas: TouchPanelMenu (main menu)" as CanvasMenu
    state "Canvas: LOADING (TouchPanelLoader + loading thread)" as Loading
    state "Canvas: GAMEPLAY (TiledMap + TouchPanelManager HUD + Pad)" as Game
    state "Canvas: PAUSE (TouchPanelManagerPause overlay)" as Pause
    state "Canvas: GAME OVER (TouchPanelManagerGameOver)" as GameOver
    state "Canvas: WIN (TouchPanelManagerWin)" as Win
    state "Canvas: POPUP / EVENT (TouchPanelManagerPopap / eventPanel)" as Popup

    CanvasMenu --> Loading : "zagraj" button → (no nick? MenuActivty : ZacznijActivty) → level picked → eventStartGame=N
    Loading --> Game : map parsed, Pad created, currentMap set (startMap)
    Game --> Pause : HUD pause button (TouchPanelManager$3 → gm.pause)
    Pause --> Game : "wroc do gry" → repause(null) + pause=false (TouchPanelManagerPause$4)
    Pause --> Loading : "od nowa" → goToRestartGame (changeStat → restartGame)
    Pause --> CanvasMenu : "menu" → goToMainMenu (changeStat → mainMenu; also opens level grid over menu)
    Game --> GameOver : player death → goToGameOver (changeStat → gameOver)
    GameOver --> Loading : "jeszcze raz" → goToRestartGame (TouchPanelManagerGameOver$3)
    GameOver --> CanvasMenu : "menu" (TouchPanelManagerGameOver$1)
    Game --> Win : level end conditions → goToWin (changeStat → win)
    Win --> Loading : "jeszcze raz" → goToRestartGame (TouchPanelManagerWin$3)
    Win --> Loading : "dalej" → goToNextLevel (TouchPanelManagerWin$4 → level+1 → loadMap)
    Win --> CanvasMenu : "menu" (TouchPanelManagerWin$1)
    Win --> SaveScore : "zapisz wynik" → ZapiszWynikActivty (network, stub in port)
    Game --> Popup : in-level events / tutorial texts (tmp = TouchPanelManagerPopap)
    Popup --> Game : event panel closes (tmp.eventPanel swap in GameManager.update)
```

Notes (exact quirks worth preserving):

- **"MENU" from pause/gameover/win does NOT return to the plain main menu**: `GameManager.mainMenu()` builds `TouchPanelMenu` into `tmp` and *immediately* `startActivityForResult(ZacznijActivty)` — i.e. you land on the level grid with the menu behind it. (`GameManager.smali` lines 646–671)
- **Level start is asynchronous**: picking a level only sets `StaticIDMap.eventStartGame`; `GameManager.update` (the branch that runs while `pause || reloading`) copies it into `MainGamePanel.levelGlobal` (only when `panel.draw == true`) and calls `loadMap()`, which flips `loading=true`, spawns the load thread and shows `TouchPanelLoader`.
- **`changeStat` transitions are deferred** — button handlers only set flags (`mainMenu/restart/nextLevel/gameover/win` + `changeStat=true`); the actual switch happens in `dofinally()` after that frame's render, then `MainThread.resetTime = true` zeroes the next `dt`.
- **`restartGame()`** rebuilds `TiledMap` for the current level, reloads, recreates `Pad` + HUD; `nextLevel()` clears the map, sets `levelGlobal = level+1` and re-enters `loadMap()`.
- **Activity-side flow** (ZacznijActivty level grid): free level click → `setResult(position + 100)` → `StartActivty.onActivityResult`: `eventStartGame = code - 100`, `platny = false`. Codes > 199 set `platny = true` (paid path, `KupActivty`). Result 2 (after buy screen) re-opens the level grid.
- **In-canvas "zagraj"** (`TouchPanelMenu$5`): if no nick saved → `MenuActivty` (login); else → `ZacznijActivty` (level grid). Also branches to `MenuActivty` after registration events.
- **Options** (`OpcjeActivty`) edits exactly these saved keys: `sfxon`, `musicon`, `musicid`, `dialon`, `zapiss` (save-score dialog option), plus nick handling — all local, fully portable.
- **`ZapiszWynikActivty`** (save score) and **`RankingActivty`** (leaderboard) are network features on the dead `atomclick.co` backend; they also honor the local `zapiss` (auto-save) setting.

---

## 3. Class catalog & responsibilities (all 185 game classes)

### engine/game — Activities & app shell
| Class | Responsibility |
|---|---|
| `StartActivty` | Launcher Activity; hosts `MainGamePanel`; writes first-run settings; ad banner (skip); `onActivityResult` decodes level codes into `StaticIDMap.eventStartGame` |
| `MainGamePanel` | The `SurfaceView`; owns `GameManager`, `MainThread`, loading thread; touch/key routing; `update/render/dofinally` pass-through |
| `MainThread` | Game loop thread; 40 FPS cap, variable `dt`, `resetTime` |
| `MenuActivty` | Login/registration screen (nick), pre-level-select gate |
| `ZacznijActivty` | Level grid (list of levels from `assets/levels` + saved results); starts level or buy flow |
| `OpcjeActivty` | Options screen (sfx/music/music track/dialogs/auto-save) |
| `RankingActivty` | Online high scores (network → stub/local in port) |
| `OgrzeActivty` | "About the game" text screen |
| `ZapiszWynikActivty` | Save-score dialog (network → local in port) |
| `KupActivty` | Buy-levels screen (paid packs; stub in port) |
| `RejestrationActivty` | Dead code (not in manifest) — not ported |
| `ListActivity`, `LevelsAdapter`, `RootAdapter` | Shared Android list/adapter plumbing for the screens above |
| `R`, `R$*`, `BuildConfig` | Generated resource ids — replaced by the asset loader in the port |

### engine/game/logic — the state machine core
| Class | Responsibility |
|---|---|
| `Manager` | Abstract base: `draw`, `handleActionDown/Move/Up`, `update`, listeners |
| `GameManager` | **The heart**: state flags (`pause`, `reloading`, `changeStat`, ...), `tmp`/`tmgame` panels, `Pad`, `currentMap`, deferred `changeStat()` transitions, level init/start/restart/next, music start, touch routing, save I/O (`loadJSON`), toasts |
| `GameManager$1` | `DialogApp` listener (in-game dialog buttons) |
| `Levels` / `Levels$Level` | Parse `assets/levels` catalog; per-level state (score `wynik`, locked/free, unlock-by-date) |
| `Loading` | Small loading painter (r/g/b paint) |
| `MenuView`, `SplashView` | Empty placeholder classes (no logic) |

### engine/touchpanel — every in-canvas screen & widget
| Class | Responsibility |
|---|---|
| `TouchPanel` | Base panel: element list, `touchPress/touch/touchUp`, `draw`, `eventPanel` chaining |
| `TouchPanelElement` / `ArrayElements` / `ImageElemet` / `TextElement` / `MessageElemet` / `TouchLoading` | Panel widgets: image, text, message bubble, loading spinner |
| `ButtonEngine` | Base button (image pair, pressed state, `reactionUp` hook) |
| `ButtonTouch` / `ButtonStartGame` / `ButtonPlayer` | Specialized buttons (generic toggle; start level; **switch Serce/Rozum** in HUD) |
| `TouchPanelMenu` (+$1..$5) | Main menu: logo, hero art, buttons **ranking / o_grze / opcje / facebook / zagraj** |
| `TouchPanelZagraj` | "Play" panel (level intro / choose) |
| `TouchPanelManager` (+$1..$3) | In-game HUD: top bar, time, lives/HP, collectibles, player-switch heads (`serce_glowa`/`rozum_glowa`), pause button |
| `TouchPanelManagerPause` (+$1..$4) | Pause overlay: **menu / wroc do gry (resume) / od nowa (restart)** (+options entry) |
| `TouchPanelManagerGameOver` (+$1..$3) | Game over overlay: **menu / jeszcze raz (retry)** |
| `TouchPanelManagerWin` (+$1..$4) | Win overlay: **menu / jeszcze raz / dalej (next level)**, score display, save-score launch |
| `TouchPanelManagerPopap` (+$1..$2) | Popup/event panel (tutorial texts, messages) |
| `TouchPanelOpcjeZapisu` | In-game "save options" panel (auto-save question) |
| `TouchPanelLoader` | Loading screen with progress |

### engine/touchpanel — the joystick
| Class | Responsibility |
|---|---|
| `Pad` | On-screen joystick (8 directions, angle thresholds in degrees `DEG_*`), fire & enter buttons, `touchingPad(x,y) → action code`, `resetJoy`, `meDraw` |

### engine/map — world
| Class | Responsibility |
|---|---|
| `AbstractMap` | Base map: load/clear/update/draw contract, `IMapDelegate` callbacks |
| `TiledMap` | **Gameplay world**: tile grid, `spritesVector`/`spritesVectorErasable`, `TimeMap`, camera centering (`centerScreenToPlayer*`), `startMapYTouch`, `touchAction`, sorting, constants (`PRECISION=10`, `MAX_HP=100`, `MAX_LIFES=6`) |
| `LoadMAP` | Binary `.MAP` parser (header w/h + layers → masks/tileds) |
| `IBackground`, `IMapDelegate` | Interfaces (background draw; map→manager events: win/gameOver/pause/...) |

### engine/sprite — entity system
| Class | Responsibility |
|---|---|
| `Sprite` | Base entity: position/size (float px), animation, update(dt, index), draw, collisions hooks |
| `Animation` | Frame strip playback (countFrameW/H from `sprite_def`) |
| `Tiled` | Static tile entity (floor, lader, water, ...) |
| `SpriteColision` | Collision detection (`PRECISION` subdivision, direction cases) |
| `SpriteColisionAction` | Collision response dispatch |
| `sprite/match/MathTool` | Angle/direction math helpers for movement |

### engine/sprite/player
| Class | Responsibility |
|---|---|
| `Player` | Abstract player: speeds (`MOVE_SPEED`, `WALK_SPEED`, `JUMP`, `JUMPW`, `JUMPBOX`, `LADER_SPEED`, `LADER_MOVE_SPEED` as `Integer` per instance), box carrying, keys, collision handlers (box, platform, robot, czajnik, zaczep, krata, end-map, jajo, power-jump, amortization), `changeLife`, `random(I)` |
| `Serce` | Heart hero: fire (bow), swimming, animations; `actionFire/actionEnter/actionLeft/...` state machine |
| `Rozum` | Mind hero: shield, diving, pushing big boxes, number puzzle interaction |
| `BoxSprite` / `BoxBigSprite` / `ZbieraneSprite` | Pushable small box; big box (Rozum only); collectible |

### engine/sprite/enemy
| Class | Responsibility |
|---|---|
| `EnemySprite` | Base enemy |
| `BirdSprite` (PTAK), `OkoSprite` (OKO — the "eye" that shows distant map parts), `RobotSprite` (ROBOT — pushes player), `SlimakSprite` (snail), `SluzSprite` (slime), `EnemyMatrixSprite` | Enemies & hazards |

### engine/sprite/bonus — interactive objects (all `*Sprite` named by Polish words)
`ButtonSprite` (colored buttons), `DrzwiSprite` (doors), `EndSprite`/`EndMapSprite` (level exits incl. themed exits: TV, phone, piggy bank, live box), `Event`/`EventSprite`/`EventColisionSprite`/`EventForEnd`/`EventForEnd1`/`EventForPlatform` (event wiring for levers/ends/platforms), `FireSprite` (fire hazard), `GabkaSprite` (sponge), `ImageSprite` (decor), `JajoSprite` (egg projectile/collect), `KeySprite` (keys/locks), `NumberSprite` (keypad numbers), `PlatformSprite` (moving platforms, chains), `TrampolinaSprite` (trampoline), `WykalaczkaSprite` (matchstick), `WyrzutniaSprite` (launcher/cannon), `ZaczepLineSprite` (grappling hook line)

### engine/factories
| Class | Responsibility |
|---|---|
| `AbstractFactory` | Factory base |
| `BonusFactory` | **The** sprite spawner: maps mask ids → sprite instances (the big switch that instantiates every entity from `.MAP` data) |
| `EnemyFactory`, `ShotFactory` | Enemy/shot creation helpers |

### engine/cache — data & asset caches
| Class | Responsibility |
|---|---|
| `LevelDef` | Parses `assets/level_N` JSON into static fields (bkg, tiles, music, tileSize, texts, end, activePlayer, spritesFile) |
| `SpriteDef` | Parses `assets/sprite_def` (mask id → file/align/frames) |
| `LoadMapBitmap` | Loads/caches map tile bitmaps |
| `ImageCache`, `MyBitmap`, `ImageConfig` | Bitmap cache & density-scaled decode options |
| `Texts` | Level text entries (id → Polish string) |
| `TileSize` | Tile size struct (big/medium/small/vsmall) |
| `End` | Level end config (type, maskId, collect list, enable list) |
| `StaticIDMap` | Master id constants (tiles, sprites, actions) + `eventStartGame`, `platny` |

### engine/audio
| Class | Responsibility |
|---|---|
| `Sfx` (+$1/$2 listeners) | Singleton audio: music/dialog/effects/jump/dive/swim/trampoline/collect players |

### engine/tools
| Class | Responsibility |
|---|---|
| `DataStatic` | Save/load per-key settings (readUTF files), `SIZE_VIEW` constants, `dialog` flag, view-id constants |
| `DialogApp` (+$1..$6) | In-game message dialogs (error/text, `showDialog`+`textDialog`) |
| `MyDialog`, `MyAdapterId`, `MyViewId`, `MyHeader`, `MyResult` | UI plumbing for list screens / network results |
| `Control` | Small input/state helper |
| `JSONStaticKey` | Key name constants for JSON I/O |

### engine/net (all stubbed in port)
`GlobalRequest`, `HttpHelper`, `NetRequest`, `NetException`, `NetworkEventInterface` — dead-server API client.

---

## 4. Smali class → Python module map (planned `src/` layout)

| Original | Port | Notes |
|---|---|---|
| `MainThread`, `MainGamePanel` | `src/game/main_loop.py`, `src/game/panel.py` | Same update→render→dofinally order, same dt semantics |
| `StartActivty` (+ Activities) | `src/game/app.py` + `src/game/screens/*.py` | Activities become in-canvas screens; resultCode protocol kept internally |
| `GameManager`, `Manager` | `src/game/manager.py` | State flags, deferred `changeStat`, touch routing |
| `Levels`, `LevelDef`, `SpriteDef`, `Texts`, `TileSize`, `End`, `StaticIDMap` | `src/game/data_*.py` + extracted JSON in `src/data/` | Values unmodified |
| `AbstractMap`, `TiledMap`, `LoadMAP`, `IBackground`, `IMapDelegate` | `src/game/map/` (`tiled_map.py`, `load_map.py`) | Binary MAP parsed to JSON in `src/data/maps/` at build time AND at runtime for fidelity |
| `Sprite`, `Animation`, `Tiled`, `SpriteColision`, `SpriteColisionAction`, `MathTool` | `src/game/sprites/base.py`, `collision.py`, `math_tool.py` | Same int/float semantics |
| `Player`, `Serce`, `Rozum`, `Box*`, `ZbieraneSprite` | `src/game/sprites/player.py`, `serce.py`, `rozum.py` | Constants copied verbatim |
| `engine/sprite/bonus/*`, `engine/sprite/enemy/*` | `src/game/sprites/bonus.py`, `enemies.py` | One class per original, same names |
| `BonusFactory` (+ factories) | `src/game/sprites/factory.py` | Same id→class switch |
| `touchpanel/*` | `src/game/ui/` (`panel.py`, `widgets.py`, `pad.py`, one module per screen) | Button geometry from original px values |
| `Sfx` | `src/game/sfx.py` | WAV files as-is |
| `DataStatic` (+ save keys) | `src/game/save.py` + `src/saves/data.json` | Identical keys & string values |
| `tools/*` (dialogs, adapters) | `src/game/dialogs.py` | — |
| `net/*`, ads, `KupActivty` | *(removed / stubbed per open questions)* | Clean, no network calls |
