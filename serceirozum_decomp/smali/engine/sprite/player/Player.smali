.class public Lengine/sprite/player/Player;
.super Lengine/sprite/SpriteColisionAction;
.source "Player.java"


# static fields
.field public static arrayKey:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lengine/sprite/Sprite;",
            ">;"
        }
    .end annotation
.end field

.field public static arrayKeyMini:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static arrayKeyStatic:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static staff:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static staffid:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static tabNumber:[Z


# instance fields
.field protected JUMP:Ljava/lang/Integer;

.field protected JUMPBOX:Ljava/lang/Integer;

.field protected JUMPW:Ljava/lang/Integer;

.field protected LADER_MOVE_SPEED:Ljava/lang/Integer;

.field protected LADER_SPEED:Ljava/lang/Integer;

.field protected MOVE_SPEED:Ljava/lang/Integer;

.field protected WALK_SPEED:Ljava/lang/Integer;

.field protected bigBoxSprite:Lengine/sprite/Sprite;

.field protected box:Lengine/sprite/Sprite;

.field protected colisionBogBox:Z

.field protected colisionOnZaczep:Z

.field protected colisionOnZaczep2:Z

.field private collectCount:I

.field protected collisionEnd:Z

.field protected drzwi:Lengine/sprite/Sprite;

.field protected elapsedTime:D

.field protected klucz:Lengine/sprite/Sprite;

.field protected press:Lengine/sprite/Sprite;

.field protected showEndText:Z

.field protected skokLeftAnim:Lengine/sprite/Animation;

.field protected skokRightAnim:Lengine/sprite/Animation;

.field protected slopeOld:Z

.field private tempIdTextSound:I

.field protected tiledMap:Lengine/map/TiledMap;

.field private time:D


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 33
    const/16 v0, 0x9

    new-array v0, v0, [Z

    sput-object v0, Lengine/sprite/player/Player;->tabNumber:[Z

    .line 36
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IFFII)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 72
    invoke-direct/range {p0 .. p6}, Lengine/sprite/SpriteColisionAction;-><init>(Landroid/content/Context;IFFII)V

    .line 30
    const/high16 v0, 0x41200000    # 10.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->MOVE_SPEED:Ljava/lang/Integer;

    const/high16 v0, 0x40c00000    # 6.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    const/high16 v0, 0x422c0000    # 43.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->JUMP:Ljava/lang/Integer;

    .line 31
    const/high16 v0, 0x41700000    # 15.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->JUMPW:Ljava/lang/Integer;

    const/high16 v0, 0x42200000    # 40.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->JUMPBOX:Ljava/lang/Integer;

    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    iput-object v0, p0, Lengine/sprite/player/Player;->LADER_SPEED:Ljava/lang/Integer;

    iget-object v0, p0, Lengine/sprite/player/Player;->LADER_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    .line 38
    iput-object v3, p0, Lengine/sprite/player/Player;->klucz:Lengine/sprite/Sprite;

    .line 39
    iput-object v3, p0, Lengine/sprite/player/Player;->drzwi:Lengine/sprite/Sprite;

    .line 41
    iput-object v3, p0, Lengine/sprite/player/Player;->press:Lengine/sprite/Sprite;

    .line 44
    iput-object v3, p0, Lengine/sprite/player/Player;->box:Lengine/sprite/Sprite;

    .line 45
    iput-object v3, p0, Lengine/sprite/player/Player;->bigBoxSprite:Lengine/sprite/Sprite;

    .line 46
    iput-object v3, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lengine/sprite/player/Player;->elapsedTime:D

    .line 51
    iput-boolean v2, p0, Lengine/sprite/player/Player;->slopeOld:Z

    iput-boolean v2, p0, Lengine/sprite/player/Player;->colisionBogBox:Z

    .line 52
    iput-boolean v2, p0, Lengine/sprite/player/Player;->colisionOnZaczep:Z

    iput-boolean v2, p0, Lengine/sprite/player/Player;->colisionOnZaczep2:Z

    iput-boolean v2, p0, Lengine/sprite/player/Player;->collisionEnd:Z

    iput-boolean v2, p0, Lengine/sprite/player/Player;->showEndText:Z

    .line 73
    iput v2, p0, Lengine/sprite/player/Player;->idAnim:I

    .line 74
    iput-object v3, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/sprite/player/Player;->arrayKey:Ljava/util/ArrayList;

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/sprite/player/Player;->arrayKeyStatic:Ljava/util/ArrayList;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/sprite/player/Player;->arrayKeyMini:Ljava/util/ArrayList;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    .line 80
    const/16 v0, 0x64

    iput v0, p0, Lengine/sprite/player/Player;->life:I

    .line 81
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IFFIILengine/map/TiledMap;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theid"    # I
    .param p3, "posx"    # F
    .param p4, "posy"    # F
    .param p5, "idInVector"    # I
    .param p6, "idSatic"    # I
    .param p7, "tiledMap"    # Lengine/map/TiledMap;

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 58
    invoke-direct/range {p0 .. p6}, Lengine/sprite/SpriteColisionAction;-><init>(Landroid/content/Context;IFFII)V

    .line 30
    const/high16 v0, 0x41200000    # 10.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->MOVE_SPEED:Ljava/lang/Integer;

    const/high16 v0, 0x40c00000    # 6.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    const/high16 v0, 0x422c0000    # 43.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->JUMP:Ljava/lang/Integer;

    .line 31
    const/high16 v0, 0x41700000    # 15.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->JUMPW:Ljava/lang/Integer;

    const/high16 v0, 0x42200000    # 40.0f

    sget v1, Lengine/game/logic/GameManager;->speedFactor:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->JUMPBOX:Ljava/lang/Integer;

    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    iput-object v0, p0, Lengine/sprite/player/Player;->LADER_SPEED:Ljava/lang/Integer;

    iget-object v0, p0, Lengine/sprite/player/Player;->LADER_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lengine/sprite/player/Player;->LADER_MOVE_SPEED:Ljava/lang/Integer;

    .line 38
    iput-object v3, p0, Lengine/sprite/player/Player;->klucz:Lengine/sprite/Sprite;

    .line 39
    iput-object v3, p0, Lengine/sprite/player/Player;->drzwi:Lengine/sprite/Sprite;

    .line 41
    iput-object v3, p0, Lengine/sprite/player/Player;->press:Lengine/sprite/Sprite;

    .line 44
    iput-object v3, p0, Lengine/sprite/player/Player;->box:Lengine/sprite/Sprite;

    .line 45
    iput-object v3, p0, Lengine/sprite/player/Player;->bigBoxSprite:Lengine/sprite/Sprite;

    .line 46
    iput-object v3, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    .line 48
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lengine/sprite/player/Player;->elapsedTime:D

    .line 51
    iput-boolean v2, p0, Lengine/sprite/player/Player;->slopeOld:Z

    iput-boolean v2, p0, Lengine/sprite/player/Player;->colisionBogBox:Z

    .line 52
    iput-boolean v2, p0, Lengine/sprite/player/Player;->colisionOnZaczep:Z

    iput-boolean v2, p0, Lengine/sprite/player/Player;->colisionOnZaczep2:Z

    iput-boolean v2, p0, Lengine/sprite/player/Player;->collisionEnd:Z

    iput-boolean v2, p0, Lengine/sprite/player/Player;->showEndText:Z

    .line 59
    iput v2, p0, Lengine/sprite/player/Player;->idAnim:I

    .line 60
    iput-object p7, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/sprite/player/Player;->arrayKey:Ljava/util/ArrayList;

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/sprite/player/Player;->arrayKeyStatic:Ljava/util/ArrayList;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/sprite/player/Player;->arrayKeyMini:Ljava/util/ArrayList;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lengine/sprite/player/Player;->staffid:Ljava/util/ArrayList;

    .line 66
    const/16 v0, 0x9

    new-array v0, v0, [Z

    sput-object v0, Lengine/sprite/player/Player;->tabNumber:[Z

    .line 68
    const/16 v0, 0x64

    iput v0, p0, Lengine/sprite/player/Player;->life:I

    .line 69
    return-void
.end method

.method public static getTabNumber()[Z
    .locals 1

    .prologue
    .line 151
    sget-object v0, Lengine/sprite/player/Player;->tabNumber:[Z

    return-object v0
.end method

.method private lapkabox(Lengine/sprite/Sprite;I)V
    .locals 4
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v3, 0x1

    .line 493
    invoke-virtual {p0}, Lengine/sprite/player/Player;->getObY()F

    move-result v0

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObY()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v2

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    add-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-boolean v0, p0, Lengine/sprite/player/Player;->slope:Z

    if-nez v0, :cond_0

    .line 494
    if-ne p2, v3, :cond_1

    .line 495
    sget v0, Lengine/map/TiledMap;->actualIDID:I

    iget v1, p0, Lengine/sprite/player/Player;->idINVector:I

    if-ne v0, v1, :cond_0

    .line 496
    iput-object p1, p0, Lengine/sprite/player/Player;->box:Lengine/sprite/Sprite;

    .line 497
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v0, :cond_0

    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iput-boolean v3, v0, Lengine/touchpanel/Pad;->enterShow:Z

    .line 506
    :cond_0
    :goto_0
    return-void

    .line 499
    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    .line 500
    sget v0, Lengine/map/TiledMap;->actualIDID:I

    iget v1, p0, Lengine/sprite/player/Player;->idINVector:I

    if-ne v0, v1, :cond_0

    .line 501
    iput-object p1, p0, Lengine/sprite/player/Player;->box:Lengine/sprite/Sprite;

    .line 502
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v0, :cond_0

    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iput-boolean v3, v0, Lengine/touchpanel/Pad;->enterShow:Z

    goto :goto_0
.end method

.method public static random(I)I
    .locals 4
    .param p0, "size"    # I

    .prologue
    .line 329
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    mul-int/lit8 v2, p0, 0x2

    int-to-double v2, v2

    mul-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method


# virtual methods
.method public changeLife(I)V
    .locals 2
    .param p1, "dist"    # I

    .prologue
    const/4 v1, 0x0

    .line 118
    iget v0, p0, Lengine/sprite/player/Player;->life:I

    add-int/2addr v0, p1

    iput v0, p0, Lengine/sprite/player/Player;->life:I

    .line 120
    iget v0, p0, Lengine/sprite/player/Player;->life:I

    if-gtz v0, :cond_0

    .line 122
    const/high16 v0, -0x3f800000    # -4.0f

    iput v0, p0, Lengine/sprite/player/Player;->a:F

    .line 123
    iget-boolean v0, p0, Lengine/sprite/player/Player;->standLeft:Z

    if-eqz v0, :cond_1

    .line 124
    iget-object v0, p0, Lengine/sprite/player/Player;->skokLeftAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->idAnim:I

    .line 127
    :goto_0
    iput-boolean v1, p0, Lengine/sprite/player/Player;->skillLader:Z

    .line 128
    iput-boolean v1, p0, Lengine/sprite/player/Player;->skillLaderDown:Z

    .line 129
    iput-boolean v1, p0, Lengine/sprite/player/Player;->colisionOnPlatform:Z

    .line 130
    iput-boolean v1, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 131
    iput-boolean v1, p0, Lengine/sprite/player/Player;->plywag:Z

    .line 132
    iput-boolean v1, p0, Lengine/sprite/player/Player;->iscCatch:Z

    .line 133
    iget-object v0, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    const v1, 0x7f040027

    invoke-virtual {v0, v1}, Lengine/audio/Sfx;->playEffect(I)V

    .line 135
    :cond_0
    return-void

    .line 126
    :cond_1
    iget-object v0, p0, Lengine/sprite/player/Player;->skokRightAnim:Lengine/sprite/Animation;

    invoke-virtual {v0, v1}, Lengine/sprite/Animation;->getFrame(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->idAnim:I

    goto :goto_0
.end method

.method protected colisionOnCzajnik(Lengine/sprite/Sprite;I)V
    .locals 4
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 224
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_1

    .line 226
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    .line 227
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObY(F)V

    .line 228
    iput-boolean v3, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 229
    iput-boolean v3, p0, Lengine/sprite/player/Player;->colisionOnPlatform:Z

    .line 230
    iput-object p1, p0, Lengine/sprite/player/Player;->colsionPlatform:Lengine/sprite/Sprite;

    .line 231
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x41200000    # 10.0f

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Player;->obYJ:F

    .line 232
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lengine/sprite/player/Player;->destYB:F

    .line 233
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    iput v2, p0, Lengine/sprite/player/Player;->jump:F

    .line 234
    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Player;->slopeStart:Z

    if-eqz v0, :cond_1

    .line 235
    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->move_speed:I

    .line 236
    iput-boolean v3, p0, Lengine/sprite/player/Player;->slope:Z

    .line 249
    :cond_1
    return-void
.end method

.method protected colisionOnPlatform(Lengine/sprite/Sprite;I)V
    .locals 5
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 169
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_1

    iget v0, p0, Lengine/sprite/player/Player;->destYB:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1

    .line 171
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    iget v0, p0, Lengine/sprite/player/Player;->obYJ:F

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v2

    sub-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 173
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObY(F)V

    .line 174
    iput-boolean v4, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 175
    iput-boolean v4, p0, Lengine/sprite/player/Player;->colisionOnPlatform:Z

    .line 176
    iput-object p1, p0, Lengine/sprite/player/Player;->colsionPlatform:Lengine/sprite/Sprite;

    .line 177
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    .line 179
    iput v3, p0, Lengine/sprite/player/Player;->jump:F

    .line 180
    iput v3, p0, Lengine/sprite/player/Player;->destY:F

    .line 182
    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Player;->slopeStart:Z

    if-eqz v0, :cond_1

    .line 183
    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->move_speed:I

    .line 184
    iput-boolean v4, p0, Lengine/sprite/player/Player;->slope:Z

    .line 189
    :cond_1
    return-void
.end method

.method protected colisionOnRobot(Lengine/sprite/Sprite;I[I)V
    .locals 5
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I
    .param p3, "textsounds"    # [I

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 252
    move-object v0, p1

    check-cast v0, Lengine/sprite/enemy/RobotSprite;

    invoke-virtual {v0}, Lengine/sprite/enemy/RobotSprite;->getPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 253
    iput-object p1, p0, Lengine/sprite/player/Player;->colsionPlatform:Lengine/sprite/Sprite;

    .line 254
    const/4 v0, 0x4

    if-ne p2, v0, :cond_1

    .line 255
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iput v1, p0, Lengine/sprite/player/Player;->destY:F

    .line 286
    .end local p1    # "s":Lengine/sprite/Sprite;
    :cond_0
    :goto_0
    return-void

    .line 258
    .restart local p1    # "s":Lengine/sprite/Sprite;
    :cond_1
    if-ne p2, v2, :cond_4

    .line 259
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getDestyX()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    .line 260
    iput-boolean v2, p0, Lengine/sprite/player/Player;->colisionOnRobot:Z

    .line 261
    iput-boolean v2, p0, Lengine/sprite/player/Player;->nojump:Z

    .line 262
    iput-boolean v3, p0, Lengine/sprite/player/Player;->skillJump:Z

    .line 264
    iget v0, p0, Lengine/sprite/player/Player;->theid:I

    if-ne v0, v4, :cond_2

    iget-boolean v0, p0, Lengine/sprite/player/Player;->slopeOld:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lengine/sprite/player/Player;->standRight:Z

    if-eqz v0, :cond_2

    .line 265
    iput-boolean v3, p0, Lengine/sprite/player/Player;->colisionOnRobot:Z

    .line 266
    check-cast p1, Lengine/sprite/enemy/RobotSprite;

    .end local p1    # "s":Lengine/sprite/Sprite;
    iput v4, p1, Lengine/sprite/enemy/RobotSprite;->action_X:I

    .line 268
    :cond_2
    invoke-virtual {p0, p3}, Lengine/sprite/player/Player;->randomTextSound([I)V

    .line 270
    :cond_3
    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iput v1, p0, Lengine/sprite/player/Player;->destX:F

    goto :goto_0

    .line 271
    .restart local p1    # "s":Lengine/sprite/Sprite;
    :cond_4
    if-ne p2, v4, :cond_0

    .line 272
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getDestyX()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_6

    .line 273
    iput-boolean v2, p0, Lengine/sprite/player/Player;->colisionOnRobot:Z

    .line 274
    iput-boolean v2, p0, Lengine/sprite/player/Player;->nojump:Z

    .line 275
    iput-boolean v3, p0, Lengine/sprite/player/Player;->skillJump:Z

    .line 277
    iget v0, p0, Lengine/sprite/player/Player;->theid:I

    if-ne v0, v4, :cond_5

    iget-boolean v0, p0, Lengine/sprite/player/Player;->slopeOld:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lengine/sprite/player/Player;->standLeft:Z

    if-eqz v0, :cond_5

    .line 278
    iput-boolean v3, p0, Lengine/sprite/player/Player;->colisionOnRobot:Z

    .line 279
    check-cast p1, Lengine/sprite/enemy/RobotSprite;

    .end local p1    # "s":Lengine/sprite/Sprite;
    iput v2, p1, Lengine/sprite/enemy/RobotSprite;->action_X:I

    .line 281
    :cond_5
    invoke-virtual {p0, p3}, Lengine/sprite/player/Player;->randomTextSound([I)V

    .line 283
    :cond_6
    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iput v1, p0, Lengine/sprite/player/Player;->destX:F

    goto :goto_0
.end method

.method protected colisionOnZaczep(Lengine/sprite/Sprite;I)V
    .locals 5
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 193
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_1

    iget v0, p0, Lengine/sprite/player/Player;->destYB:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_1

    .line 195
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    iget v0, p0, Lengine/sprite/player/Player;->obYJ:F

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v2

    sub-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 196
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObY(F)V

    .line 197
    iput-boolean v3, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 198
    iput-boolean v3, p0, Lengine/sprite/player/Player;->colisionOnPlatform:Z

    .line 199
    iput-object p1, p0, Lengine/sprite/player/Player;->colsionPlatform:Lengine/sprite/Sprite;

    .line 200
    iput-boolean v3, p0, Lengine/sprite/player/Player;->colisionOnZaczep:Z

    .line 201
    iput-boolean v3, p0, Lengine/sprite/player/Player;->colisionOnZaczep2:Z

    .line 202
    const v0, 0x4988fd70    # 1122222.0f

    iput v0, p0, Lengine/sprite/player/Player;->destYB:F

    .line 203
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_0

    iput v4, p0, Lengine/sprite/player/Player;->jump:F

    .line 204
    :cond_0
    iget-boolean v0, p0, Lengine/sprite/player/Player;->slopeStart:Z

    if-eqz v0, :cond_1

    .line 205
    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->move_speed:I

    .line 206
    iput-boolean v3, p0, Lengine/sprite/player/Player;->slope:Z

    .line 220
    :cond_1
    return-void
.end method

.method protected collisionOnAmortization(Lengine/sprite/Sprite;I)V
    .locals 3
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 398
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    .line 399
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    iget v0, p0, Lengine/sprite/player/Player;->destYB:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 400
    iput-boolean v2, p0, Lengine/sprite/player/Player;->amortyzation:Z

    .line 401
    iput-boolean v2, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 402
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iput v1, p0, Lengine/sprite/player/Player;->jump:F

    .line 404
    :cond_0
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObY(F)V

    .line 405
    iget-boolean v0, p0, Lengine/sprite/player/Player;->slopeStart:Z

    if-eqz v0, :cond_1

    .line 406
    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->move_speed:I

    .line 407
    iput-boolean v2, p0, Lengine/sprite/player/Player;->slope:Z

    .line 411
    :cond_1
    return-void
.end method

.method protected collisionOnBigBox(Lengine/sprite/Sprite;I)V
    .locals 6
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/high16 v5, 0x40a00000    # 5.0f

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 556
    iput-boolean v4, p0, Lengine/sprite/player/Player;->colisionBogBox:Z

    .line 557
    iput-object p1, p0, Lengine/sprite/player/Player;->bigBoxSprite:Lengine/sprite/Sprite;

    .line 558
    iput-object p1, p0, Lengine/sprite/player/Player;->colsionPlatform:Lengine/sprite/Sprite;

    .line 561
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_2

    iget v0, p0, Lengine/sprite/player/Player;->destYB:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_2

    iget v0, p0, Lengine/sprite/player/Player;->obYJ:F

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v2

    sub-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    .line 564
    iput-boolean v4, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 565
    iput-boolean v4, p0, Lengine/sprite/player/Player;->colisionOnPlatform:Z

    .line 566
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObY(F)V

    .line 567
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    iput v3, p0, Lengine/sprite/player/Player;->jump:F

    .line 568
    :cond_0
    iput v3, p0, Lengine/sprite/player/Player;->destY:F

    .line 572
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Player;->obYJ:F

    .line 573
    iget-boolean v0, p0, Lengine/sprite/player/Player;->slopeStart:Z

    if-eqz v0, :cond_1

    .line 574
    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->move_speed:I

    .line 575
    iput-boolean v4, p0, Lengine/sprite/player/Player;->slope:Z

    .line 639
    :cond_1
    :goto_0
    return-void

    .line 586
    :cond_2
    if-ne p2, v4, :cond_5

    iget v0, p0, Lengine/sprite/player/Player;->oby:F

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    add-float/2addr v0, v1

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionY()F

    move-result v1

    add-float/2addr v1, v5

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    .line 587
    sget v0, Lengine/map/TiledMap;->actualIDID:I

    iget v1, p0, Lengine/sprite/player/Player;->idINVector:I

    if-ne v0, v1, :cond_1

    .line 589
    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1

    .line 590
    iput-boolean v4, p0, Lengine/sprite/player/Player;->nojump:Z

    .line 591
    iput v3, p0, Lengine/sprite/player/Player;->jump:F

    .line 592
    iget-boolean v0, p0, Lengine/sprite/player/Player;->catcher:Z

    if-nez v0, :cond_4

    move-object v0, p1

    .line 593
    check-cast v0, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v0}, Lengine/sprite/player/BoxSprite;->isCollisionOnWall()Z

    move-result v0

    if-nez v0, :cond_3

    .line 594
    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    invoke-virtual {p1, v0}, Lengine/sprite/Sprite;->plusDestyX(F)F

    .line 601
    :goto_1
    iput-boolean v4, p0, Lengine/sprite/player/Player;->pushBox:Z

    .line 602
    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->move_speed:I

    goto :goto_0

    .line 596
    :cond_3
    iput v3, p0, Lengine/sprite/player/Player;->destX:F

    goto :goto_1

    .line 607
    :cond_4
    iput v3, p0, Lengine/sprite/player/Player;->destX:F

    goto :goto_0

    .line 611
    :cond_5
    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    iget v0, p0, Lengine/sprite/player/Player;->oby:F

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    add-float/2addr v0, v1

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionY()F

    move-result v1

    add-float/2addr v1, v5

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 612
    sget v0, Lengine/map/TiledMap;->actualIDID:I

    iget v1, p0, Lengine/sprite/player/Player;->idINVector:I

    if-ne v0, v1, :cond_1

    .line 614
    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_1

    .line 615
    iput-boolean v4, p0, Lengine/sprite/player/Player;->nojump:Z

    .line 616
    iput v3, p0, Lengine/sprite/player/Player;->jump:F

    .line 617
    iget-boolean v0, p0, Lengine/sprite/player/Player;->catcher:Z

    if-nez v0, :cond_7

    move-object v0, p1

    .line 618
    check-cast v0, Lengine/sprite/player/BoxSprite;

    invoke-virtual {v0}, Lengine/sprite/player/BoxSprite;->isCollisionOnWall()Z

    move-result v0

    if-nez v0, :cond_6

    .line 619
    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    invoke-virtual {p1, v0}, Lengine/sprite/Sprite;->plusDestyX(F)F

    .line 630
    :goto_2
    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->move_speed:I

    .line 631
    iput-boolean v4, p0, Lengine/sprite/player/Player;->pushBox:Z

    goto/16 :goto_0

    .line 621
    :cond_6
    iput v3, p0, Lengine/sprite/player/Player;->destX:F

    goto :goto_2

    .line 633
    :cond_7
    iput v3, p0, Lengine/sprite/player/Player;->destX:F

    goto/16 :goto_0
.end method

.method protected collisionOnBoxSmall(Lengine/sprite/Sprite;I)V
    .locals 5
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 450
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_2

    iget v0, p0, Lengine/sprite/player/Player;->destYB:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_2

    iget v0, p0, Lengine/sprite/player/Player;->obYJ:F

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v2

    sub-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_2

    .line 452
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObY(F)V

    .line 453
    iput-boolean v4, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 456
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Player;->obYJ:F

    .line 457
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    iput v3, p0, Lengine/sprite/player/Player;->jump:F

    .line 458
    :cond_0
    iput v3, p0, Lengine/sprite/player/Player;->destY:F

    .line 459
    iget-boolean v0, p0, Lengine/sprite/player/Player;->slopeStart:Z

    if-eqz v0, :cond_1

    .line 460
    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->move_speed:I

    .line 461
    iput-boolean v4, p0, Lengine/sprite/player/Player;->slope:Z

    .line 466
    :cond_1
    :goto_0
    return-void

    .line 464
    :cond_2
    invoke-direct {p0, p1, p2}, Lengine/sprite/player/Player;->lapkabox(Lengine/sprite/Sprite;I)V

    goto :goto_0
.end method

.method protected collisionOnBoxSmallLeftRight(Lengine/sprite/Sprite;I)V
    .locals 4
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v3, 0x0

    .line 471
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_0

    iget v0, p0, Lengine/sprite/player/Player;->destYB:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    move-object v0, p1

    check-cast v0, Lengine/sprite/SpriteColisionAction;

    invoke-virtual {v0}, Lengine/sprite/SpriteColisionAction;->isCatch()Z

    move-result v0

    if-nez v0, :cond_0

    .line 472
    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    iget v0, p0, Lengine/sprite/player/Player;->obYJ:F

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v2

    sub-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    .line 473
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObY(F)V

    .line 474
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 476
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Player;->obYJ:F

    .line 477
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    iput v3, p0, Lengine/sprite/player/Player;->jump:F

    .line 481
    :cond_0
    iget v0, p0, Lengine/sprite/player/Player;->idStatic:I

    const/16 v1, 0x42

    if-ne v0, v1, :cond_1

    .line 482
    iput v3, p0, Lengine/sprite/player/Player;->destX:F

    .line 483
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/sprite/player/Player;->skillJump:Z

    .line 489
    :cond_1
    return-void
.end method

.method protected collisionOnEndMap(Lengine/sprite/Sprite;ILjava/lang/Integer;)V
    .locals 6
    .param p1, "endSprite"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I
    .param p3, "raw"    # Ljava/lang/Integer;

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 643
    iput-boolean v4, p0, Lengine/sprite/player/Player;->collisionEnd:Z

    .line 644
    sget v2, Lengine/map/TiledMap;->actualIDID:I

    iget v3, p0, Lengine/sprite/player/Player;->idINVector:I

    if-ne v2, v3, :cond_0

    .line 646
    sget-object v2, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v2, v2, Lengine/cache/End;->maskId:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lez v2, :cond_6

    .line 648
    sget-object v2, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v2, v2, Lengine/cache/End;->maskId:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 651
    sget-object v2, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sget-object v3, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v3, v3, Lengine/cache/End;->collect:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v2, v3, :cond_5

    .line 652
    iput v5, p0, Lengine/sprite/player/Player;->collectCount:I

    .line 653
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    sget-object v2, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_1

    .line 663
    iget v2, p0, Lengine/sprite/player/Player;->collectCount:I

    sget-object v3, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v3, v3, Lengine/cache/End;->collect:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ne v2, v3, :cond_4

    .line 667
    check-cast p1, Lengine/sprite/bonus/EventSprite;

    .end local p1    # "endSprite":Lengine/sprite/Sprite;
    invoke-virtual {p1}, Lengine/sprite/bonus/EventSprite;->press()V

    .line 742
    .end local v1    # "i":I
    :cond_0
    :goto_1
    return-void

    .line 654
    .restart local v1    # "i":I
    .restart local p1    # "endSprite":Lengine/sprite/Sprite;
    :cond_1
    const/4 v0, 0x0

    .local v0, "h":I
    :goto_2
    sget-object v2, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v2, v2, Lengine/cache/End;->collect:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_2

    .line 653
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 656
    :cond_2
    sget-object v2, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sget-object v2, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v2, v2, Lengine/cache/End;->collect:Ljava/util/ArrayList;

    .line 657
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 656
    if-ne v3, v2, :cond_3

    .line 658
    iget v2, p0, Lengine/sprite/player/Player;->collectCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lengine/sprite/player/Player;->collectCount:I

    .line 654
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 671
    .end local v0    # "h":I
    :cond_4
    iget-boolean v2, p0, Lengine/sprite/player/Player;->showEndText:Z

    if-nez v2, :cond_0

    .line 673
    sput-boolean v4, Lengine/game/logic/GameManager;->showDialog:Z

    .line 674
    const-string v2, "Nie wykona\u0139\u201ae\u0139\u203a wszystkich zada\u0139\u201e"

    sput-object v2, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    .line 675
    iput-boolean v4, p0, Lengine/sprite/player/Player;->showEndText:Z

    goto :goto_1

    .line 681
    .end local v1    # "i":I
    :cond_5
    iget-boolean v2, p0, Lengine/sprite/player/Player;->showEndText:Z

    if-nez v2, :cond_0

    .line 683
    sput-boolean v4, Lengine/game/logic/GameManager;->showDialog:Z

    .line 684
    const-string v2, "Nie wykona\u0139\u201ae\u0139\u203a wszystkich zada\u0139\u201e"

    sput-object v2, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    .line 685
    iput-boolean v4, p0, Lengine/sprite/player/Player;->showEndText:Z

    goto :goto_1

    .line 691
    :cond_6
    if-eqz p3, :cond_7

    .line 692
    iput-object p3, p0, Lengine/sprite/player/Player;->idSfx:Ljava/lang/Integer;

    .line 693
    :cond_7
    sget-object v2, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v2, v2, Lengine/cache/End;->enable:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getIdInStatic()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 694
    sget-object v2, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sget-object v3, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v3, v3, Lengine/cache/End;->collect:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt v2, v3, :cond_d

    .line 696
    iput v5, p0, Lengine/sprite/player/Player;->collectCount:I

    .line 697
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_3
    sget-object v2, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_9

    .line 709
    iget v2, p0, Lengine/sprite/player/Player;->collectCount:I

    sget-object v3, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v3, v3, Lengine/cache/End;->collect:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ne v2, v3, :cond_c

    .line 712
    iput-object p1, p0, Lengine/sprite/player/Player;->press:Lengine/sprite/Sprite;

    .line 713
    sget-object v2, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v2, :cond_8

    .line 714
    sget-object v2, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iput-boolean v4, v2, Lengine/touchpanel/Pad;->enterShow:Z

    .line 715
    :cond_8
    if-eqz p3, :cond_0

    .line 716
    iput-object p3, p0, Lengine/sprite/player/Player;->idSfx:Ljava/lang/Integer;

    goto/16 :goto_1

    .line 698
    :cond_9
    const/4 v0, 0x0

    .restart local v0    # "h":I
    :goto_4
    sget-object v2, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v2, v2, Lengine/cache/End;->collect:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v0, v2, :cond_a

    .line 697
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 700
    :cond_a
    sget-object v2, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    sget-object v2, Lengine/cache/LevelDef;->end:Lengine/cache/End;

    iget-object v2, v2, Lengine/cache/End;->collect:Ljava/util/ArrayList;

    .line 701
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 700
    if-ne v3, v2, :cond_b

    .line 704
    iget v2, p0, Lengine/sprite/player/Player;->collectCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lengine/sprite/player/Player;->collectCount:I

    .line 698
    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 721
    .end local v0    # "h":I
    :cond_c
    iget-boolean v2, p0, Lengine/sprite/player/Player;->showEndText:Z

    if-nez v2, :cond_0

    .line 722
    sput-boolean v4, Lengine/game/logic/GameManager;->showDialog:Z

    .line 723
    const-string v2, "Nie wykona\u0139\u201ae\u0139\u203a wszystkich zada\u0139\u201e"

    sput-object v2, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    .line 724
    iput-boolean v4, p0, Lengine/sprite/player/Player;->showEndText:Z

    goto/16 :goto_1

    .line 731
    .end local v1    # "i":I
    :cond_d
    iget-boolean v2, p0, Lengine/sprite/player/Player;->showEndText:Z

    if-nez v2, :cond_0

    .line 732
    sput-boolean v4, Lengine/game/logic/GameManager;->showDialog:Z

    .line 733
    const-string v2, "Nie wykona\u0139\u201ae\u0139\u203a wszystkich zada\u0139\u201e"

    sput-object v2, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    .line 734
    iput-boolean v4, p0, Lengine/sprite/player/Player;->showEndText:Z

    goto/16 :goto_1
.end method

.method protected collisionOnJajo(Lengine/sprite/Sprite;I[I)V
    .locals 1
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I
    .param p3, "textsounds"    # [I

    .prologue
    .line 385
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getInMap()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lengine/sprite/bonus/JajoSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/JajoSprite;->isPress()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 386
    if-eqz p2, :cond_0

    .line 390
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/sprite/player/Player;->blockTouchJajko:Z

    .line 391
    check-cast p1, Lengine/sprite/bonus/JajoSprite;

    .end local p1    # "s":Lengine/sprite/Sprite;
    invoke-virtual {p1}, Lengine/sprite/bonus/JajoSprite;->press()V

    .line 392
    invoke-virtual {p0, p3}, Lengine/sprite/player/Player;->randomTextSound([I)V

    .line 395
    :cond_0
    return-void
.end method

.method protected collisionOnKrata(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V
    .locals 6
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I
    .param p3, "raw"    # Ljava/lang/Integer;
    .param p4, "textsounds"    # [I

    .prologue
    const/4 v5, 0x1

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v2, 0x0

    .line 344
    sget v0, Lengine/map/TiledMap;->actualIDID:I

    iget v1, p0, Lengine/sprite/player/Player;->idINVector:I

    if-ne v0, v1, :cond_1

    .line 345
    iput-object p1, p0, Lengine/sprite/player/Player;->drzwi:Lengine/sprite/Sprite;

    .line 347
    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    if-ne p2, v5, :cond_2

    .line 348
    iput v2, p0, Lengine/sprite/player/Player;->destX:F

    .line 349
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getWidth()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionWidth()F

    move-result v2

    add-float/2addr v1, v2

    div-float/2addr v1, v3

    sub-float/2addr v0, v1

    add-float/2addr v0, v4

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObX(F)V

    .line 356
    :cond_0
    :goto_0
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    iput-boolean v5, v0, Lengine/touchpanel/Pad;->enterShow:Z

    .line 357
    iput-object p3, p0, Lengine/sprite/player/Player;->idSfx:Ljava/lang/Integer;

    .line 358
    invoke-virtual {p0, p4}, Lengine/sprite/player/Player;->randomTextSound([I)V

    .line 361
    :cond_1
    return-void

    .line 350
    :cond_2
    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    .line 351
    iput v2, p0, Lengine/sprite/player/Player;->destX:F

    .line 352
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObX()F

    move-result v0

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getColisionWidthSprite()F

    move-result v1

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getWidth()F

    move-result v1

    div-float/2addr v1, v3

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionWidth()F

    move-result v1

    div-float/2addr v1, v3

    add-float/2addr v0, v1

    sub-float/2addr v0, v4

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObX(F)V

    goto :goto_0
.end method

.method protected collisionOnKrataSerce(Lengine/sprite/Sprite;ILjava/lang/Integer;[I)V
    .locals 3
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I
    .param p3, "raw"    # Ljava/lang/Integer;
    .param p4, "textsounds"    # [I

    .prologue
    const/4 v2, 0x0

    .line 365
    sget v0, Lengine/map/TiledMap;->actualIDID:I

    iget v1, p0, Lengine/sprite/player/Player;->idINVector:I

    if-ne v0, v1, :cond_1

    .line 368
    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    .line 369
    iput v2, p0, Lengine/sprite/player/Player;->destX:F

    .line 379
    :cond_0
    :goto_0
    invoke-virtual {p0, p4}, Lengine/sprite/player/Player;->randomTextSound([I)V

    .line 382
    :cond_1
    return-void

    .line 372
    :cond_2
    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    .line 373
    iput v2, p0, Lengine/sprite/player/Player;->destX:F

    goto :goto_0
.end method

.method protected collisionOnPowerJump(Lengine/sprite/Sprite;III)V
    .locals 6
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I
    .param p3, "jumpVal"    # I
    .param p4, "raw"    # I

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 416
    const/4 v0, 0x3

    if-ne p2, v0, :cond_2

    .line 418
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_2

    iget v0, p0, Lengine/sprite/player/Player;->destYB:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2

    .line 420
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getHeight()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObY(F)V

    .line 421
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    iput v3, p0, Lengine/sprite/player/Player;->jump:F

    .line 422
    :cond_0
    iput-boolean v4, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 423
    iput-boolean v4, p0, Lengine/sprite/player/Player;->amortyzation:Z

    .line 427
    iget v0, p0, Lengine/sprite/player/Player;->jump:F

    cmpl-float v0, v0, v3

    if-nez v0, :cond_1

    .line 429
    const v0, 0x3faccccd    # 1.35f

    iput v0, p0, Lengine/sprite/player/Player;->jumpMn:F

    .line 430
    int-to-float v0, p3

    iget v1, p0, Lengine/sprite/player/Player;->jumpMn:F

    mul-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Player;->jump:F

    .line 431
    iput-boolean v4, p0, Lengine/sprite/player/Player;->skillJump:Z

    .line 432
    iput-boolean v5, p0, Lengine/sprite/player/Player;->nojump:Z

    .line 433
    iput-boolean v5, p0, Lengine/sprite/player/Player;->set:Z

    .line 434
    iput-boolean v5, p0, Lengine/sprite/player/Player;->startJump:Z

    .line 435
    iput-boolean v4, p0, Lengine/sprite/player/Player;->startJumping:Z

    .line 436
    iget-object v0, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0, p4}, Lengine/audio/Sfx;->playTrampolina(I)V

    .line 439
    :cond_1
    iput-object p1, p0, Lengine/sprite/player/Player;->jumpSprite:Lengine/sprite/Sprite;

    .line 442
    iget-object v0, p0, Lengine/sprite/player/Player;->jumpSprite:Lengine/sprite/Sprite;

    check-cast v0, Lengine/sprite/bonus/TrampolinaSprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/TrampolinaSprite;->press()V

    .line 445
    :cond_2
    return-void
.end method

.method protected collisionOnSluz(Lengine/sprite/Sprite;I[I)V
    .locals 2
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I
    .param p3, "textsounds"    # [I

    .prologue
    const/4 v1, 0x1

    .line 289
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getInMap()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 290
    if-eqz p2, :cond_0

    .line 293
    iput-boolean v1, p0, Lengine/sprite/player/Player;->nojump:Z

    .line 294
    iput-boolean v1, p0, Lengine/sprite/player/Player;->blockTouch:Z

    .line 295
    invoke-virtual {p0, p3}, Lengine/sprite/player/Player;->randomTextSound([I)V

    .line 298
    :cond_0
    return-void
.end method

.method protected collsionOnDzwignia(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V
    .locals 4
    .param p1, "dzwignia"    # Lengine/sprite/Sprite;
    .param p2, "raw"    # Ljava/lang/Integer;
    .param p3, "textsounds"    # [I

    .prologue
    .line 309
    sget v0, Lengine/map/TiledMap;->actualIDID:I

    iget v1, p0, Lengine/sprite/player/Player;->idINVector:I

    if-ne v0, v1, :cond_1

    .line 310
    iput-object p1, p0, Lengine/sprite/player/Player;->press:Lengine/sprite/Sprite;

    .line 311
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    if-eqz v0, :cond_0

    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lengine/touchpanel/Pad;->enterShow:Z

    .line 312
    :cond_0
    iput-object p2, p0, Lengine/sprite/player/Player;->idSfx:Ljava/lang/Integer;

    .line 313
    iget-wide v0, p0, Lengine/sprite/player/Player;->time:D

    iget-wide v2, p0, Lengine/sprite/player/Player;->elapsedTime:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lengine/sprite/player/Player;->time:D

    .line 314
    iget-wide v0, p0, Lengine/sprite/player/Player;->time:D

    const-wide v2, 0x40b7700000000000L    # 6000.0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_1

    .line 315
    invoke-virtual {p0, p3}, Lengine/sprite/player/Player;->randomTextSound([I)V

    .line 318
    :cond_1
    return-void
.end method

.method protected collsionOnKludka(Lengine/sprite/Sprite;Ljava/lang/Integer;[I)V
    .locals 2
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "raw"    # Ljava/lang/Integer;
    .param p3, "textsounds"    # [I

    .prologue
    .line 334
    sget v0, Lengine/map/TiledMap;->actualIDID:I

    iget v1, p0, Lengine/sprite/player/Player;->idINVector:I

    if-ne v0, v1, :cond_0

    .line 335
    iput-object p1, p0, Lengine/sprite/player/Player;->drzwi:Lengine/sprite/Sprite;

    .line 336
    sget-object v0, Lengine/game/logic/GameManager;->pad:Lengine/touchpanel/Pad;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lengine/touchpanel/Pad;->enterShow:Z

    .line 337
    iput-object p2, p0, Lengine/sprite/player/Player;->idSfx:Ljava/lang/Integer;

    .line 338
    invoke-virtual {p0, p3}, Lengine/sprite/player/Player;->randomTextSound([I)V

    .line 340
    :cond_0
    return-void
.end method

.method protected collsionOnText(III)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "x"    # I
    .param p3, "y"    # I

    .prologue
    .line 302
    const/4 v0, 0x1

    sput-boolean v0, Lengine/game/logic/GameManager;->showDialog:Z

    .line 303
    sget-object v0, Lengine/cache/LevelDef;->texts:Lengine/cache/Texts;

    iget-object v0, v0, Lengine/cache/Texts;->texts:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lengine/game/logic/GameManager;->textDialog:Ljava/lang/String;

    .line 304
    sget-object v0, Lengine/map/TiledMap;->maskVector:Ljava/util/ArrayList;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lengine/sprite/Tiled;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lengine/sprite/Tiled;->setId(I)V

    .line 305
    return-void
.end method

.method protected drawMe(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 111
    .line 112
    invoke-static {}, Lengine/cache/LoadMapBitmap;->getBitmapsSprite()Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lengine/sprite/player/Player;->theid:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget v1, p0, Lengine/sprite/player/Player;->idAnim:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 113
    invoke-virtual {p0}, Lengine/sprite/player/Player;->getX()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getY()F

    move-result v2

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getHeight()F

    move-result v3

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v4

    sub-float/2addr v3, v4

    sub-float/2addr v2, v3

    .line 111
    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 114
    return-void
.end method

.method public drawMore(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;

    .prologue
    .line 106
    return-void
.end method

.method protected finishByPlayer()V
    .locals 2

    .prologue
    .line 139
    iget-object v0, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->gameManager:Lengine/game/logic/GameManager;

    invoke-virtual {v0}, Lengine/game/logic/GameManager;->goToGameOver()V

    .line 142
    iget-object v0, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->gameManager:Lengine/game/logic/GameManager;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lengine/game/logic/GameManager;->pause:Z

    .line 144
    :cond_0
    return-void
.end method

.method protected giveKey(Lengine/sprite/Sprite;III)V
    .locals 6
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "staticId"    # I
    .param p3, "resourceRaw"    # I
    .param p4, "mini"    # I

    .prologue
    .line 156
    move-object v0, p1

    check-cast v0, Lengine/sprite/bonus/KeySprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/KeySprite;->getInMap()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    .line 157
    check-cast v0, Lengine/sprite/bonus/KeySprite;

    invoke-virtual {v0}, Lengine/sprite/bonus/KeySprite;->wes()V

    .line 159
    sget-object v0, Lengine/sprite/player/Player;->arrayKey:Ljava/util/ArrayList;

    check-cast p1, Lengine/sprite/bonus/KeySprite;

    .end local p1    # "s":Lengine/sprite/Sprite;
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 160
    sget-object v0, Lengine/sprite/player/Player;->arrayKeyStatic:Ljava/util/ArrayList;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    sget-object v0, Lengine/sprite/player/Player;->arrayKeyMini:Ljava/util/ArrayList;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    iget-object v0, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    invoke-virtual {v0}, Lengine/audio/Sfx;->playZbieranie()V

    .line 163
    sget-object v0, Lengine/map/TiledMap;->control:Ljava/util/ArrayList;

    new-instance v1, Lengine/tools/Control;

    iget v2, p0, Lengine/sprite/player/Player;->obx:F

    iget v3, p0, Lengine/sprite/player/Player;->oby:F

    sget-wide v4, Lengine/map/TiledMap;->TimeMap:J

    invoke-direct {v1, v2, v3, v4, v5}, Lengine/tools/Control;-><init>(FFJ)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 165
    :cond_0
    return-void
.end method

.method protected initMe()V
    .locals 0

    .prologue
    .line 87
    return-void
.end method

.method protected onlyCollisionOnBox(Lengine/sprite/Sprite;I)V
    .locals 5
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 528
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_2

    iget v0, p0, Lengine/sprite/player/Player;->destYB:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_2

    .line 529
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    iget v0, p0, Lengine/sprite/player/Player;->obYJ:F

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v2

    sub-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 530
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObY(F)V

    .line 531
    iput-boolean v4, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 533
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    iput v3, p0, Lengine/sprite/player/Player;->jump:F

    .line 534
    :cond_0
    iput v3, p0, Lengine/sprite/player/Player;->destY:F

    .line 535
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Player;->obYJ:F

    .line 536
    iget-boolean v0, p0, Lengine/sprite/player/Player;->slopeStart:Z

    if-eqz v0, :cond_1

    .line 537
    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->move_speed:I

    .line 538
    iput-boolean v4, p0, Lengine/sprite/player/Player;->slope:Z

    .line 552
    :cond_1
    :goto_0
    return-void

    .line 541
    :cond_2
    if-eq p2, v4, :cond_3

    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_4

    .line 544
    :cond_3
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObX()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionWidthSprite()F

    move-result v1

    sub-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/player/Player;->colisionDestXSprite:F

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Player;->obx:F

    .line 545
    iput v3, p0, Lengine/sprite/player/Player;->destX:F

    goto :goto_0

    .line 546
    :cond_4
    const/4 v0, 0x2

    if-eq p2, v0, :cond_5

    iget v0, p0, Lengine/sprite/player/Player;->destX:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_1

    .line 549
    :cond_5
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObX()F

    move-result v0

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getWidth()F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Lengine/sprite/player/Player;->colisionDestX:F

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Player;->obx:F

    .line 550
    iput v3, p0, Lengine/sprite/player/Player;->destX:F

    goto :goto_0
.end method

.method protected onlyCollisionOnBoxSmall(Lengine/sprite/Sprite;I)V
    .locals 5
    .param p1, "s"    # Lengine/sprite/Sprite;
    .param p2, "result"    # I

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 510
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_1

    iget v0, p0, Lengine/sprite/player/Player;->destYB:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1

    move-object v0, p1

    check-cast v0, Lengine/sprite/SpriteColisionAction;

    invoke-virtual {v0}, Lengine/sprite/SpriteColisionAction;->isCatch()Z

    move-result v0

    if-nez v0, :cond_1

    .line 511
    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    iget v0, p0, Lengine/sprite/player/Player;->obYJ:F

    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v1

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v2

    sub-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 512
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getMapColisionYSprite()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lengine/sprite/player/Player;->setObY(F)V

    .line 513
    iput-boolean v4, p0, Lengine/sprite/player/Player;->colisionOnFloor:Z

    .line 515
    iget v0, p0, Lengine/sprite/player/Player;->destY:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_0

    iput v3, p0, Lengine/sprite/player/Player;->jump:F

    .line 516
    :cond_0
    iput v3, p0, Lengine/sprite/player/Player;->destY:F

    .line 517
    invoke-virtual {p1}, Lengine/sprite/Sprite;->getObY()F

    move-result v0

    invoke-virtual {p0}, Lengine/sprite/player/Player;->getColisionHeight()F

    move-result v1

    sub-float/2addr v0, v1

    iput v0, p0, Lengine/sprite/player/Player;->obYJ:F

    .line 518
    iget-boolean v0, p0, Lengine/sprite/player/Player;->slopeStart:Z

    if-eqz v0, :cond_1

    .line 519
    iget-object v0, p0, Lengine/sprite/player/Player;->WALK_SPEED:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->move_speed:I

    .line 520
    iput-boolean v4, p0, Lengine/sprite/player/Player;->slope:Z

    .line 524
    :cond_1
    return-void
.end method

.method protected randomTextSound([I)V
    .locals 2
    .param p1, "textsounds"    # [I

    .prologue
    .line 321
    array-length v0, p1

    invoke-static {v0}, Lengine/sprite/player/Player;->random(I)I

    move-result v0

    iput v0, p0, Lengine/sprite/player/Player;->tempIdTextSound:I

    .line 322
    iget v0, p0, Lengine/sprite/player/Player;->tempIdTextSound:I

    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 323
    iget-object v0, p0, Lengine/sprite/player/Player;->tiledMap:Lengine/map/TiledMap;

    iget-object v0, v0, Lengine/map/TiledMap;->sfx:Lengine/audio/Sfx;

    iget v1, p0, Lengine/sprite/player/Player;->tempIdTextSound:I

    aget v1, p1, v1

    invoke-virtual {v0, v1}, Lengine/audio/Sfx;->playDialog(I)V

    .line 324
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lengine/sprite/player/Player;->time:D

    .line 326
    :cond_0
    return-void
.end method

.method public restart()V
    .locals 1

    .prologue
    .line 147
    const/16 v0, 0x64

    iput v0, p0, Lengine/sprite/player/Player;->life:I

    .line 148
    return-void
.end method

.method public setStaff(II)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "idMini"    # I

    .prologue
    .line 98
    sget-object v0, Lengine/sprite/player/Player;->staff:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    sget-object v0, Lengine/sprite/player/Player;->staffid:Ljava/util/ArrayList;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 100
    return-void
.end method

.method protected updateStart(II)V
    .locals 0
    .param p1, "elapsedTime"    # I
    .param p2, "id"    # I

    .prologue
    .line 91
    return-void
.end method
