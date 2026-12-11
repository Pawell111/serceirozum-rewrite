#!/usr/bin/env python3
"""prepare_assets.py — one-time asset bootstrap for the Serce i Rozum port.

Derives the runtime asset tree from the apktool decompilation that ships in
this repository (serceirozum_decomp/), so no binary assets need to be
committed twice:

  serceirozum_decomp/res/drawable-nodpi-v4/*.png -> src/assets/img/     (game art, raw px)
  serceirozum_decomp/res/drawable-hdpi-v4/*.png   -> src/assets/img/ui/ (UI art, 1:1 logical px)
  serceirozum_decomp/res/raw/*.wav                -> src/assets/audio/
  serceirozum_decomp/assets/level_*|map*.MAP|sprite_def|levels -> src/data/
  + generated JSON tables parsed from smali (resource_ids, my_bitmaps,
    serce/rozum frame strips)

main.py calls ensure_assets() automatically; running this file directly does
the same and prints a report. Idempotent: existing files are kept.
"""
import json
import os
import re
import shutil
import sys

SRC = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(SRC)
DECOMP = os.path.join(REPO, 'serceirozum_decomp')
SMALI = os.path.join(DECOMP, 'smali', 'engine')

IMG = os.path.join(SRC, 'assets', 'img')
IMG_UI = os.path.join(SRC, 'assets', 'img', 'ui')
AUDIO = os.path.join(SRC, 'assets', 'audio')
DATA = os.path.join(SRC, 'data')


def _copytree_flat(src_dir, dst_dir, exts):
    n = 0
    if not os.path.isdir(src_dir):
        return 0
    os.makedirs(dst_dir, exist_ok=True)
    for fn in os.listdir(src_dir):
        if fn.lower().endswith(exts):
            dst = os.path.join(dst_dir, fn)
            if not os.path.exists(dst):
                shutil.copy2(os.path.join(src_dir, fn), dst)
                n += 1
    return n


def _copy_assets_data():
    n = 0
    os.makedirs(DATA, exist_ok=True)
    src_assets = os.path.join(DECOMP, 'assets')
    for fn in os.listdir(src_assets):
        if re.match(r'(level_\d+|map\d+\.MAP|sprite_def|levels)$', fn):
            dst = os.path.join(DATA, fn)
            if not os.path.exists(dst):
                shutil.copy2(os.path.join(src_assets, fn), dst)
                n += 1
    return n


def parse_resource_ids():
    """R$drawable / R$raw field constants -> resource_ids.json."""
    out = {}
    for cls, name in [('game/R$drawable.smali', 'drawable'),
                      ('game/R$raw.smali', 'raw')]:
        table = {}
        path = os.path.join(SMALI, cls)
        with open(path, encoding='utf-8') as f:
            for line in f:
                m = re.match(
                    r'\.field public static final (\w+):I = (0x[0-9a-f]+)',
                    line)
                if m:
                    table[m.group(1)] = int(m.group(2), 16)
        out[name] = table
    with open(os.path.join(DATA, 'resource_ids.json'), 'w',
              encoding='utf-8') as f:
        json.dump(out, f, indent=1)
    return out


def parse_mybitmaps():
    """LevelDef.<clinit> MyBitmap rows -> my_bitmaps.json."""
    src = open(os.path.join(SMALI, 'cache', 'LevelDef.smali'),
               encoding='utf-8').read()
    clinit = src[src.index('.method static constructor <clinit>'):
                 src.index('.method public static LoadFile')]
    cur = {}
    rows = []
    for line in clinit.splitlines():
        line = line.strip()
        m = re.match(r'const(?:/\w+)? v(\d+), (-?(?:0x[0-9a-f]+|\d+))$', line)
        if m:
            cur[int(m.group(1))] = (int(m.group(2), 16)
                                    if m.group(2).startswith('0x')
                                    else int(m.group(2)))
        m = re.match(r'const-string v(\d+), "(.*)"$', line)
        if m:
            cur['s' + m.group(1)] = m.group(2)
        m = re.match(
            r'invoke-direct \{v(\d+), v(\d+), v(\d+), v(\d+), v(\d+)\}, '
            r'Lengine/cache/MyBitmap;-><init>\(IILjava/lang/String;I\)V$',
            line)
        if m:
            v = [int(x) for x in m.groups()]
            rows.append({'countW': cur[v[1]], 'countH': cur[v[2]],
                         'file': cur.get('s' + str(v[3])), 'id': cur[v[4]]})
    with open(os.path.join(DATA, 'my_bitmaps.json'), 'w',
              encoding='utf-8') as f:
        json.dump(rows, f, indent=1)
    return rows


def parse_player_frames(res, method_sig, out_name):
    """LoadMapBitmap.initSerce/initRozum frame lists -> JSON table."""
    src = open(os.path.join(SMALI, 'cache', 'LoadMapBitmap.smali'),
               encoding='utf-8').read()
    seg = src[src.index(method_sig):]
    seg = seg[:seg.index('.end method')]
    draw = {v: k for k, v in res['drawable'].items()}   # id -> name
    cur = {}
    frames = []
    for line in seg.splitlines():
        line = line.strip()
        m = re.match(r'const(?:/\w+)? v(\d+), (0x[0-9a-f]+)$', line)
        if m:
            cur[int(m.group(1))] = int(m.group(2), 16)
        m = re.match(
            r'invoke-direct \{v\d+, v(\d+), v(\d+), v(\d+)\}, '
            r'Lengine/cache/MyBitmap;-><init>\(III\)V$', line)
        if m:
            v = [int(x) for x in m.groups()]
            res_id = cur[v[0]]
            frames.append({'file': draw.get(res_id, hex(res_id)),
                           'res': res_id,
                           'countW': cur[v[1]], 'countH': cur[v[2]]})
    with open(os.path.join(DATA, out_name), 'w', encoding='utf-8') as f:
        json.dump(frames, f, indent=1)
    return frames


def ensure_assets(force=False):
    """Build src/assets + src/data from the decomp if missing. Returns True
    when the game's data is available afterwards."""
    have_ids = (os.path.exists(os.path.join(DATA, 'resource_ids.json'))
                and os.path.exists(os.path.join(DATA, 'my_bitmaps.json'))
                and os.path.exists(os.path.join(DATA, 'serce_frames.json'))
                and os.path.exists(os.path.join(DATA, 'rozum_frames.json')))
    have_maps = os.path.exists(os.path.join(DATA, 'map0.MAP'))
    have_img = os.path.isdir(IMG) and len(os.listdir(IMG)) > 100
    have_ui = os.path.isdir(IMG_UI) and len(os.listdir(IMG_UI)) > 50
    have_audio = os.path.isdir(AUDIO) and len(os.listdir(AUDIO)) > 50
    if (have_ids and have_maps and have_img and have_ui and have_audio
            and not force):
        return True
    if not os.path.isdir(DECOMP):
        print('[prepare_assets] serceirozum_decomp/ not found next to src/ '
              '- cannot derive assets.')
        return False
    os.makedirs(DATA, exist_ok=True)
    n_data = _copy_assets_data()
    res = parse_resource_ids()
    parse_mybitmaps()
    parse_player_frames(res, '.method public static initSerce',
                        'serce_frames.json')
    parse_player_frames(res, '.method public static initRozum',
                        'rozum_frames.json')
    n_img = _copytree_flat(os.path.join(DECOMP, 'res', 'drawable-nodpi-v4'),
                           IMG, ('.png',))
    n_ui = _copytree_flat(os.path.join(DECOMP, 'res', 'drawable-hdpi-v4'),
                          IMG_UI, ('.png',))
    n_audio = _copytree_flat(os.path.join(DECOMP, 'res', 'raw'), AUDIO,
                             ('.wav',))
    print('[prepare_assets] derived: %d game art, %d ui art, %d audio, '
          '%d data files (%d drawables, %d raws mapped)'
          % (n_img, n_ui, n_audio, n_data,
             len(res['drawable']), len(res['raw'])))
    return True


if __name__ == '__main__':
    ok = ensure_assets(force='--force' in sys.argv)
    sys.exit(0 if ok else 1)
