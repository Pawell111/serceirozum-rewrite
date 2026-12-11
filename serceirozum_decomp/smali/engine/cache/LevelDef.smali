.class public Lengine/cache/LevelDef;
.super Ljava/lang/Object;
.source "LevelDef.java"


# static fields
.field public static ArraySpritesDef:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Lengine/cache/SpriteDef;",
            ">;"
        }
    .end annotation
.end field

.field public static final FLAG_ACTIVE_PLAYER:Ljava/lang/String; = "activePlayer"

.field public static final FLAG_ALIGN:Ljava/lang/String; = "align"

.field public static final FLAG_BIG:Ljava/lang/String; = "big"

.field public static final FLAG_BKG:Ljava/lang/String; = "bkg"

.field public static final FLAG_COLLECT:Ljava/lang/String; = "collect"

.field public static final FLAG_COUNT_FRAME_H:Ljava/lang/String; = "countFrameH"

.field public static final FLAG_COUNT_FRAME_W:Ljava/lang/String; = "countFrameW"

.field public static final FLAG_ENABLE:Ljava/lang/String; = "enable"

.field public static final FLAG_END:Ljava/lang/String; = "end"

.field public static final FLAG_FILE:Ljava/lang/String; = "file"

.field public static final FLAG_ID:Ljava/lang/String; = "id"

.field public static final FLAG_LEVEL_ID:Ljava/lang/String; = "levelId"

.field public static final FLAG_MASK:Ljava/lang/String; = "mask"

.field public static final FLAG_MASK_ID:Ljava/lang/String; = "maskId"

.field public static final FLAG_MEDIUM:Ljava/lang/String; = "medium"

.field public static final FLAG_MUSIC:Ljava/lang/String; = "music"

.field public static final FLAG_SMALL:Ljava/lang/String; = "small"

.field public static final FLAG_SPRITES_FILE:Ljava/lang/String; = "spritesFile"

.field public static final FLAG_TEXT:Ljava/lang/String; = "text"

.field public static final FLAG_TEXTS:Ljava/lang/String; = "texts"

.field public static final FLAG_TILES:Ljava/lang/String; = "tiles"

.field public static final FLAG_TILES_SIZE:Ljava/lang/String; = "tileSize"

.field public static final FLAG_TYPE:Ljava/lang/String; = "type"

.field public static final FLAG_VSMALL:Ljava/lang/String; = "vsmall"

.field public static final LEVEL_NAME:Ljava/lang/String; = "level_"

.field public static final MAP_NAME:Ljava/lang/String; = "map"

.field public static final TAG:Ljava/lang/String; = "LevelDef"

.field public static activePlayer:Ljava/lang/Integer;

.field public static bkg:Ljava/lang/String;

.field public static dataLevel:Ljava/lang/String;

.field public static dataSprites:Ljava/lang/String;

.field public static end:Lengine/cache/End;

.field public static hashAlign:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static levelID:Ljava/lang/Integer;

.field public static music:Ljava/lang/String;

.field public static final myBitmaps:[[Lengine/cache/MyBitmap;

.field public static spritesFile:Ljava/lang/String;

.field public static texts:Lengine/cache/Texts;

.field public static tileSize:Lengine/cache/TileSize;

.field public static tiles:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .prologue
    const/4 v10, 0x4

    const/4 v9, 0x2

    const/4 v0, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 44
    sput-object v0, Lengine/cache/LevelDef;->levelID:Ljava/lang/Integer;

    sput-object v0, Lengine/cache/LevelDef;->activePlayer:Ljava/lang/Integer;

    .line 45
    sput-object v0, Lengine/cache/LevelDef;->bkg:Ljava/lang/String;

    sput-object v0, Lengine/cache/LevelDef;->tiles:Ljava/lang/String;

    sput-object v0, Lengine/cache/LevelDef;->music:Ljava/lang/String;

    sput-object v0, Lengine/cache/LevelDef;->spritesFile:Ljava/lang/String;

    .line 46
    sput-object v0, Lengine/cache/LevelDef;->dataLevel:Ljava/lang/String;

    sput-object v0, Lengine/cache/LevelDef;->dataSprites:Ljava/lang/String;

    .line 47
    sput-object v0, Lengine/cache/LevelDef;->tileSize:Lengine/cache/TileSize;

    .line 48
    sput-object v0, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    .line 49
    sput-object v0, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    .line 50
    sput-object v0, Lengine/cache/LevelDef;->hashAlign:Ljava/util/HashMap;

    .line 51
    sput-object v0, Lengine/cache/LevelDef;->texts:Lengine/cache/Texts;

    .line 250
    const/16 v0, 0x1b

    new-array v0, v0, [[Lengine/cache/MyBitmap;

    .line 251
    new-array v1, v7, [Lengine/cache/MyBitmap;

    new-instance v2, Lengine/cache/MyBitmap;

    const-string v3, "strzala"

    const/16 v4, 0x271a

    invoke-direct {v2, v7, v7, v3, v4}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v2, v1, v8

    aput-object v1, v0, v8

    .line 252
    new-array v1, v7, [Lengine/cache/MyBitmap;

    new-instance v2, Lengine/cache/MyBitmap;

    const-string v3, "klodka_zolta"

    const/16 v4, 0x2719

    invoke-direct {v2, v7, v7, v3, v4}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v2, v1, v8

    aput-object v1, v0, v7

    .line 253
    new-array v1, v7, [Lengine/cache/MyBitmap;

    new-instance v2, Lengine/cache/MyBitmap;

    const-string v3, "klodka_zielona"

    const/16 v4, 0x2717

    invoke-direct {v2, v7, v7, v3, v4}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v2, v1, v8

    aput-object v1, v0, v9

    const/4 v1, 0x3

    .line 254
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "klodka_niebieska"

    const/16 v5, 0x2718

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    .line 255
    new-array v1, v7, [Lengine/cache/MyBitmap;

    new-instance v2, Lengine/cache/MyBitmap;

    const-string v3, "klodka_czerwona"

    const/16 v4, 0x2716

    invoke-direct {v2, v7, v7, v3, v4}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v2, v1, v8

    aput-object v1, v0, v10

    const/4 v1, 0x5

    .line 256
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const/4 v4, 0x6

    const-string v5, "sejf_bg"

    const/16 v6, 0x2715

    invoke-direct {v3, v4, v7, v5, v6}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 257
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "swiatlo_niebieskie"

    const/16 v5, 0x2714

    invoke-direct {v3, v9, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 258
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "swiatlo_zielone"

    const/16 v5, 0x2713

    invoke-direct {v3, v9, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 259
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "swiatlo_czerwone"

    const/16 v5, 0x2712

    invoke-direct {v3, v9, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 260
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "swiatlo_zolte"

    const/16 v5, 0x2721

    invoke-direct {v3, v9, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 261
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "czajnik_up"

    const/16 v5, 0x2710

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 262
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "platforma_poziom_up"

    const/16 v5, 0x2711

    invoke-direct {v3, v9, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 266
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const/16 v4, 0xa

    const-string v5, "slimak"

    const/16 v6, 0xc0

    invoke-direct {v3, v4, v7, v5, v6}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 267
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "jajko"

    const/16 v5, 0x271b

    invoke-direct {v3, v10, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 268
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const/4 v4, 0x5

    const-string v5, "sluz"

    const/16 v6, 0x271c

    invoke-direct {v3, v4, v7, v5, v6}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 269
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "wykalaczka_poziom"

    const/16 v5, 0x271d

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 270
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "wykalaczka_pion"

    const/16 v5, 0x271e

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 271
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "platforma_pionowa_up"

    const/16 v5, 0x271f

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 273
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "czajnik_right"

    const/16 v5, 0x2722

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 275
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "zero_mini"

    const/16 v5, 0x2724

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 276
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "jeden_mini"

    const/16 v5, 0x2725

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 280
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "piec_mini"

    const/16 v5, 0x2729

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 283
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "osiem_mini"

    const/16 v5, 0x272c

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 285
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "kluczyk_czerwony_mini"

    const/16 v5, 0x272e

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 286
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "kluczyk_niebieski_mini"

    const/16 v5, 0x2730

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 287
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "kluczyk_zielony_mini"

    const/16 v5, 0x272f

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 288
    new-array v2, v7, [Lengine/cache/MyBitmap;

    new-instance v3, Lengine/cache/MyBitmap;

    const-string v4, "kluczyk_zolty_mini"

    const/16 v5, 0x2731

    invoke-direct {v3, v7, v7, v4, v5}, Lengine/cache/MyBitmap;-><init>(IILjava/lang/String;I)V

    aput-object v3, v2, v8

    aput-object v2, v0, v1

    .line 250
    sput-object v0, Lengine/cache/LevelDef;->myBitmaps:[[Lengine/cache/MyBitmap;

    .line 288
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static LoadFile(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .locals 9
    .param p0, "fileName"    # Ljava/lang/String;
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 209
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    invoke-virtual {v7, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 210
    .local v2, "is":Ljava/io/InputStream;
    const-string v5, ""

    .line 211
    .local v5, "result":Ljava/lang/String;
    const/4 v6, 0x1

    .line 212
    .local v6, "start":Z
    const/4 v4, 0x0

    .line 213
    .local v4, "offset":I
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 214
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    const/16 v7, 0x400

    new-array v1, v7, [B

    .line 216
    .local v1, "buffer":[B
    :goto_0
    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .local v3, "n":I
    const/4 v7, -0x1

    if-ne v3, v7, :cond_0

    .line 224
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 226
    const-string v7, "UTF8"

    invoke-virtual {v0, v7}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 227
    return-object v5

    .line 218
    :cond_0
    if-eqz v6, :cond_1

    const/4 v7, 0x0

    aget-byte v7, v1, v7

    const/16 v8, -0x11

    if-ne v7, v8, :cond_1

    const/4 v7, 0x1

    aget-byte v7, v1, v7

    const/16 v8, -0x45

    if-ne v7, v8, :cond_1

    const/4 v7, 0x2

    aget-byte v7, v1, v7

    const/16 v8, -0x41

    if-ne v7, v8, :cond_1

    .line 219
    const/4 v4, 0x3

    .line 220
    :cond_1
    sub-int v7, v3, v4

    invoke-virtual {v0, v1, v4, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 221
    const/4 v6, 0x0

    .line 222
    const/4 v4, 0x0

    goto :goto_0
.end method

.method public static loadLevelDef(ILandroid/content/Context;)Z
    .locals 10
    .param p0, "i"    # I
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v5, 0x0

    .line 57
    const/4 v6, 0x0

    sput-object v6, Lengine/cache/LevelDef;->dataLevel:Ljava/lang/String;

    .line 59
    :try_start_0
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "level_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p1}, Lengine/cache/LevelDef;->LoadFile(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lengine/cache/LevelDef;->dataLevel:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    :goto_0
    sget-object v6, Lengine/cache/LevelDef;->dataLevel:Ljava/lang/String;

    if-nez v6, :cond_1

    .line 67
    :try_start_1
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "level_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p1}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lengine/cache/LevelDef;->dataLevel:Ljava/lang/String;

    .line 69
    sget-object v6, Lengine/cache/LevelDef;->dataLevel:Ljava/lang/String;

    if-eqz v6, :cond_0

    .line 70
    sget-object v6, Lengine/cache/LevelDef;->dataLevel:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-result v6

    if-nez v6, :cond_1

    .line 167
    :cond_0
    :goto_1
    return v5

    .line 60
    :catch_0
    move-exception v1

    .line 61
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 74
    .end local v1    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v1

    .line 75
    .restart local v1    # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 81
    .end local v1    # "e":Ljava/io/IOException;
    :cond_1
    :try_start_2
    new-instance v2, Lorg/json/JSONObject;

    sget-object v6, Lengine/cache/LevelDef;->dataLevel:Ljava/lang/String;

    invoke-direct {v2, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 83
    .local v2, "tempDataJson":Lorg/json/JSONObject;
    const-string v6, "levelId"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sput-object v6, Lengine/cache/LevelDef;->levelID:Ljava/lang/Integer;

    .line 84
    const-string v6, "activePlayer"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    sput-object v6, Lengine/cache/LevelDef;->activePlayer:Ljava/lang/Integer;

    .line 85
    const-string v6, "bkg"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lengine/cache/LevelDef;->bkg:Ljava/lang/String;

    .line 86
    const-string v6, "tiles"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lengine/cache/LevelDef;->tiles:Ljava/lang/String;

    .line 87
    const-string v6, "music"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lengine/cache/LevelDef;->music:Ljava/lang/String;

    .line 88
    const-string v6, "spritesFile"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lengine/cache/LevelDef;->spritesFile:Ljava/lang/String;

    .line 91
    new-instance v6, Lengine/cache/TileSize;

    invoke-direct {v6}, Lengine/cache/TileSize;-><init>()V

    sput-object v6, Lengine/cache/LevelDef;->tileSize:Lengine/cache/TileSize;

    .line 92
    sget-object v6, Lengine/cache/LevelDef;->tileSize:Lengine/cache/TileSize;

    const-string v7, "tileSize"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "big"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iput-object v7, v6, Lengine/cache/TileSize;->big:Ljava/lang/Integer;

    .line 93
    sget-object v6, Lengine/cache/LevelDef;->tileSize:Lengine/cache/TileSize;

    const-string v7, "tileSize"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "medium"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iput-object v7, v6, Lengine/cache/TileSize;->medium:Ljava/lang/Integer;

    .line 94
    sget-object v6, Lengine/cache/LevelDef;->tileSize:Lengine/cache/TileSize;

    const-string v7, "tileSize"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "small"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iput-object v7, v6, Lengine/cache/TileSize;->small:Ljava/lang/Integer;

    .line 95
    sget-object v6, Lengine/cache/LevelDef;->tileSize:Lengine/cache/TileSize;

    const-string v7, "tileSize"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "vsmall"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iput-object v7, v6, Lengine/cache/TileSize;->vsmall:Ljava/lang/Integer;

    .line 98
    new-instance v6, Lengine/cache/End;

    invoke-direct {v6}, Lengine/cache/End;-><init>()V

    sput-object v6, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    .line 99
    sget-object v6, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    const-string v7, "end"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "maskId"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iput-object v7, v6, Lengine/cache/End;->maskId:Ljava/lang/Integer;

    .line 100
    sget-object v6, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    const-string v7, "end"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "type"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iput-object v7, v6, Lengine/cache/End;->type:Ljava/lang/Integer;

    .line 102
    sget-object v6, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, v6, Lengine/cache/End;->collect:Ljava/util/ArrayList;

    .line 103
    const/4 v0, 0x0

    .local v0, "c":I
    :goto_2
    const-string v6, "end"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "collect"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lt v0, v6, :cond_4

    .line 107
    sget-object v6, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, v6, Lengine/cache/End;->enable:Ljava/util/ArrayList;

    .line 108
    const/4 v0, 0x0

    :goto_3
    const-string v6, "end"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "enable"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lt v0, v6, :cond_5

    .line 112
    new-instance v6, Lengine/cache/Texts;

    invoke-direct {v6}, Lengine/cache/Texts;-><init>()V

    sput-object v6, Lengine/cache/LevelDef;->texts:Lengine/cache/Texts;

    .line 113
    sget-object v6, Lengine/cache/LevelDef;->texts:Lengine/cache/Texts;

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    iput-object v7, v6, Lengine/cache/Texts;->texts:Ljava/util/HashMap;

    .line 114
    const-string v6, "texts"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 115
    const/4 v0, 0x0

    :goto_4
    const-string v6, "texts"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_3

    move-result v6

    if-lt v0, v6, :cond_6

    .line 126
    :cond_2
    :try_start_3
    sget-object v6, Lengine/cache/LevelDef;->spritesFile:Ljava/lang/String;

    invoke-static {v6, p1}, Lengine/tools/DataStatic;->loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lengine/cache/LevelDef;->dataSprites:Ljava/lang/String;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3

    .line 133
    :try_start_4
    sget-object v6, Lengine/cache/LevelDef;->dataSprites:Ljava/lang/String;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_3

    if-nez v6, :cond_3

    .line 135
    :try_start_5
    sget-object v6, Lengine/cache/LevelDef;->spritesFile:Ljava/lang/String;

    invoke-static {v6, p1}, Lengine/cache/LevelDef;->LoadFile(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lengine/cache/LevelDef;->dataSprites:Ljava/lang/String;
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_3

    .line 142
    :cond_3
    :try_start_6
    new-instance v3, Lorg/json/JSONObject;

    sget-object v6, Lengine/cache/LevelDef;->dataSprites:Ljava/lang/String;

    invoke-direct {v3, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 143
    .local v3, "tempDataSpritesJson":Lorg/json/JSONObject;
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    sput-object v6, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    .line 144
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    sput-object v6, Lengine/cache/LevelDef;->hashAlign:Ljava/util/HashMap;

    .line 145
    const/4 v0, 0x0

    :goto_5
    const-string v6, "mask"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lt v0, v6, :cond_7

    .line 167
    const/4 v5, 0x1

    goto/16 :goto_1

    .line 104
    .end local v3    # "tempDataSpritesJson":Lorg/json/JSONObject;
    :cond_4
    sget-object v6, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v6, v6, Lengine/cache/End;->collect:Ljava/util/ArrayList;

    const-string v7, "end"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "collect"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    .line 109
    :cond_5
    sget-object v6, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v6, v6, Lengine/cache/End;->enable:Ljava/util/ArrayList;

    const-string v7, "end"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "enable"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_3

    .line 118
    :cond_6
    sget-object v6, Lengine/cache/LevelDef;->texts:Lengine/cache/Texts;

    iget-object v6, v6, Lengine/cache/Texts;->texts:Ljava/util/HashMap;

    const-string v7, "texts"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "id"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "texts"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-virtual {v8, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "text"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_4

    .line 127
    :catch_2
    move-exception v1

    .line 129
    .restart local v1    # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_3

    goto/16 :goto_1

    .line 158
    .end local v0    # "c":I
    .end local v1    # "e":Ljava/io/IOException;
    .end local v2    # "tempDataJson":Lorg/json/JSONObject;
    :catch_3
    move-exception v1

    .line 159
    .local v1, "e":Lorg/json/JSONException;
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    goto/16 :goto_1

    .line 136
    .end local v1    # "e":Lorg/json/JSONException;
    .restart local v0    # "c":I
    .restart local v2    # "tempDataJson":Lorg/json/JSONObject;
    :catch_4
    move-exception v1

    .line 137
    .local v1, "e":Ljava/io/IOException;
    :try_start_7
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 146
    .end local v1    # "e":Ljava/io/IOException;
    .restart local v3    # "tempDataSpritesJson":Lorg/json/JSONObject;
    :cond_7
    new-instance v4, Lengine/cache/SpriteDef;

    invoke-direct {v4}, Lengine/cache/SpriteDef;-><init>()V

    .line 147
    .local v4, "tempSpriteDef":Lengine/cache/SpriteDef;
    const-string v6, "mask"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "id"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v4, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    .line 148
    const-string v6, "mask"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "file"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lengine/cache/SpriteDef;->file:Ljava/lang/String;

    .line 149
    const-string v6, "mask"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "align"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v4, Lengine/cache/SpriteDef;->align:Ljava/lang/Integer;

    .line 150
    const-string v6, "mask"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "countFrameW"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v4, Lengine/cache/SpriteDef;->countFrameW:Ljava/lang/Integer;

    .line 151
    const-string v6, "mask"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "countFrameH"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v4, Lengine/cache/SpriteDef;->countFrameH:Ljava/lang/Integer;

    .line 153
    sget-object v6, Lengine/cache/LevelDef;->hashAlign:Ljava/util/HashMap;

    iget-object v7, v4, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    iget-object v8, v4, Lengine/cache/SpriteDef;->align:Ljava/lang/Integer;

    invoke-virtual {v6, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    sget-object v6, Lengine/cache/LevelDef;->ArraySpritesDef:Ljava/util/HashMap;

    iget-object v7, v4, Lengine/cache/SpriteDef;->id:Ljava/lang/Integer;

    invoke-virtual {v6, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_3

    .line 145
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_5
.end method
