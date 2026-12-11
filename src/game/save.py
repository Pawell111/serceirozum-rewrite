"""Save/load system — port of engine/tools/DataStatic.smali + GameManager.loadJSON/saveJSON.

Original: one file per key under Android internal storage, content = one
DataInputStream.readUTF string. The port keeps identical KEYS and STRING VALUES
(e.g. "yes"/"no", "1") in a single JSON file at src/saves/data.json so the
equality checks in the game behave bit-for-bit identically.
Local-only, per project decision.
"""
import json
import os

# engine/tools/DataStatic.smali + StartActivty.onCreate defaults
SAVE_PATH = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'saves', 'data.json')

DEFAULTS = {
    'sfxon': 'yes',
    'musicon': 'yes',
    'musicid': '1',
    'dialon': 'yes',
    'zapiss': 'no',
    'nick': None,
    'levels': None,
}

_data = None


def _load_all():
    global _data
    if _data is None:
        if os.path.exists(SAVE_PATH):
            try:
                with open(SAVE_PATH, 'r', encoding='utf-8') as f:
                    _data = json.load(f)
            except (OSError, ValueError):
                _data = {}
        else:
            _data = {}
    return _data


def _save_all():
    os.makedirs(os.path.dirname(SAVE_PATH), exist_ok=True)
    with open(SAVE_PATH, 'w', encoding='utf-8') as f:
        json.dump(_load_all(), f, ensure_ascii=False, indent=1)


def write_defaults():
    """StartActivty.onCreate: write default settings keys if missing."""
    d = _load_all()
    for k, v in DEFAULTS.items():
        if k not in d or d[k] is None:
            if v is not None:
                d[k] = v
    _save_all()


def load_json(name):
    """DataStatic.loadJSON / GameManager.loadJSON — returns the stored string or None."""
    return _load_all().get(name)


def save_json(name, value):
    """DataStatic.saveJSON — stores one string value under key `name`."""
    d = _load_all()
    d[name] = value
    _save_all()
    return True


def if_file_exists(name):
    """DataStatic.ifFileExists (downloaded level/sprite cache check).

    In the original this checked internal-storage files downloaded from the
    dead server; offline port: bundled assets always exist, so True.
    """
    return True


# --- levels results ("wynik") ---------------------------------------------
# Levels.readLevels stores per-level score as a JSON-ish string under "levels".
# Original format (from Levels.smali): a JSONObject array [{"id":N,"wynik":S},..]

def load_levels_results():
    raw = load_json('levels')
    if not raw:
        return {}
    try:
        arr = json.loads(raw)
        return {int(e['id']): e.get('wynik') for e in arr}
    except (ValueError, KeyError, TypeError):
        return {}


def save_levels_results(results):
    """Store {level_id: wynik_string} back under 'levels'."""
    arr = [{'id': k, 'wynik': v} for k, v in results.items()]
    save_json('levels', json.dumps(arr, ensure_ascii=False))
