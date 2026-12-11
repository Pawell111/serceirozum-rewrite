"""Binary .MAP parser — port of engine/map/LoadMAP.smali.

Format: byte0 = width (unsigned), byte1 = height (unsigned),
then w*h bytes of TILE ids, then w*h bytes of MASK ids.
initTileds: rows of Tiled(theid, x, y, w, h) — no FLOOR extras.
initMask: like initTileds, but appends one extra FLOOR(id=4) Tiled per row
and records every mask id > 3 into idForLoading (bitmap load list).
"""
from .tiled import Tiled


class LoadMAP:
    data = None
    idForLoading = []

    @staticmethod
    def unsigned_byte_to_int(b):
        return b & 0xFF

    @classmethod
    def load_map(cls, file_name):
        import os
        path = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                            'data', file_name)
        with open(path, 'rb') as f:
            cls.data = f.read()

    @classmethod
    def get_nr_w(cls):
        return cls.unsigned_byte_to_int(cls.data[0])

    @classmethod
    def get_nr_h(cls):
        return cls.unsigned_byte_to_int(cls.data[1])

    @classmethod
    def init_tileds(cls, w, h):
        """Rows of tiles layer. Returns list of rows of Tiled."""
        wt = cls.get_nr_w()
        ht = cls.get_nr_h()
        tileds = []
        row = []
        px, py = 0, 0
        x = 2
        while x < wt * ht + 2:
            datax = cls.unsigned_byte_to_int(cls.data[x])
            row.append(Tiled(datax, px * w, py * h, w, h, 0, 0, 0xFF))
            px += 1
            if px == wt:
                tileds.append(row)
                row = []
                px = 0
                py += 1
            x += 1
        return tileds

    @classmethod
    def init_mask(cls, w, h):
        """Mask layer + trailing FLOOR per row; fills idForLoading."""
        wt = cls.get_nr_w()
        ht = cls.get_nr_h()
        tileds = []
        temp = []
        px, py = 0, 0
        cls.idForLoading = []
        x = wt * ht + 2
        while x < len(cls.data):
            datax = cls.unsigned_byte_to_int(cls.data[x])
            temp.append(Tiled(datax, px * w, py * h, w, h, 0, 0, 0xFF))
            # record ids > 3 for bitmap loading
            is_known = datax in cls.idForLoading
            if not is_known and datax > 3:
                cls.idForLoading.append(datax)
            px += 1
            if px == wt:
                # extra FLOOR tile at end of every mask row (original quirk)
                temp.append(Tiled(4, px * w, py * h, w, h, 0, 0, 0xFF))
                tileds.append(temp)
                temp = []
                px = 0
                py += 1
            x += 1
        return tileds
