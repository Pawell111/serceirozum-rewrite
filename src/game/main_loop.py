"""MainGamePanel + MainThread — port of engine/game/MainGamePanel.smali +
MainThread.smali, adapted to pygame-ce.

Loop semantics (MainThread.run):
  beginTime = now; if resetTime: beginTime=now, realDiff=0, resetTime=False
  update(realDiff); render(); dofinally()
  timeDiff = now-beginTime; sleep = 25 - timeDiff; if sleep>0: sleep
  realDiff = now - beginTime (INCLUDING sleep)
Frame cap 40 FPS, dt is previous-frame total ms (int), 0 after state changes.
Mouse mapping: click = DOWN+UP, drag = DOWN+MOVEs+UP (original touch events).
The pygame window runs at logical 800x480 scaled to the actual window with
letterboxing (aspect preserved), so all game coordinates stay identical.

Activity lifecycle (StartActivty.onPause/onResume):
  opening an overlay screen pauses music (and the map when playing);
  closing it resumes the proper track (menu.wav in the menu, melody 1/2 in
  game, per 'musicon'/'musicid' saved settings).
"""
import time

import pygame

from .game_manager import GameManager
from .static_ids import StaticIDMap

# MainThread.smali constants
MAX_FPS = 40
FRAME_PERIOD = 25  # ms

LOGICAL_W = 800
LOGICAL_H = 480

RAW_MELODIA1 = 0x7f040001
RAW_MELODIA2 = 0x7f040002
RAW_MENU = 0x7f040003


class MainThread:
    running = False
    resetTime = True  # static


class MainGamePanel:
    """Holds GameManager; owns loading + frame update/render/dofinally."""

    def __init__(self, app, level=0):
        self.app = app
        self.levelGlobal = None   # MainGamePanel.<init>: null Integer (menu)
        self.loading = False
        self.draw = False
        self.gm = GameManager(level, app)
        app.game_manager = self.gm
        self.loader_panel = None

    def get_game_manager(self):
        return self.gm

    # --- MainGamePanel.surfaceChanged ---
    def surface_created(self):
        self.gm.screen_size(LOGICAL_W, LOGICAL_H)
        from .ui.panel_loader import TouchPanelLoader
        self.loader_panel = TouchPanelLoader(self.gm)
        self.load_map()

    # --- MainGamePanel.loadMap (async in original; sync here) ---
    def load_map(self):
        self.loading = True
        try:
            # MainGamePanel$1.run: init(panel, levelGlobal); startNew()
            self.gm.init(self, self.levelGlobal)
            self.gm.start_new()
        finally:
            self.loading = False

    # --- MainGamePanel.render(Canvas) ---
    def render(self, canvas):
        canvas.fill((255, 255, 255))  # drawColor(-1)
        if self.loading:
            if self.loader_panel is not None:
                self.loader_panel.draw(canvas, _shared_paint())
        else:
            self.gm.draw(canvas)
        self.draw = True

    def update(self, dt):
        self.gm.update(dt)

    def dofinally(self):
        self.gm.dofinally()

    # --- input events (onTouchEvent equivalent) ---
    def touch_down(self, x, y):
        self.gm.handle_action_down(int(x), int(y))

    def touch_move(self, x, y):
        self.gm.handle_action_move(int(x), int(y))

    def touch_up(self, x, y):
        self.gm.handle_action_up(int(x), int(y))


def _shared_paint():
    from .ui.paint import shared_paint
    return shared_paint


class App:
    """StartActivty equivalent: window, event pump, activity overlay stack,
    dialog overlay (DialogApp), toast text."""

    def __init__(self):
        pygame.init()
        pygame.display.set_caption('Serce i Rozum')
        self.window = pygame.display.set_mode((LOGICAL_W, LOGICAL_H),
                                              pygame.RESIZABLE)
        self.canvas = pygame.Surface((LOGICAL_W, LOGICAL_H))
        self.activity = None        # current overlay screen (Zacznij/Opcje/...)
        self.activity_result = None
        self.dialog_text = None      # DialogApp replacement
        self.dialog_time = 0
        self.game_manager = None
        self.running = True
        self.panel = MainGamePanel(self, 0)   # sets app.game_manager
        # first-run defaults (StartActivty.onCreate)
        from . import save
        save.write_defaults()
        from .level_def import Levels
        Levels.read_levels()

    # --- activity protocol (startActivityForResult equivalent) ---
    def start_activity(self, activity):
        """open overlay + StartActivty.onPause side effects."""
        self.activity = activity
        gm = self.game_manager
        if gm is not None:
            from .tiled_map import AbstractMap
            if (GameManager.currentMap is not None and not gm.isWin
                    and not gm.pause):
                gm.pause_map(GameManager.currentMap)
            if gm.sfx is not None:
                gm.sfx.pause_music()

    def close_activity(self):
        """overlay closed without result -> StartActivty.onResume."""
        self.activity = None
        self.resume_music()

    def set_activity_result(self, code):
        """onActivityResult: code==2 reopens the level grid; codes >= 100
        start a level (the >199 'platny' branch of the original is dead code
        — the first >= 100 branch always wins; kept for documentation)."""
        self.activity = None
        if code == 2:
            from .ui.activity_zacznij import ZacznijActivity
            self.activity = ZacznijActivity(self)
            return
        if code is not None and code >= 100:
            if code > 199:
                # dead branch in the original (unreachable after >=100 check)
                StaticIDMap.eventStartGame = code - 100
                StaticIDMap.platny = True
            else:
                StaticIDMap.eventStartGame = code - 100
                StaticIDMap.platny = False
        self.resume_music()

    # --- StartActivty.onResume music selection ---
    def resume_music(self):
        gm = self.game_manager
        if gm is None or gm.sfx is None:
            return
        from . import save
        musicon = save.load_json('musicon')
        if musicon is None or musicon != 'yes':
            return
        if GameManager.currentMap is None:
            gm.sfx.play_music(RAW_MENU)          # menu.wav loop
        else:
            musicid = save.load_json('musicid')
            gm.sfx.play_music(RAW_MELODIA1 if musicid == '1'
                              else RAW_MELODIA2)

    # --- dialog / toast (DialogApp) ---
    def show_dialog(self, text):
        self.dialog_text = text
        self.dialog_time = 3000

    # --- main loop (MainThread.run) ---
    def run(self):
        MainThread.resetTime = True
        real_diff = 0
        mouse_down = False

        self.panel.surface_created()
        self.resume_music()   # StartActivty.onResume: menu.wav at boot

        while self.running:
            begin = time.perf_counter()

            # events: mouse->touch, keys->actions
            for event in pygame.event.get():
                if event.type == pygame.QUIT:
                    self.running = False
                elif event.type == pygame.WINDOWSIZECHANGED:
                    pass  # scaling handled in blit below
                elif event.type == pygame.MOUSEBUTTONDOWN and event.button == 1:
                    x, y = self._to_logical(event.pos)
                    mouse_down = True
                    self._route_down(x, y)
                elif event.type == pygame.MOUSEMOTION and mouse_down:
                    x, y = self._to_logical(event.pos)
                    self._route_move(x, y)
                elif event.type == pygame.MOUSEBUTTONUP and event.button == 1:
                    x, y = self._to_logical(event.pos)
                    mouse_down = False
                    self._route_up(x, y)
                elif event.type == pygame.KEYDOWN:
                    if self.activity is not None:
                        self.activity.key(event)
                    else:
                        self._keydown(event.key)
                elif event.type == pygame.KEYUP:
                    self._keyup(event.key)

            if MainThread.resetTime:
                begin = time.perf_counter()
                real_diff = 0
                MainThread.resetTime = False

            # update -> render -> dofinally
            self.panel.update(real_diff)
            self.panel.render(self.canvas)
            if self.activity is not None:
                self.activity.draw(self.canvas)
            self._draw_dialog(self.canvas)
            self.panel.dofinally()

            # MainThread: if (DataStatic.dialog && GameManager.showDialog)
            # -> show DialogApp(textDialog) once
            from .data_static import DataStatic
            if DataStatic.dialog and GameManager.showDialog:
                if self.game_manager is not None:
                    self.game_manager.show_toast()

            # scale to window (aspect preserved letterbox)
            self.window.fill((0, 0, 0))
            win_w, win_h = self.window.get_size()
            scale = min(win_w / LOGICAL_W, win_h / LOGICAL_H)
            if scale <= 0:
                scale = 1
            surf = pygame.transform.smoothscale(
                self.canvas, (int(LOGICAL_W * scale), int(LOGICAL_H * scale)))
            self.window.blit(surf, ((win_w - surf.get_width()) // 2,
                                    (win_h - surf.get_height()) // 2))
            pygame.display.flip()

            # frame pacing (identical arithmetic to MainThread)
            time_diff = int((time.perf_counter() - begin) * 1000)
            sleep = FRAME_PERIOD - time_diff
            if sleep > 0:
                time.sleep(sleep / 1000.0)
            real_diff = int((time.perf_counter() - begin) * 1000)

            if self.dialog_time > 0:
                self.dialog_time -= real_diff
                if self.dialog_time <= 0:
                    self.dialog_text = None

        pygame.quit()

    # --- helpers ---
    def _to_logical(self, pos):
        win_w, win_h = self.window.get_size()
        scale = min(win_w / LOGICAL_W, win_h / LOGICAL_H)
        if scale <= 0:
            scale = 1
        ox = (win_w - LOGICAL_W * scale) / 2
        oy = (win_h - LOGICAL_H * scale) / 2
        x = (pos[0] - ox) / scale
        y = (pos[1] - oy) / scale
        return x, y

    def _route_down(self, x, y):
        if self.activity is not None:
            self.activity.touch_press(int(x), int(y))
        else:
            self.panel.touch_down(x, y)

    def _route_move(self, x, y):
        if self.activity is not None:
            self.activity.touch(int(x), int(y))
        else:
            self.panel.touch_move(x, y)

    def _route_up(self, x, y):
        if self.activity is not None:
            self.activity.touch_up(int(x), int(y))
        else:
            self.panel.touch_up(x, y)

    def _keydown(self, key):
        """StartActivty.onKeyDown (BACK/SEARCH) + optional keyboard extras
        mapped onto the same touchAction codes."""
        from .tiled_map import TiledMap
        from .static_ids import StaticIDMap as SID
        k = key
        if k == pygame.K_ESCAPE:
            # BACK key: pause when playing; menu when paused (onKeyDown)
            gm = self.game_manager
            if GameManager.currentMap is not None and gm is not None:
                if not gm.reloading and not gm.pause:
                    gm.pause = True
                    gm.pause_map(GameManager.currentMap)
                elif not gm.reloading and gm.pause:
                    gm.go_to_main_menu()
            return
        if k in (pygame.K_LEFT, pygame.K_a):
            TiledMap.touchAction = SID.LEFT
        elif k in (pygame.K_RIGHT, pygame.K_d):
            TiledMap.touchAction = SID.RIGHT
        elif k in (pygame.K_UP, pygame.K_w):
            TiledMap.touchAction = SID.UP
        elif k in (pygame.K_DOWN, pygame.K_s):
            TiledMap.touchAction = SID.DOWN
        elif k in (pygame.K_RETURN, pygame.K_SPACE, pygame.K_e):
            TiledMap.touchAction = SID.ENTER
        elif k in (pygame.K_LCTRL, pygame.K_RCTRL, pygame.K_f):
            TiledMap.touchAction = SID.FIRE

    def _keyup(self, key):
        """port extra: keyboard release clears the action (touch UP analog)."""
        from .tiled_map import TiledMap
        k = key
        if k in (pygame.K_LEFT, pygame.K_a, pygame.K_RIGHT, pygame.K_d,
                 pygame.K_UP, pygame.K_w, pygame.K_DOWN, pygame.K_s,
                 pygame.K_RETURN, pygame.K_SPACE, pygame.K_e,
                 pygame.K_LCTRL, pygame.K_RCTRL, pygame.K_f):
            TiledMap.touchAction = 0

    def _draw_dialog(self, canvas):
        if self.dialog_text:
            from .ui.paint import get_font
            font = get_font(22)
            lines = self.dialog_text.split('\n')
            w = max(font.size(l)[0] for l in lines) + 24
            h = len(lines) * 26 + 16
            x = (LOGICAL_W - w) // 2
            y = 30
            pygame.draw.rect(canvas, (20, 20, 20), (x - 4, y - 4, w + 8, h + 8))
            pygame.draw.rect(canvas, (245, 245, 220), (x, y, w, h))
            for i, l in enumerate(lines):
                canvas.blit(font.render(l, True, (10, 10, 10)),
                            (x + 12, y + 8 + i * 26))
