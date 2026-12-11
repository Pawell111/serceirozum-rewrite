"""GameManager — port of engine/game/logic/GameManager.smali.

Deferred transitions: goTo* set flags + changeStat; dofinally() executes ONE
transition per frame (priority: mainMenu, restart, nextLevel, gameover, win)
and sets MainThread.resetTime=True.
touch routing: tmp (overlay) -> tmgame (HUD, when playing) -> pad (joystick,
only when y > startMapYTouch and playing).
update(dt): world ticks only when !pause && !reloading && currentMap && pad
&& !pauseDialog; else services eventPanel swap + queued level start.
draw: reloading -> tmp only; else map -> pad -> tmgame -> tmp(if pause).
"""
from .static_ids import StaticIDMap
from . import save


class GameManager:
    # static fields (GameManager.smali)
    currentMap = None
    pad = None
    canvasW = 0
    canvasH = 0
    canvasW2 = 0
    canvasH2 = 0
    showDialog = False
    textDialog = ''
    speedFactor = 1.0

    def __init__(self, level, app):
        self.level = None
        self.isWin = False
        self.gameOver = False
        self.map = None
        self.tmp = None
        self.tpEvent = None
        self.tmgame = None
        self.pause = False
        self.pauseDialog = False
        self.startDialogListener = False
        self.reloading = True
        self.mainMenu = False
        self.changeStat = False
        self.restart = False
        self.nextLevel = False
        self.gameover = False
        self.win = False
        from .sfx import get_instance
        self.sfx = get_instance()   # GameManager.<init>: Sfx.getInstance(ctx)
        self.app = app
        GameManager.showDialog = False
        self.textDialog = GameManager.textDialog

    # --- init (GameManager.init) ---
    def init(self, panel, level):
        self.gamePanel = panel
        self.pauseDialog = False
        self.init_paint()
        if level is None:
            self.init_menu()
        else:
            self.level = level
            self.init_level(level)

    # --- GameManager.initMenu ---
    def init_menu(self):
        from .ui.panel_menu import TouchPanelMenu
        self.tmp = TouchPanelMenu(self)
        self.start_new_menu()

    def start_new_menu(self):
        pass

    def start_new_level(self):
        self.start_map(self.map)
        from .ui.panel_hud import TouchPanelManager
        self.tmgame = TouchPanelManager(self)

    def start_new(self):
        pass

    # --- GameManager.initLevel(I) ---
    def init_level(self, level):
        from .data_static import DataStatic
        from .level_def import LevelDef
        from .tiled_map import TiledMap
        DataStatic.SIZE_VIEW_VAL = 29
        GameManager.speedFactor = DataStatic.SIZE_VIEW_VAL / 29.0
        DataStatic.SIZE_VIEW = 'small'

        if LevelDef.load_level_def(level):
            self.tmp = None
            self.map = TiledMap(level, DataStatic.SIZE_VIEW_VAL,
                                DataStatic.SIZE_VIEW_VAL, self, self.sfx)
            self.start_new_level()
        else:
            # original: download from server; offline: error dialog
            GameManager.showDialog = True
            GameManager.textDialog = 'Błąd pobierania levelu spróbuj ponownie'

    # --- GameManager.startMap(AbstractMap) ---
    def start_map(self, to_load):
        self.sfx.init_sfx()
        dial = None
        try:
            dial = save.load_json('dialon')
        except Exception:
            dial = None
        if dial is None:
            from .data_static import DataStatic
            DataStatic.dialog = False
        elif dial == 'yes':
            from .data_static import DataStatic
            DataStatic.dialog = True
        else:
            from .data_static import DataStatic
            DataStatic.dialog = False

        self.reloading = True
        if GameManager.currentMap is not None:
            GameManager.currentMap.clear()
        to_load.load()
        GameManager.currentMap = to_load
        GameManager.showDialog = False

        from .pad import Pad
        from .panel_images import PanelImages
        GameManager.pad = Pad(0x7f020038, 0x7f020011, 0x7f020037,
                              10, GameManager.canvasH, PanelImages())
        self.tmp = None
        self.reloading = False
        self.pause = False

        # music: musicid "1" -> melodia1 else melodia2
        musicid = None
        try:
            musicid = save.load_json('musicid')
        except Exception:
            pass
        raw = 0x7f040001 if musicid == '1' else 0x7f040002
        musicon = None
        try:
            musicon = save.load_json('musicon')
        except Exception:
            pass
        if musicon == 'yes':
            self.sfx.play_music(raw)

    # --- delegate callbacks (IMapDelegate) ---
    def pause_map(self, map_):
        from .ui.panel_pause import TouchPanelManagerPause
        self.pause = True
        self.tmp = TouchPanelManagerPause(self)

    def repause(self, map_):
        """'wroc do gry' resume: original sets pause=True then builds HUD;
        TouchPanelManagerPause$4 clears tmp on its own; mirror the final state:
        pause stays True here, then the resume button handler clears it."""
        from .ui.panel_hud import TouchPanelManager
        self.pause = True
        self.tmp = None
        self.tmgame = TouchPanelManager(self)

    def game_over(self, map_):
        from .ui.panel_gameover import TouchPanelManagerGameOver
        self.isWin = False
        self.pause = True
        self.tmp = TouchPanelManagerGameOver(self)
        GameManager.pad = None

    # --- IMapDelegate: GameManager.win(AbstractMap) ---
    # (renamed win_map: the smali field win:Z shadows the method in Python)
    def win_map(self, map_):
        from .ui.panel_win import TouchPanelManagerWin
        self.pause = True
        self.tmp = TouchPanelManagerWin(self)
        GameManager.pad = None

    def map_again(self, map_):
        self.start_map(map_)

    def map_lost(self, map_):
        pass

    def map_not_loaded(self, map_):
        pass

    # --- deferred transitions ---
    def go_to_game_over(self):
        self.changeStat = True
        self.gameover = True

    def go_to_main_menu(self):
        self.changeStat = True
        self.mainMenu = True

    def go_to_next_level(self):
        self.changeStat = True
        self.nextLevel = True

    def go_to_restart_game(self):
        self.changeStat = True
        self.restart = True

    def go_to_win(self):
        self.changeStat = True
        self.win = True
        self.isWin = True

    def change_stat(self):
        from .main_loop import MainThread
        if self.mainMenu:
            self._main_menu()
            self.mainMenu = False
        elif self.restart:
            self.reloading = True
            self._restart_game()
            self.restart = False
        elif self.nextLevel:
            self.next_level()
            self.nextLevel = False
        elif self.gameover:
            self.game_over(GameManager.currentMap)
            self.gameover = False
        elif self.win:
            self.win_map(GameManager.currentMap)
            self.win = False
        MainThread.resetTime = True

    def dofinally(self):
        if self.changeStat:
            self.change_stat()
            self.changeStat = False

    # --- GameManager.mainMenu() ---
    def _main_menu(self):
        from .ui.panel_menu import TouchPanelMenu
        from .images import LoadMapBitmap
        self.isWin = False
        self.mainMenu = False
        GameManager.pad = None
        self.tpEvent = None
        self.tmp = TouchPanelMenu(self)
        if GameManager.currentMap is not None:
            GameManager.currentMap.clear()
            GameManager.currentMap = None
        self.map = None
        LoadMapBitmap.clear()
        self.tmgame = None
        # original opens the level-grid Activity on top of the menu
        from .ui.activity_zacznij import ZacznijActivity
        self.app.start_activity(ZacznijActivity(self.app))

    # --- GameManager.restartGame() ---
    def _restart_game(self):
        from .data_static import DataStatic
        from .tiled_map import TiledMap
        from .ui.panel_hud import TouchPanelManager
        from .pad import Pad
        from .panel_images import PanelImages
        self.isWin = False
        self.tmp = None
        self.tmgame = None
        self.reloading = True
        level = GameManager.currentMap.get_level()
        GameManager.currentMap = TiledMap(level, DataStatic.SIZE_VIEW_VAL,
                                          DataStatic.SIZE_VIEW_VAL, self, self.sfx)
        GameManager.currentMap.load()
        self.tmgame = TouchPanelManager(self)
        GameManager.pad = Pad(0x7f020038, 0x7f020011, 0x7f020037,
                              10, GameManager.canvasH, PanelImages())
        self.reloading = False
        self.pause = False

    # --- GameManager.nextLevel() ---
    def next_level(self):
        from .images import LoadMapBitmap
        self.isWin = False
        self.mainMenu = False
        GameManager.currentMap = None
        self.map = None
        self.init_paint()
        LoadMapBitmap.clear()
        GameManager.pad = None
        self.tmgame = None
        self.tpEvent = None
        self.gamePanel.levelGlobal += 1
        StaticIDMap.eventStartGame = None
        self.gamePanel.load_map()

    def win_(self, map_):
        # name kept distinct from the `win` deferred-flag field (smali field
        # win:Z + method win(AbstractMap) collide in Python)
        pass

    # --- GameManager.update(I) ---
    def update(self, elapsed_time):
        from .tiled_map import AbstractMap, TiledMap
        if (not self.pause and not self.reloading
                and GameManager.currentMap is not None):
            if GameManager.pad is not None and not self.pauseDialog:
                GameManager.currentMap.update(elapsed_time)
            return
        # paused / loading: service overlay swap + queued level start
        if self.tmp is not None:
            if self.tmp.eventPanel is not None:
                self.tpEvent = self.tmp.eventPanel
                self.tmp = self.tpEvent
        if StaticIDMap.eventStartGame is not None:
            if self.gamePanel.draw:
                self.gamePanel.levelGlobal = StaticIDMap.eventStartGame
                StaticIDMap.eventStartGame = None
                self.gamePanel.load_map()

    # --- GameManager.draw(Canvas) ---
    def draw(self, canvas):
        from .ui.paint import shared_paint
        if not self.reloading and GameManager.currentMap is not None:
            GameManager.currentMap.draw(canvas)
            if GameManager.pad is not None:
                GameManager.pad.me_draw(canvas)
            if self.tmgame is not None:
                self.tmgame.draw(canvas, shared_paint)
            if self.tmp is not None and self.pause:
                self.tmp.draw(canvas, shared_paint)
        else:
            if self.tmp is not None:
                self.tmp.draw(canvas, shared_paint)

    # --- input routing (handleActionDown/Move/Up) ---
    def handle_action_down(self, x, y):
        from .tiled_map import TiledMap
        if self.tmp is not None:
            self.tmp.touch_press(x, y)
        if self.tmgame is not None and not self.pause and not self.reloading:
            self.tmgame.touch(x, y)
        if y > TiledMap.startMapYTouch and GameManager.pad is not None \
                and not self.pause and not self.reloading:
            TiledMap.touchAction = GameManager.pad.touching_pad(x, y)

    def handle_action_move(self, x, y):
        from .tiled_map import TiledMap
        if self.tmp is not None:
            self.tmp.touch(x, y)
        if self.tmgame is not None and not self.pause and not self.reloading:
            self.tmgame.touch(x, y)
        if y > TiledMap.startMapYTouch and GameManager.pad is not None \
                and not self.pause and not self.reloading:
            TiledMap.touchAction = GameManager.pad.touching_pad(x, y)

    def handle_action_up(self, x, y):
        from .tiled_map import TiledMap
        if self.tmp is not None:
            self.tmp.touch_up(x, y)
        if self.tmgame is not None and not self.pause and not self.reloading:
            self.tmgame.touch_up(x, y)
        if GameManager.pad is not None and not self.pause and not self.reloading:
            GameManager.pad.reset_joy()
            if GameManager.pad.enterPressed:
                TiledMap.touchAction = 5  # ENTER
                GameManager.pad.enterPressed = False
            else:
                TiledMap.touchAction = 0
            if GameManager.pad.firePressed:
                TiledMap.touchAction = 0xA  # FIRE
                GameManager.pad.firePressed = False

    # --- helpers ---
    def init_paint(self):
        pass

    def screen_size(self, w, h):
        GameManager.canvasW = w
        GameManager.canvasH = h
        GameManager.canvasW2 = w // 2
        GameManager.canvasH2 = h // 2

    def show_toast(self):
        """In-game toast/dialog: shows textDialog overlay; resets flag."""
        if GameManager.textDialog and len(GameManager.textDialog) > 0:
            self.app.show_dialog(GameManager.textDialog)
        GameManager.showDialog = False

    def load_json(self, name):
        return save.load_json(name)
