"""engine/cache/StaticIDMap.smali port — master id constants. Values verbatim."""
# Source: serceirozum_decomp/smali/engine/cache/StaticIDMap.smali


class StaticIDMap:
    # --- actions (touchAction codes) ---
    NONE = 0
    LEFT = 1
    RIGHT = 2
    DOWN = 3
    UP = 4
    ENTER = 5
    UP_RIGHT = 6
    UP_LEFT = 7
    DOWN_LEFT = 8
    DOWN_RIGHT = 9
    FIRE = 0xA
    DOWN_OR_UP = 0xB
    LEFT_OR_RIGHT = 0xC

    # --- align codes (sprite_def "align") ---
    Align_DOWN = 1
    Align_UP = 2
    Align_LEFT = 3
    Align_RIGHT = 4

    DeadZone = 3

    # --- tiles / mask ids ---
    SERCE = 1
    ROZUM = 2
    FLOOR = 4
    LADER = 6
    END_LADER = 0xA
    END_LINE = 0xC
    AMORTIZATION_FALL = 0x1A
    POWER_JUMP = 0x1B
    WATER_START = 0x16
    WATER = 0x17
    NO_MOVE = 5
    NO_MOVE_PLATFORM = 0x15
    SLOW_MOVE_IN_RIGHT = 0x18
    SPEED_MOVE = 0x19
    LINE_RED = 0x10
    LINE_GREEN = 0x11
    LINE_BLUE = 0x12
    LINE_YELOW = 0x13
    LINE = 0xB

    # --- levers / computers / buttons (dzwignia, komputerek, przycisk) ---
    DzwigniaCzerwona = 0x1E
    DzwigniaZielona = 0x1F
    DzwigniaNiebeiska = 0x20
    DzwigniaZolta = 0x21
    KomputerekCzerwony = 0x22
    KomputerekZielony = 0x23
    KomputerekNiebieski = 0x24
    KomputerekZolty = 0x25
    ButtonCzerwony = 0x26
    ButtonZielony = 0x27
    ButtonNiebieski = 0x28
    ButtonZolty = 0x29
    AlternatorCzerwony = 0x2A

    # --- level ends ---
    END_MAP = 0x2E
    END_MAP_PHONE = 0x2F
    END_MAP_PORK = 0x30
    END_MAP_LIVE_BOX = 0x31
    END_MAP_TV = 0x32
    END_MAP_51 = 0x33
    END_MAP_52 = 0x34
    END_MAP_53 = 0x35
    END_MAP_54 = 0x36
    END_MAP_55 = 0x37
    END_MAP_56 = 0x38
    END_MAP_57 = 0x39
    END_MAP_58 = 0x3A
    END_MAP_59 = 0x3B

    # --- interactive objects ---
    THING_LIGHT_3 = 0x43
    THING_LIGHT_4 = 0x44
    THING_LIGHT_5 = 0x45
    BOX_1 = 0x3C
    BOX_SMALL = 0x42
    GAZ = 0x50
    LAPTOP = 0x8E
    MASKOTKA_SERCA = 0x8F
    MASKOTKA_ROZUMU = 0x90
    PAKIET_TV_HD_1 = 0x91
    PAKIET_TV_HD_2 = 0x92
    PAKIET_TV_HD_3 = 0x93
    PLANY_TELEFONICZNE_1 = 0x94
    PLANY_TELEFONICZNE_2 = 0x95
    PLANY_TELEFONICZNE_3 = 0x96
    PLANY_TELEFONICZNE_4 = 0x97
    FUNPACK_HD_1 = 0x98
    FUNPACK_HD_2 = 0x99
    FUNPACK_HD_3 = 0x9A
    GWIAZDA = 0x9B
    DO_ZBIERANIA_156 = 0x9C
    DO_ZBIERANIA_157 = 0x9D
    DO_ZBIERANIA_158 = 0x9E
    DO_ZBIERANIA_159 = 0x9F
    DO_ZBIERANIA_160 = 0xA0
    DO_ZBIERANIA_161 = 0xA1
    DO_ZBIERANIA_162 = 0xA2
    DO_ZBIERANIA_163 = 0xA3
    DO_ZBIERANIA_164 = 0xA4
    DO_ZBIERANIA_165 = 0xA5
    DO_ZBIERANIA_166 = 0xA6
    DO_ZBIERANIA_167 = 0xA7
    DO_ZBIERANIA_168 = 0xA8
    DO_ZBIERANIA_169 = 0xA9
    ELEMENT_173 = 0xAD
    ELEMENT_174 = 0xAE
    ELEMENT_175 = 0xAF
    TELEFON_172 = 0xAC
    Napis_wyjscie = 0xAB
    Pulsujaca_strzalka = 0xAA
    TEXT_176 = 0xB0
    TEXT_177 = 0xB1
    TEXT_178 = 0xB2
    TEXT_179 = 0xB3
    TEXT_180 = 0xB4
    TEXT_181_SERCE = 0xB5
    TEXT_182_SERCE = 0xB6
    TEXT_183_SERCE = 0xB7
    TEXT_184_ROZUM = 0xB8
    TEXT_185_ROZUM = 0xB9
    TEXT_186_ROZUM = 0xBA

    # --- keys / locks ---
    Kluczyk_Czerwony = 0x7A
    Kluczyk_Zielony = 0x7B
    Kluczyk_Niebieski = 0x7C
    Kluczyk_Zolty = 0x7D
    Number_0 = 0x85

    # --- platforms / czajnik / sejf / krata ---
    Platforma_pionowa_czerwona = 0x5E
    Platforma_pionowa_zielona = 0x5F
    Platforma_pionowa_niebieska = 0x60
    Platforma_pionowa_zolta = 0x61
    Czajnik_czerwony = 0x62
    Czajnik_zielony = 0x63
    Platforma_pozioma_czerwona = 0x69
    Platforma_pozioma_zielona = 0x6A
    Platforma_pozioma_niebieska = 0x6B
    Platforma_pozioma_zolta = 0x6C
    Sejf_czerwony = 0x6D
    Sejf_zielony = 0x6E
    Sejf_niebieski = 0x6F
    Sejf_zolty = 0x70
    Krata_czerwona = 0x72
    Krata_zielona = 0x73
    Krata_niebieska = 0x74
    Krata_zolta = 0x75
    Krata_niska_czerwona = 0x76
    Krata_niska_zielona = 0x77
    Krata_niska_niebieska = 0x78
    Krata_niska_zolta = 0x79

    # --- enemies ---
    SLIMAK_1 = 0xC0
    SLIMAK_2 = 0xC1
    OKO_1 = 0xC2
    OKO_2 = 0xC3
    ROBOT_CZERWONY = 0xC4
    PTAK_1 = 0xBE
    PTAK_2 = 0xBF
    STRZELNICA_PIONOWA_UP = 0xC8
    STRZELNICA_PIONOWA_DOWN = 0xC9
    STRZELNICA_POZIOMA_RIGHT = 0xCA
    STRZELNICA_POZIOMA_LEFT = 0xCB

    # --- generated (runtime-loaded) sprite ids (10000+) ---
    Lancuch = 0x2710
    LancuchPlatforma = 0x2711
    SwiatloCzerwone = 0x2712
    SwiatloZielone = 0x2713
    SwiatloNiebieskie = 0x2714
    SejfBg = 0x2715
    KlodkaCzerwona = 0x2716
    KlodkaZielone = 0x2717
    KlodkaNiebieskie = 0x2718
    KlodkaZolta = 0x2719
    StrzalaFire = 0x271A
    StrzalaJajo = 0x271B
    Sluz = 0x271C
    Wykalaczka_poziom = 0x271D
    Wykalaczka_pion = 0x271E
    lina = 0x271F
    zeroMini = 0x2724
    CzajnikRight = 0x2722
    miniKeyCzerwony = 0x272E
    miniKeyZielony = 0x272F
    miniKeyNiebieski = 0x2730
    miniKeyZolty = 0x2731

    # keypad values per position (NumberVal[9] from <clinit>)
    NumberVal = [8, 0, 1, 5, 0, 5, 5, 0, 5]

    # --- runtime state ---
    eventStartGame = None   # Integer
    platny = False
    idJson = None           # Integer
