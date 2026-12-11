"""Tiled — port of engine/sprite/Tiled.smali (static tile with collision rect).

Note the WATER_START (0x16=22) special case in the ctor: its collision area
starts h/4 lower and is 3/4 tall.
Coordinate accessors subtract the camera (pxM/pyM) and add startMapY.
"""


class Tiled:
    __slots__ = ('x', 'y', 'w', 'h', 'r', 'g', 'b', 'theid',
                 'colisionDestX', 'colisionDestY', 'colisionW', 'colisionH')

    def __init__(self, theid, posx, posy, w, h, r, g, b):
        self.x = -1
        self.w = 0
        self.y = -1
        self.h = 0
        self.colisionDestX = 0
        self.colisionDestY = 0
        self.colisionW = 0
        self.colisionH = 0
        self.theid = theid
        self.x = posx
        self.y = posy
        self.w = w
        self.h = h
        self.r = r
        self.g = g
        self.b = b
        self.colisionW = w
        self.colisionH = h
        # WATER_START: collision covers lower 3/4 of the tile
        if theid == 0x16:
            self.colisionDestY = h // 4
            self.colisionH = h - self.colisionDestY

    # --- getters (camera-relative) ---
    def get_x(self):
        from .tiled_map import TiledMap
        return int(self.x - TiledMap.pxM)

    def get_y(self):
        from .tiled_map import TiledMap
        return int(self.y - TiledMap.pyM + TiledMap.startMapY)

    def get_ob_y(self):
        return self.y

    def get_width(self):
        return self.w

    def get_height(self):
        return self.h

    def get_id(self):
        return self.theid

    def set_id(self, i):
        self.theid = i

    def get_colision_x(self):
        return self.get_x() + self.colisionDestX

    def get_colision_y(self):
        return self.get_y() + self.colisionDestY
