.class public Lengine/game/logic/MenuManager;
.super Lengine/game/logic/Manager;
.source "MenuManager.java"


# static fields
.field public static canvasH:I

.field public static canvasH2:I

.field public static canvasW:I

.field public static canvasW2:I


# instance fields
.field private final TAG:Ljava/lang/String;

.field paint:Landroid/graphics/Paint;

.field tpEvent:Lengine/touchpanel/TouchPanel;

.field tpm:Lengine/touchpanel/TouchPanel;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 22
    sput v0, Lengine/game/logic/MenuManager;->canvasW:I

    .line 23
    sput v0, Lengine/game/logic/MenuManager;->canvasH:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 30
    invoke-direct {p0}, Lengine/game/logic/Manager;-><init>()V

    .line 18
    const-string v0, "GameManager"

    iput-object v0, p0, Lengine/game/logic/MenuManager;->TAG:Ljava/lang/String;

    .line 26
    iput-object v1, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    iput-object v1, p0, Lengine/game/logic/MenuManager;->tpEvent:Lengine/touchpanel/TouchPanel;

    .line 32
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 77
    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    iget-object v1, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lengine/touchpanel/TouchPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 78
    :cond_0
    return-void
.end method

.method public handleActionDown(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 62
    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/TouchPanel;->touch(II)V

    .line 63
    :cond_0
    return-void
.end method

.method public handleActionMove(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 67
    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/TouchPanel;->touch(II)V

    .line 68
    :cond_0
    return-void
.end method

.method public handleActionUp(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 72
    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    invoke-virtual {v0, p1, p2}, Lengine/touchpanel/TouchPanel;->touchUp(II)V

    .line 73
    :cond_0
    return-void
.end method

.method public init(Lengine/game/MainGamePanel;Ljava/lang/Integer;)V
    .locals 4
    .param p1, "panel"    # Lengine/game/MainGamePanel;
    .param p2, "level"    # Ljava/lang/Integer;

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 39
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    .line 41
    iget-object v0, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 42
    iget-object v0, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 43
    iget-object v0, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 44
    iget-object v0, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 45
    iget-object v0, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 46
    iget-object v0, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 47
    iget-object v0, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setRasterizer(Landroid/graphics/Rasterizer;)Landroid/graphics/Rasterizer;

    .line 48
    iget-object v0, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 49
    iget-object v0, p0, Lengine/game/logic/MenuManager;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 53
    return-void
.end method

.method public screenSize(II)V
    .locals 1
    .param p1, "w"    # I
    .param p2, "h"    # I

    .prologue
    .line 99
    sput p1, Lengine/game/logic/MenuManager;->canvasW:I

    .line 100
    sput p2, Lengine/game/logic/MenuManager;->canvasH:I

    .line 101
    div-int/lit8 v0, p1, 0x2

    sput v0, Lengine/game/logic/MenuManager;->canvasW2:I

    .line 102
    div-int/lit8 v0, p2, 0x2

    sput v0, Lengine/game/logic/MenuManager;->canvasH2:I

    .line 104
    return-void
.end method

.method public startNew()V
    .locals 0

    .prologue
    .line 58
    return-void
.end method

.method public update(I)V
    .locals 1
    .param p1, "elapsedTime"    # I

    .prologue
    .line 82
    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_1

    .line 83
    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    iget-object v0, v0, Lengine/touchpanel/TouchPanel;->eventPanel:Lengine/touchpanel/TouchPanel;

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    iget-object v0, v0, Lengine/touchpanel/TouchPanel;->eventPanel:Lengine/touchpanel/TouchPanel;

    iput-object v0, p0, Lengine/game/logic/MenuManager;->tpEvent:Lengine/touchpanel/TouchPanel;

    .line 86
    iget-object v0, p0, Lengine/game/logic/MenuManager;->tpEvent:Lengine/touchpanel/TouchPanel;

    iput-object v0, p0, Lengine/game/logic/MenuManager;->tpm:Lengine/touchpanel/TouchPanel;

    .line 89
    :cond_0
    sget-object v0, Lengine/cache/StaticIDMap;->eventStartGame:Ljava/lang/Integer;

    .line 95
    :cond_1
    return-void
.end method
