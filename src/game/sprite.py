"""Sprite base — port of engine/sprite/Sprite.smali.

Field names mirror the smali. Float positions; int truncation semantics kept.
drawMe uses arrayBitmapsSprite[theid][idAnim].
"""


class Sprite:
    def __init__(self, theid, posx, posy, id_in_vector, id_static):
        # constructor <init>(Context;IFFII)
        from .images import LoadMapBitmap
        from .tiled_map import TiledMap

        self.deadAnim = False
        self.animations = {}
        self.inMap = True
        self.zabrane = False
        self.trafiony = False
        self.inScreen = False
        self.alignX = 0
        self.alignY = 0
        self.obx = -1.0
        self.oldObX = self.obx
        self.oby = -1.0
        self.destYB = 0.0
        self.oldObY = self.oby
        self.width = 0.0
        self.height = 0.0
        self.colisionDestX = 0.0
        self.colisionDestY = 0.0
        self.colisionW = 0.0
        self.colisionH = 0.0
        self.colisionDestXSprite = 0.0
        self.colisionDestYSprite = 0.0
        self.colisionWSprite = 0.0
        self.colisionHSprite = 0.0
        self.idSfx = None
        self.collideRect = (0, 0, 0, 0)
        self.initialized = False
        self.hidden = False
        self.allAnimationTime = 0
        self.idINVector = 0
        self.idStatic = 0
        self.idAnim = 0
        self.idStaticEvent = [0]
        self.Event = None
        self.context = None
        self.currentAnimation = None
        self.destX = 0.0
        self.destY = 0.0
        self.life = 100

        self.theid = theid
        self.mobx = posx
        self.moby = posy
        self.obx = float(LoadMapBitmap.get_x_align(id_static, int(posx)))
        self.oby = float(LoadMapBitmap.get_y_align(id_static, int(posy)))
        self.oldObX = self.obx
        self.oldObY = self.oby
        self.colisionDestX = 0.0
        self.colisionDestY = 0.0
        self.idINVector = id_in_vector
        self.idStatic = id_static
        self._set_wh(0)
        self._set_colision_wh(0)
        self._set_colision_wh_sprite(0)
        self.initialized = False
        self.life = 100

    # --- setWH(id) family: sizes from the sprite frame ---
    def _frame(self, idx):
        from .images import LoadMapBitmap
        frames = LoadMapBitmap.get_bitmaps_sprite()
        if frames is None or not (0 <= self.theid < len(frames)):
            return None
        lst = frames[self.theid]
        if 0 <= idx < len(lst):
            return lst[idx]
        return None

    def _set_wh(self, idx):
        f = self._frame(idx)
        if f is not None:
            self.width = float(f.get_width())
            self.height = float(f.get_height())

    def _set_colision_wh(self, idx):
        f = self._frame(idx)
        if f is not None:
            self.colisionW = float(f.get_width())
            self.colisionH = float(f.get_height())

    def _set_colision_wh_sprite(self, idx):
        f = self._frame(idx)
        if f is not None:
            self.colisionWSprite = float(f.get_width())
            self.colisionHSprite = float(f.get_height())

    def set_wh(self, w, h):
        self.width = w
        self.height = h

    def set_colision_wh(self, w, h):
        self.colisionW = w
        self.colisionH = h

    def set_colision_wh_sprite(self, w, h):
        self.colisionWSprite = w
        self.colisionHSprite = h

    # --- position accessors (camera-relative) ---
    def get_x(self):
        from .tiled_map import TiledMap
        return self.obx - TiledMap.pxM + self.alignX

    def get_y(self):
        from .tiled_map import TiledMap
        return self.oby - TiledMap.pyM + TiledMap.startMapY + self.alignY

    def get_old_x(self):
        from .tiled_map import TiledMap
        return self.oldObX - TiledMap.pxM + self.alignX

    def get_old_y(self):
        from .tiled_map import TiledMap
        return self.oldObY - TiledMap.pyM + TiledMap.startMapY + self.alignY

    def get_ob_x(self):
        return self.obx

    def get_ob_y(self):
        return self.oby

    def set_ob_x(self, x):
        self.obx = x

    def set_ob_y(self, y):
        self.oby = y

    def dist_ob_x(self, x):
        self.obx += x

    def dist_ob_y(self, y):
        self.oby += y

    def get_old_ob_x(self):
        return self.oldObX

    def get_old_ob_y(self):
        return self.oldObY

    def get_width(self):
        return self.width

    def get_height(self):
        return self.height

    # --- collision rect accessors ---
    def get_colision_x(self):
        return self.get_x() + self.colisionDestX

    def get_colision_y(self):
        return self.get_y() + self.colisionDestY

    def get_colision_width(self):
        return self.colisionW

    def get_colision_height(self):
        return self.colisionH

    def get_colision_x_sprite(self):
        return self.get_x() + self.colisionDestXSprite

    def get_colision_y_sprite(self):
        return self.get_y() + self.colisionDestYSprite

    def get_colision_width_sprite(self):
        return self.colisionWSprite

    def get_colision_height_sprite(self):
        return self.colisionHSprite

    # map-absolute collision coords
    def get_map_colision_x(self):
        return self.obx + self.colisionDestX

    def get_map_colision_y(self):
        return self.oby + self.colisionDestY

    def get_map_colision_x_sprite(self):
        return self.obx + self.colisionDestXSprite

    def get_map_colision_y_sprite(self):
        return self.oby + self.colisionDestYSprite

    def get_old_map_colision_x(self):
        return self.oldObX + self.colisionDestX

    def get_old_map_colision_y(self):
        return self.oldObY + self.colisionDestY

    def get_old_colision_x(self):
        return self.get_old_x() + self.colisionDestX

    def get_old_colision_y(self):
        return self.get_old_y() + self.colisionDestY

    def get_old_colision_x_sprite(self):
        return self.get_old_x() + self.colisionDestXSprite

    def get_old_colision_y_sprite(self):
        return self.get_old_y() + self.colisionDestYSprite

    def get_ob_y_sprite(self):
        return self.get_ob_y() + self.colisionDestYSprite

    # dest movement
    def get_dest_y_x(self):
        return self.destX

    def get_desty_x(self):
        return self.destX

    def get_desty_y(self):
        return self.destY

    def plus_desty_x(self, p):
        self.destX += p
        return self.destX

    # id accessors
    def get_id(self):
        return self.theid

    def get_id_anim(self):
        return self.idAnim

    def get_id_in_static(self):
        return self.idStatic

    def get_in_map(self):
        return self.inMap

    def set_in_map(self, s):
        if not self.zabrane:
            self.inMap = s

    def set_in_zabrane(self):
        self.zabrane = True

    def set_id_in_vector(self, i):
        self.idINVector = i

    def get_live(self):
        return self.life

    def change_life(self, dist):
        self.life += dist

    def set_hidden(self, hidden):
        self.hidden = hidden

    def is_hidden(self):
        return self.hidden

    def trafiony_(self):
        self.trafiony = True

    # --- idStaticEvent wiring (setIDEvent) ---
    def set_id_event(self):
        from .tiled_map import TiledMap
        if self.idStaticEvent is None:
            return
        for i in range(len(TiledMap.spritesVector)):
            for u in range(len(self.idStaticEvent)):
                s = TiledMap.spritesVector[i]
                if s.get_id_in_static() == self.idStaticEvent[u] and self.idStaticEvent[u] > 0:
                    self.Event = s
                    return

    # --- update/draw (Sprite.update / draw) ---
    def update(self, elapsed_time, id_):
        if self.inMap:
            self.idINVector = id_
            self.allAnimationTime += elapsed_time
            self.update_me(elapsed_time, id_)
        # removal condition (life <= 0 OR trafiony)
        if self.life <= 0 or self.trafiony:
            from .tiled_map import TiledMap
            TiledMap.spritesForRemove.append(self)

    def draw(self, canvas, paint=None):
        from .tiled_map import TiledMap
        if self.inMap:
            if self.get_x() + self.width > 0 and self.get_x() < TiledMap.gm_canvas_w():
                self.inScreen = True
                self.draw_me(canvas)
                self.draw_more(canvas)
            else:
                self.inScreen = False

    def draw_me(self, canvas):
        from .images import LoadMapBitmap
        f = self._frame(self.idAnim)
        if f is not None:
            canvas.blit(f, (self.get_x(), self.get_y()))

    def draw_more(self, canvas):
        pass

    def init(self):
        self.init_me()
        self.initialized = True

    # abstract hooks
    def init_me(self):
        pass

    def update_me(self, elapsed_time, id_):
        pass
