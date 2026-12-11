.class public Lengine/game/MainThread;
.super Ljava/lang/Thread;
.source "MainThread.java"


# static fields
.field private static final FRAME_PERIOD:I = 0x19

.field private static final MAX_FPS:I = 0x28

.field private static final TAG:Ljava/lang/String;

.field public static resetTime:Z


# instance fields
.field private gamePanel:Lengine/game/MainGamePanel;

.field private handler:Landroid/os/Handler;

.field private running:Z

.field private surfaceHolder:Landroid/view/SurfaceHolder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 24
    const-class v0, Lengine/game/MainThread;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lengine/game/MainThread;->TAG:Ljava/lang/String;

    .line 64
    const/4 v0, 0x1

    sput-boolean v0, Lengine/game/MainThread;->resetTime:Z

    return-void
.end method

.method public constructor <init>(Landroid/view/SurfaceHolder;Lengine/game/MainGamePanel;)V
    .locals 1
    .param p1, "surfaceHolder"    # Landroid/view/SurfaceHolder;
    .param p2, "gamePanel"    # Lengine/game/MainGamePanel;

    .prologue
    .line 87
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 66
    new-instance v0, Lengine/game/MainThread$1;

    invoke-direct {v0, p0}, Lengine/game/MainThread$1;-><init>(Lengine/game/MainThread;)V

    iput-object v0, p0, Lengine/game/MainThread;->handler:Landroid/os/Handler;

    .line 88
    iput-object p1, p0, Lengine/game/MainThread;->surfaceHolder:Landroid/view/SurfaceHolder;

    .line 89
    iput-object p2, p0, Lengine/game/MainThread;->gamePanel:Lengine/game/MainGamePanel;

    .line 90
    return-void
.end method

.method static synthetic access$0(Lengine/game/MainThread;)Lengine/game/MainGamePanel;
    .locals 1

    .prologue
    .line 62
    iget-object v0, p0, Lengine/game/MainThread;->gamePanel:Lengine/game/MainGamePanel;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 11

    .prologue
    const/4 v10, 0x0

    .line 103
    const-wide/16 v4, 0x0

    .line 107
    .local v4, "realDiff":J
    const/4 v3, 0x0

    .line 109
    .local v3, "sleepTime":I
    :goto_0
    iget-boolean v8, p0, Lengine/game/MainThread;->running:Z

    if-nez v8, :cond_0

    .line 175
    return-void

    .line 110
    :cond_0
    const/4 v2, 0x0

    .line 113
    .local v2, "canvas":Landroid/graphics/Canvas;
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 115
    .local v0, "beginTime":J
    :try_start_0
    iget-object v8, p0, Lengine/game/MainThread;->surfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v8}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v2

    .line 120
    sget-boolean v8, Lengine/game/MainThread;->resetTime:Z

    if-eqz v8, :cond_1

    .line 122
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 123
    const-wide/16 v4, 0x0

    .line 124
    const/4 v8, 0x0

    sput-boolean v8, Lengine/game/MainThread;->resetTime:Z

    .line 126
    :cond_1
    iget-object v8, p0, Lengine/game/MainThread;->gamePanel:Lengine/game/MainGamePanel;

    long-to-int v9, v4

    invoke-virtual {v8, v9}, Lengine/game/MainGamePanel;->update(I)V

    .line 129
    iget-object v8, p0, Lengine/game/MainThread;->gamePanel:Lengine/game/MainGamePanel;

    invoke-virtual {v8, v2}, Lengine/game/MainGamePanel;->render(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 150
    if-eqz v2, :cond_2

    .line 151
    iget-object v8, p0, Lengine/game/MainThread;->gamePanel:Lengine/game/MainGamePanel;

    invoke-virtual {v8}, Lengine/game/MainGamePanel;->dofinally()V

    .line 153
    iget-object v8, p0, Lengine/game/MainThread;->surfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v8, v2}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 154
    sget-boolean v8, Lengine/tools/DataStatic;->dialog:Z

    if-eqz v8, :cond_2

    sget-boolean v8, Lengine/game/logic/GameManager;->showDialog:Z

    if-eqz v8, :cond_2

    .line 155
    iget-object v8, p0, Lengine/game/MainThread;->handler:Landroid/os/Handler;

    invoke-virtual {v8, v10}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 158
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long v6, v8, v0

    .line 161
    .local v6, "timeDiff":J
    const-wide/16 v8, 0x19

    sub-long/2addr v8, v6

    long-to-int v3, v8

    .line 163
    if-lez v3, :cond_3

    .line 169
    int-to-long v8, v3

    :try_start_1
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 172
    :cond_3
    :goto_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long v4, v8, v0

    goto :goto_0

    .line 147
    .end local v6    # "timeDiff":J
    :catchall_0
    move-exception v8

    .line 150
    if-eqz v2, :cond_4

    .line 151
    iget-object v9, p0, Lengine/game/MainThread;->gamePanel:Lengine/game/MainGamePanel;

    invoke-virtual {v9}, Lengine/game/MainGamePanel;->dofinally()V

    .line 153
    iget-object v9, p0, Lengine/game/MainThread;->surfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v9, v2}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 154
    sget-boolean v9, Lengine/tools/DataStatic;->dialog:Z

    if-eqz v9, :cond_4

    sget-boolean v9, Lengine/game/logic/GameManager;->showDialog:Z

    if-eqz v9, :cond_4

    .line 155
    iget-object v9, p0, Lengine/game/MainThread;->handler:Landroid/os/Handler;

    invoke-virtual {v9, v10}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 157
    :cond_4
    throw v8

    .line 170
    .restart local v6    # "timeDiff":J
    :catch_0
    move-exception v8

    goto :goto_1
.end method

.method public setRunning(Z)V
    .locals 0
    .param p1, "running"    # Z

    .prologue
    .line 83
    iput-boolean p1, p0, Lengine/game/MainThread;->running:Z

    .line 84
    return-void
.end method
