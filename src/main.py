#!/usr/bin/env python3
"""Serce i Rozum — pygame-ce port entry point.

Usage:
    python src/main.py            (from the repository root)

First run automatically derives src/assets + src/data tables from the
serceirozum_decomp/ decompilation shipped in this repo (see
prepare_assets.py); afterwards the game starts immediately.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

import prepare_assets  # noqa: E402

if not prepare_assets.ensure_assets():
    print('Asset preparation failed: missing serceirozum_decomp/ next to src/')
    sys.exit(1)

from game.main_loop import App  # noqa: E402


def main():
    App().run()


if __name__ == '__main__':
    main()
