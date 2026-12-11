"""PanelImages — small helper providing UI bitmaps by R.drawable id or name
(the port equivalent of decodeResource with density-scaled hdpi options)."""
import os

import pygame

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
IMG_UI = os.path.join(ROOT, 'assets', 'img', 'ui')

import json
with open(os.path.join(ROOT, 'data', 'resource_ids.json'), 'r', encoding='utf-8') as _f:
    _RES = json.load(_f)
_NAME2ID = _RES['drawable']
_ID2NAME = {v: k for k, v in _NAME2ID.items()}

_cache = {}


class PanelImages:
    @staticmethod
    def get_ui_by_id(res_id):
        return PanelImages.get_ui(_ID2NAME.get(res_id, ''))

    @staticmethod
    def _scale(surf, size):
        """Cached smooth scale to (w, h); returns original on error."""
        if surf is None:
            return None
        if surf.get_size() == size:
            return surf
        key = (id(surf), size)
        if key in _cache:
            return _cache[key]
        scaled = pygame.transform.scale(surf, size)
        _cache[key] = scaled
        return scaled

    @staticmethod
    def get_ui(name):
        if name in _cache:
            return _cache[name]
        path = os.path.join(IMG_UI, name + '.png')
        if not os.path.exists(path):
            _cache[name] = None
            return None
        try:
            surf = pygame.image.load(path).convert_alpha()
        except pygame.error:
            try:
                surf = pygame.image.load(path)
            except pygame.error:
                _cache[name] = None
                return None
        _cache[name] = surf
        return surf
