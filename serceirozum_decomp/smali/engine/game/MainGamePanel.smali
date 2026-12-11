.class public Lengine/game/MainGamePanel;
.super Landroid/view/SurfaceView;
.source "MainGamePanel.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# static fields
.field private static context:Landroid/content/Context;

.field static startActivty:Landroid/app/Activity;


# instance fields
.field public draw:Z

.field private gm:Lengine/game/logic/GameManager;

.field public levelGlobal:Ljava/lang/Integer;

.field private loadBg:Lengine/touchpanel/TouchPanelLoader;

.field private loading:Z

.field public mSurfaceExists:Z

.field public mainGamePanel:Lengine/game/MainGamePanel;

.field private paint:Landroid/graphics/Paint;

.field private retry:Z

.field private t:Ljava/lang/Thread;

.field private thread:Lengine/game/MainThread;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 22
    const/4 v0, 0x0

    sput-object v0, Lengine/game/MainGamePanel;->startActivty:Landroid/app/Activity;

    .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILandroid/app/Activity;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "level"    # I
    .param p3, "startActivty"    # Landroid/app/Activity;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 21
    iput-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    .line 23
    iput-object v0, p0, Lengine/game/MainGamePanel;->loadBg:Lengine/touchpanel/TouchPanelLoader;

    .line 24
    iput-object v0, p0, Lengine/game/MainGamePanel;->paint:Landroid/graphics/Paint;

    .line 25
    iput-boolean v1, p0, Lengine/game/MainGamePanel;->loading:Z

    .line 27
    iput-object v0, p0, Lengine/game/MainGamePanel;->levelGlobal:Ljava/lang/Integer;

    .line 31
    iput-boolean v1, p0, Lengine/game/MainGamePanel;->draw:Z

    .line 47
    new-instance v0, Lengine/game/logic/GameManager;

    invoke-direct {v0, p2, p3, p1}, Lengine/game/logic/GameManager;-><init>(ILandroid/app/Activity;Landroid/content/Context;)V

    iput-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    .line 49
    sput-object p1, Lengine/game/MainGamePanel;->context:Landroid/content/Context;

    .line 50
    iput-boolean v2, p0, Lengine/game/MainGamePanel;->mSurfaceExists:Z

    .line 51
    iput-object p0, p0, Lengine/game/MainGamePanel;->mainGamePanel:Lengine/game/MainGamePanel;

    .line 54
    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 58
    invoke-virtual {p0, v2}, Lengine/game/MainGamePanel;->setFocusable(Z)V

    .line 59
    sput-object p3, Lengine/game/MainGamePanel;->startActivty:Landroid/app/Activity;

    .line 61
    return-void
.end method

.method static synthetic access$0(Lengine/game/MainGamePanel;Z)V
    .locals 0

    .prologue
    .line 25
    iput-boolean p1, p0, Lengine/game/MainGamePanel;->loading:Z

    return-void
.end method

.method static synthetic access$1(Lengine/game/MainGamePanel;)Lengine/game/logic/GameManager;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    return-object v0
.end method

.method private loading(Landroid/graphics/Canvas;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 273
    iget-object v0, p0, Lengine/game/MainGamePanel;->loadBg:Lengine/touchpanel/TouchPanelLoader;

    iget-object v1, p0, Lengine/game/MainGamePanel;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lengine/touchpanel/TouchPanelLoader;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 274
    return-void
.end method


# virtual methods
.method public doLose()V
    .locals 1

    .prologue
    .line 207
    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 209
    return-void
.end method

.method public dofinally()V
    .locals 1

    .prologue
    .line 240
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    invoke-virtual {v0}, Lengine/game/logic/GameManager;->dofinally()V

    .line 246
    return-void
.end method

.method public getGameManager()Lengine/game/logic/GameManager;
    .locals 1

    .prologue
    .line 277
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    return-object v0
.end method

.method public getThread()Ljava/lang/Thread;
    .locals 1

    .prologue
    .line 281
    iget-object v0, p0, Lengine/game/MainGamePanel;->thread:Lengine/game/MainThread;

    return-object v0
.end method

.method public listenerDialog()V
    .locals 0

    .prologue
    .line 119
    return-void
.end method

.method public loadMap()V
    .locals 2

    .prologue
    .line 122
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/MainGamePanel;->loading:Z

    .line 123
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lengine/game/MainGamePanel$1;

    invoke-direct {v1, p0}, Lengine/game/MainGamePanel$1;-><init>(Lengine/game/MainGamePanel;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lengine/game/MainGamePanel;->t:Ljava/lang/Thread;

    .line 132
    iget-object v0, p0, Lengine/game/MainGamePanel;->t:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 134
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v0, 0x1

    .line 214
    const/4 v1, 0x4

    if-ne p1, v1, :cond_1

    .line 216
    iget-object v1, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    iget-boolean v1, v1, Lengine/game/logic/GameManager;->reloading:Z

    if-eqz v1, :cond_0

    .line 217
    invoke-super {p0, p1, p2}, Landroid/view/SurfaceView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    .line 225
    :cond_0
    :goto_0
    return v0

    .line 221
    :cond_1
    const/16 v1, 0x54

    if-eq p1, v1, :cond_0

    .line 225
    invoke-super {p0, p1, p2}, Landroid/view/SurfaceView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v3, 0x1

    .line 172
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1

    .line 173
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Lengine/game/logic/GameManager;->handleActionDown(II)V

    .line 179
    :cond_0
    :goto_0
    return v3

    .line 174
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 175
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Lengine/game/logic/GameManager;->handleActionMove(II)V

    goto :goto_0

    .line 176
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v3, :cond_0

    .line 177
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Lengine/game/logic/GameManager;->handleActionUp(II)V

    goto :goto_0
.end method

.method public render(Landroid/graphics/Canvas;)V
    .locals 1
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 183
    if-eqz p1, :cond_0

    .line 185
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 186
    iget-boolean v0, p0, Lengine/game/MainGamePanel;->loading:Z

    if-eqz v0, :cond_1

    .line 187
    invoke-direct {p0, p1}, Lengine/game/MainGamePanel;->loading(Landroid/graphics/Canvas;)V

    .line 194
    :cond_0
    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/MainGamePanel;->draw:Z

    .line 196
    return-void

    .line 189
    :cond_1
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    invoke-virtual {v0, p1}, Lengine/game/logic/GameManager;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 3
    .param p1, "holder"    # Landroid/view/SurfaceHolder;
    .param p2, "format"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .prologue
    .line 69
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/game/MainGamePanel;->draw:Z

    .line 72
    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getWidth()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHeight()I

    move-result v0

    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHeight()I

    move-result v1

    if-le v0, v1, :cond_1

    .line 74
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lengine/game/logic/GameManager;->screenSize(II)V

    .line 80
    :cond_0
    :goto_0
    return-void

    .line 76
    :cond_1
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getWidth()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lengine/game/logic/GameManager;->screenSize(II)V

    goto :goto_0
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 4
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    const/4 v3, 0x1

    .line 88
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/game/MainGamePanel;->draw:Z

    .line 89
    iget-object v0, p0, Lengine/game/MainGamePanel;->thread:Lengine/game/MainThread;

    if-nez v0, :cond_2

    .line 92
    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getWidth()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHeight()I

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHeight()I

    move-result v1

    if-le v0, v1, :cond_1

    .line 94
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lengine/game/logic/GameManager;->screenSize(II)V

    .line 100
    :cond_0
    :goto_0
    new-instance v0, Lengine/touchpanel/TouchPanelLoader;

    sget-object v1, Lengine/game/MainGamePanel;->context:Landroid/content/Context;

    sget-object v2, Lengine/game/MainGamePanel;->startActivty:Landroid/app/Activity;

    invoke-direct {v0, v1, v2}, Lengine/touchpanel/TouchPanelLoader;-><init>(Landroid/content/Context;Landroid/app/Activity;)V

    iput-object v0, p0, Lengine/game/MainGamePanel;->loadBg:Lengine/touchpanel/TouchPanelLoader;

    .line 101
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lengine/game/MainGamePanel;->paint:Landroid/graphics/Paint;

    .line 103
    new-instance v0, Lengine/game/MainThread;

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lengine/game/MainThread;-><init>(Landroid/view/SurfaceHolder;Lengine/game/MainGamePanel;)V

    iput-object v0, p0, Lengine/game/MainGamePanel;->thread:Lengine/game/MainThread;

    .line 104
    iget-object v0, p0, Lengine/game/MainGamePanel;->thread:Lengine/game/MainThread;

    invoke-virtual {v0, v3}, Lengine/game/MainThread;->setRunning(Z)V

    .line 105
    iget-object v0, p0, Lengine/game/MainGamePanel;->thread:Lengine/game/MainThread;

    invoke-virtual {v0}, Lengine/game/MainThread;->start()V

    .line 106
    invoke-virtual {p0}, Lengine/game/MainGamePanel;->loadMap()V

    .line 115
    :goto_1
    return-void

    .line 96
    :cond_1
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getWidth()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lengine/game/logic/GameManager;->screenSize(II)V

    goto :goto_0

    .line 110
    :cond_2
    new-instance v0, Lengine/game/MainThread;

    invoke-virtual {p0}, Lengine/game/MainGamePanel;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lengine/game/MainThread;-><init>(Landroid/view/SurfaceHolder;Lengine/game/MainGamePanel;)V

    iput-object v0, p0, Lengine/game/MainGamePanel;->thread:Lengine/game/MainThread;

    .line 111
    iget-object v0, p0, Lengine/game/MainGamePanel;->thread:Lengine/game/MainThread;

    invoke-virtual {v0, v3}, Lengine/game/MainThread;->setRunning(Z)V

    .line 112
    iget-object v0, p0, Lengine/game/MainGamePanel;->thread:Lengine/game/MainThread;

    invoke-virtual {v0}, Lengine/game/MainThread;->start()V

    goto :goto_1
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 2
    .param p1, "holder"    # Landroid/view/SurfaceHolder;

    .prologue
    const/4 v1, 0x0

    .line 143
    iget-object v0, p0, Lengine/game/MainGamePanel;->thread:Lengine/game/MainThread;

    invoke-virtual {v0, v1}, Lengine/game/MainThread;->setRunning(Z)V

    .line 144
    const/4 v0, 0x1

    iput-boolean v0, p0, Lengine/game/MainGamePanel;->retry:Z

    .line 145
    iput-boolean v1, p0, Lengine/game/MainGamePanel;->draw:Z

    .line 147
    :goto_0
    iget-boolean v0, p0, Lengine/game/MainGamePanel;->retry:Z

    if-nez v0, :cond_0

    .line 167
    return-void

    .line 151
    :cond_0
    :try_start_0
    iget-object v0, p0, Lengine/game/MainGamePanel;->thread:Lengine/game/MainThread;

    invoke-virtual {v0}, Lengine/game/MainThread;->join()V

    .line 152
    const/4 v0, 0x0

    iput-boolean v0, p0, Lengine/game/MainGamePanel;->retry:Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 155
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public update(I)V
    .locals 1
    .param p1, "elapsedTime"    # I

    .prologue
    .line 235
    iget-object v0, p0, Lengine/game/MainGamePanel;->gm:Lengine/game/logic/GameManager;

    invoke-virtual {v0, p1}, Lengine/game/logic/GameManager;->update(I)V

    .line 237
    return-void
.end method
