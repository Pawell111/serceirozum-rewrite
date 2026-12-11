# Serce i Rozum — Engine & Architecture Analysis (Stage a)

Source of truth: `serceirozum_decomp/` (apktool 3.0.3 output of `serceirozum.apk`).
Every claim below is traceable to a smali class/method noted in parentheses.

---

## 1. Identification (10-line summary)

1. APK `serceirozum.apk`, Java package **`engine.game`**, `versionName 1.6`, `versionCode 7`, `minSdkVersion 5` / `targetSdkVersion 8` (Android 2.0–2.2, year ~2011). (`AndroidManifest.xml`, `apktool.yml`)
2. Engine: **fully custom 2D engine** — `MainGamePanel extends SurfaceView` + `MainThread extends Thread` painting on an Android `Canvas` with `Paint`. **No** libGDX / Unity / Cocos2d. (`engine/game/MainGamePanel.smali`, `engine/game/MainThread.smali`)
3. **No native code** — `lib/` does not exist in the decompilation; all game logic is Dalvik bytecode.
4. Game's own code = **185 smali files under `engine/`** in 9 sub-packages: `audio`, `cache`, `factories`, `game`, `game/logic`, `map`, `net`, `sprite` (+ `sprite/bonus`, `sprite/enemy`, `sprite/player`, `sprite/match`), `tools`, `touchpanel`.
5. Bundled third-party to **skip** in the port: `com/smartadserver` (interstitial ads), `com/facebook`, `org/apache` (+ `android/annotation`). None of them contain game logic.
6. Entry Activity: **`.StartActivty`** (`android.intent.action.MAIN` / `LAUNCHER`). It is NOT a splash — it hosts the whole game canvas (`MainGamePanel`) for its entire lifetime.
7. All other Activities are native Android widget screens (Lists/Dialogs): `MenuActivty` (login/registration), `ZacznijActivty` (level grid), `OpcjeActivty` (options), `RankingActivty` (online high scores), `OgrzeActivty` (about), `ZapiszWynikActivty` (save score), `KupActivty` (buy level pack). `RejestrationActivty` exists in smali but is **not** declared in the manifest (dead code).
8. Every Activity is **landscape-locked** (`android:screenOrientation="landscape"`); the canvas additionally enforces `w > h` in `MainGamePanel.surfaceChanged` → `GameManager.screenSize(w, h)`.
9. Data: `assets/level_0..19` (JSON level definitions, Polish UTF-8 texts), `assets/map0..19.MAP` (binary tile maps), `assets/sprite_def` (JSON mask/sprite definitions), `assets/levels` (level catalog: names, unlock dates, links). Art = `res/drawable-*/` PNGs; audio = **85 WAV files** in `res/raw/`.
10. Persistence: one file per key via `DataStatic.saveJSON/loadJSON` (`DataInputStream.readUTF`, i.e. a single modified-UTF-8 string per file). Known keys: `sfxon`, `musicon`, `musicid`, `dialon`, `zapiss`, `nick`, `levels`. First-run defaults written by `StartActivty.onCreate`.

---

## 2. Process / threading architecture

```
StartActivty (Activity, launcher)
 ├─ onCreate: writes default settings keys, creates MainGamePanel(context, level=0, this)
 │   └─ MainGamePanel extends SurfaceView implements SurfaceHolder.Callback
 │       └─ constructor: new GameManager(level, activity, context)
 ├─ setContentView(panel)                     ← the canvas IS the activity content view
 ├─ SmartAdServer interstitial (SKIP in port)
 │
 └─ surfaceCreated(holder):
     ├─ GameManager.screenSize(w, h)          (only if w>h, else (h,w))
     ├─ new TouchPanelLoader(...)             (loading screen panel)
     ├─ new MainThread(holder, panel); setRunning(true); start()
     └─ panel.loadMap()  → loading=true; background Thread (MainGamePanel$1)
                           → GameManager.init(panel, levelGlobal); loading=false

MainThread (the game loop, one per surface)
 └─ while(running): lockCanvas → update → render → dofinally → unlock → sleep
```

Other Activities are launched **from** `StartActivty` (or from the in-canvas menu buttons) with
`startActivityForResult` and communicate back via `resultCode` — see `02_state_map.md`.

---

## 3. The core loop — exact semantics (documented now, replicated in stage c)

From `MainThread.smali` (constants: `MAX_FPS = 0x28 = 40`, `FRAME_PERIOD = 0x19 = 25 ms`):

```java
// MainThread.run() — faithful pseudocode
realDiff = 0;                                    // long, ms
while (running) {
    beginTime = SystemClock.uptimeMillis();
    canvas = surfaceHolder.lockCanvas();         // may block
    if (MainThread.resetTime) {                  // static flag, set by GameManager.changeStat()
        beginTime = SystemClock.uptimeMillis();
        realDiff = 0;
        resetTime = false;
    }
    try {
        gamePanel.update((int) realDiff);        // VARIABLE timestep: previous frame's total ms
        gamePanel.render(canvas);
    } finally {
        if (canvas != null) {
            gamePanel.dofinally();               // deferred state switch (GameManager.changeStat)
            surfaceHolder.unlockCanvasAndPost(canvas);
            if (DataStatic.dialog && GameManager.showDialog)
                handler.sendEmptyMessage(0);     // shows DialogApp on the UI thread
        }
    }
    timeDiff = SystemClock.uptimeMillis() - beginTime;   // work time (no sleep)
    sleepTime = (int) (25 - timeDiff);
    if (sleepTime > 0) Thread.sleep(sleepTime);          // throttle to 40 FPS
    realDiff = SystemClock.uptimeMillis() - beginTime;   // TOTAL frame time INCLUDING the sleep
}
```

Key fidelity points:

- **Variable timestep.** `update(dt)` receives the *previous* frame's full duration **including its sleep**, truncated `long → int`. Steady state on a fast device: `dt == 25` every frame. First frame after a state change: `dt == 0` (`resetTime`), preventing a time jump across level loads / menus.
- **Order per frame:** `update` → `render` → `dofinally` (deferred transitions) → post.
- **No fixed-step accumulator, no interpolation.** Sprite movement multiplies speeds by elapsed-ms factors (via `speedFactor` = 1.0); the port must pass the same integer ms values in the same places.
- **render (`MainGamePanel.render`):** `canvas.drawColor(-1)` (white) always; if `loading` → draw `TouchPanelLoader` (loading art); else `GameManager.draw(canvas)`; finally `draw = true` (flag consumed by `GameManager.update` when queuing a level load).
- **`GameManager.update(dt)` gate:** the world (`currentMap.update(dt)`) ticks only when `!pause && !reloading && currentMap != null && pad != null && !pauseDialog`. Otherwise the manager only services overlay-panel swaps (`tmp.eventPanel`) and queued level starts (`StaticIDMap.eventStartGame`).
- **`TiledMap.update(dt)`:** `TimeMap += dt`; then updates `spritesVector` from **last index to 0**, then `spritesVectorErasable` the same way; then, unless `pauseAction`, `centerScreenToPlayerUpdate(actualIDID)`; then `removeSprites()`.
- **`GameManager.dofinally`:** if `changeStat` → `changeStat()` (executes exactly one deferred transition: mainMenu / restart / nextLevel / gameover / win, in that priority order) and sets `MainThread.resetTime = true`.

---

## 4. Input handling (`MainGamePanel.onTouchEvent` → `GameManager.handleActionDown/Move/Up`)

- Touch actions: `DOWN(0) → handleActionDown(x,y)`, `MOVE(2) → handleActionMove`, `UP(1) → handleActionUp`. Coordinates are `float → int` **truncated** (`float-to-int`).
- Routing inside `GameManager` (in this order):
  1. `tmp` (overlay TouchPanel: menus/pause/gameover/win/popup) — `touchPress` on DOWN, `touch` on MOVE, `touchUp` on UP. Always active, even while paused/reloading.
  2. `tmgame` (in-game HUD `TouchPanelManager`) — `touch`/`touchUp`, only when `!pause && !reloading`.
  3. `pad` (joystick `Pad`) — on DOWN/MOVE only when `y > TiledMap.startMapYTouch`; result stored in `TiledMap.touchAction` (an `Integer`).
- On UP: `pad.resetJoy()`; then if `pad.enterPressed` → `touchAction = ENTER(5)` (reset flag); if `pad.firePressed` → `touchAction = FIRE(10)` (reset flag); otherwise `touchAction = NONE(0)`.
- Action code constants (`engine/cache/StaticIDMap.smali`): `NONE=0, LEFT=1, RIGHT=2, DOWN=3, UP=4, ENTER=5, UP_RIGHT=6, UP_LEFT=7, DOWN_RIGHT=9, DOWN_LEFT=8, DOWN_OR_UP=0xb, LEFT_OR_RIGHT=0xc, FIRE=0xa`.
- Keyboard: BACK (keycode 4) and SEARCH (keycode 84) are consumed (`return true`) while playing so the game never exits accidentally; only when `gm.reloading` does BACK fall through to the system. Optional extras in the port (arrow keys/WASD → joystick, Enter/Fire keys) map onto the same `touchAction` codes.
- Mouse mapping for the port: click = DOWN+UP at the same point; drag = DOWN + MOVEs + UP (joystick drag included); nothing else.

---

## 5. Rendering, resolution and scaling

- The logical canvas **is** the device screen in pixels; `GameManager.screenSize(w,h)` stores `canvasW/H` and `canvasW2/H2 = W/2, H/2` (int division).
- Tile-size buckets exist (`DataStatic.SIZE_VIEW_VAL`: 22=vsmall, 29=small, 43=medium) but **`GameManager.initLevel` hardcodes `SIZE_VIEW_VAL = 29` ("small") unconditionally** and derives `speedFactor = 29 / 29.0f = 1.0f`. The vsmall/medium branches are dead code — the port can hardcode 29 too.
- `LevelDef.tileSize` in each level JSON repeats this mapping (`small: 29`).
- Bitmaps are loaded via `ImageConfig`/`MyBitmap` with two `BitmapFactory.Options` (scaled / non-scaled). Density-dependent drawable buckets (`ldpi/mdpi/hdpi/xhdpi/nodpi`) exist; which bucket a given device used is an Android resource decision. For the port we fix ONE logical resolution and scale at blit time (see open questions).
- `TiledMap` constants: `PRECISION = 10` (collision subdivision), `MAX_HP = 100`, `MAX_LIFES = 6`, `BLOCK = 1`.
- Draw order (`GameManager.draw`): `currentMap.draw` → `pad.meDraw` (joystick) → `tmgame.draw` (HUD) → `tmp.draw` **only while `pause`**. When `reloading`, only `tmp.draw` is drawn (menus stay alive during level load).
- Background: `render()` clears to **white** (`drawColor(-1)`) every frame.

---

## 6. Audio (`engine/audio/Sfx.smali`, singleton)

- Players: `music_player` (looping background music, volume 0.25/0.25), `dialog_player` (voice lines / dialogs), `effect_player`, `jump_player`, `nurkowanie_player` (diving), `plywanie_player` (swimming), `trampolina_player`, `zbieranie_player` (collect). All fed from `res/raw/*.wav` via `R.raw` ids.
- Music selection: setting `musicid == "1"` → `melodia1`, else → `melodia2`; played only if `musicon == "yes"`. While in the menu (`currentMap == null`), `menu.wav` (raw id `0x7f040003`) loops. NOTE: the level JSON's `"music":"music0"` field is **not used for playback** anywhere in the engine (only stored by `LevelDef`) — the level track is chosen by the `musicid` setting.
- The port maps every `R.raw` name to `src/assets/audio/<name>.wav`; pygame can play WAV directly.

---

## 7. Save data (`engine/tools/DataStatic.smali` + `GameManager.loadJSON/saveJSON`)

- Format: internal storage file per key, content = one `readUTF` string (plain value, despite the "JSON" naming). Settings keys and first-run defaults written in `StartActivty.onCreate`:
  - `sfxon = "yes"`, `musicon = "yes"`, `musicid = "1"`, `dialon = "yes"` (dialog voices), `zapiss = "no"` (auto-save score).
- `nick` — player login from `MenuActivty`. `levels` — serialized level results (score "wynik" per level id; written by `Levels.readLevels` / `TouchPanelManagerWin` flow).
- `bannerViews/count/wasSeen` SharedPreferences belong to the ad banner — dropped in the port.
- Port plan: a single `src/saves/data.json` mirroring the exact same keys and **string** values (e.g. `"yes"`/`"no"`, `"1"`) so behavior (equality checks against those strings) is preserved bit-for-bit.

---

## 8. Network / ads / billing — to be stubbed

- `engine/net/*` (`GlobalRequest`, `HttpHelper`, `NetRequest`, `NetException`) talks to `api.serceirozum.atomclick.co` (level list, level download, registration, score upload). Server is dead; **all 20 level definitions + maps are already bundled in `assets/`**, so the game is fully playable offline.
- SmartAdServer interstitial (`StartActivty.loadFullBanner`) and the Facebook share button (`TouchPanelMenu$4`) — removed cleanly.
- `KupActivty` (buy locked levels) and the paid-level flags (`StaticIDMap.platny`, `bougth` in `assets/levels`) — propose: unlock everything locally (see open questions).

---

## 9. Data file formats (inventory; full decoding in stage b)

| File | Format | Reader |
|---|---|---|
| `assets/levels` | JSON: `{"Layers":[{id,wynik,new,free,link,name,active,bougth,start_date,istore_id}]}` | `Levels.readLevels` |
| `assets/level_N` | JSON with BOM+CRLF: levelId, bkg, end{type,maskId,collect,enable}, tiles, music, tileSize{big,medium,small,vsmall}, spritesFile, activePlayer, texts[{id,text}] (Polish UTF-8) | `LevelDef.loadLevelDef` |
| `assets/mapN.MAP` | Binary. Byte 0 = width (tiles, unsigned), byte 1 = height (unsigned), then (w*h) bytes per layer — map0 is 43x24, 2066-2 = 2*1032 → two layers (tiles + mask). Exact layer semantics from `LoadMAP.initTileds/initMask` in stage b. | `LoadMAP.loadMAP` |
| `assets/sprite_def` | JSON with BOM+CRLF: mask entries {id,file,align,countFrameW,countFrameH} | `SpriteDef` |
| `res/raw/*.wav` | 85 WAVs (sfx + 3 music tracks + menu loop) | `Sfx` via `R.raw` |

`StaticIDMap` is the master enumeration of tile/sprite ids (e.g. `SERCE=1`, `ROZUM=2`, `LADER=6`, `END_LADER=0xa`, `FLOOR=4`, `WATER=0x17`, enemies `OKO_1=0xc2..ROBOT_CZERWONY=0xc4`, collectibles `DO_ZBIERANIA_156..169`, texts `TEXT_176..`, `BOX_1=0x3c`, keys/locks, platforms, ...). It will be ported 1:1 into `src/game/static_ids.py`.

---

## 10. Open questions (need your call before stage c)

1. **Locked/paid levels** (`free:"0"` in `assets/levels`, `KupActivty`): unlock all locally, or keep them locked behind a flag file?
2. **Login/nick screen** (`MenuActivty`): keep as a local nickname prompt (needed for score saving), or drop entirely?
3. **Ranking** (`RankingActivty`, `ZapiszWynikActivty`): dead server. Local high-score table with the same layout/logic, or omit?
4. **Window size**: the original rendered at the device's native resolution with density-scaled assets. Proposal: fixed logical canvas picked from one density bucket (likely `drawable-hdpi` at 1:1 with 29px tiles) and letterbox scaling to the window. Confirm or name a preferred window size.
5. `RejestrationActivty` (dead, not in manifest) — I will not port it. Shout if you want it.

Everything else proceeds exactly as the smali dictates; anything ambiguous will be marked `TODO:` in code and listed back to you.
