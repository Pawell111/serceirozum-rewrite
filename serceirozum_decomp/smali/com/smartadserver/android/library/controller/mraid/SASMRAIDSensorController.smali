.class public Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;
.super Ljava/lang/Object;
.source "SASMRAIDSensorController.java"


# static fields
.field public static MRAID_SENSOR_JS_NAME:Ljava/lang/String; = null

.field private static final TAG:Ljava/lang/String; = "SASMRAIDSensorController"


# instance fields
.field final INTERVAL:I

.field private mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

.field private mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

.field private mHeadingEnabled:Z

.field private mLastX:F

.field private mLastY:F

.field private mLastZ:F

.field private mShakeEnabled:Z

.field private mTiltEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const-string v0, "mraidsensor"

    sput-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->MRAID_SENSOR_JS_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/smartadserver/android/library/ui/SASAdView;)V
    .locals 3
    .param p1, "adView"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/16 v0, 0x3e8

    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->INTERVAL:I

    .line 26
    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mLastX:F

    .line 27
    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mLastY:F

    .line 28
    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mLastZ:F

    .line 30
    iput-boolean v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mShakeEnabled:Z

    .line 31
    iput-boolean v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mTiltEnabled:Z

    .line 32
    iput-boolean v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mHeadingEnabled:Z

    .line 42
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    .line 43
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {p1}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;-><init>(Landroid/content/Context;Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    .line 44
    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->init()V

    .line 45
    return-void
.end method


# virtual methods
.method public disableListeners()V
    .locals 1

    .prologue
    .line 185
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->stopAllListeners()V

    .line 186
    return-void
.end method

.method public enableListeners()V
    .locals 1

    .prologue
    .line 190
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mShakeEnabled:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->startTrackingShake()V

    .line 191
    :cond_0
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mTiltEnabled:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->startTrackingTilt()V

    .line 192
    :cond_1
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mHeadingEnabled:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->startTrackingHeading()V

    .line 193
    :cond_2
    return-void
.end method

.method public getHeading()F
    .locals 1

    .prologue
    .line 180
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->getHeading()F

    move-result v0

    return v0
.end method

.method public getTilt()Ljava/lang/String;
    .locals 3

    .prologue
    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{ x : \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mLastX:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\", y : \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mLastY:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\", z : \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mLastZ:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 159
    .local v0, "tilt":Ljava/lang/String;
    return-object v0
.end method

.method public init()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 48
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->stopAllListeners()V

    .line 49
    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mShakeEnabled:Z

    .line 50
    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mTiltEnabled:Z

    .line 51
    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mHeadingEnabled:Z

    .line 52
    return-void
.end method

.method public isTrackingHeading()Z
    .locals 1

    .prologue
    .line 120
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mHeadingEnabled:Z

    return v0
.end method

.method public isTrackingShake()Z
    .locals 1

    .prologue
    .line 124
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mShakeEnabled:Z

    return v0
.end method

.method public isTrackingTilt()Z
    .locals 1

    .prologue
    .line 116
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mTiltEnabled:Z

    return v0
.end method

.method public onHeadingChange(F)V
    .locals 6
    .param p1, "f"    # F

    .prologue
    .line 168
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mraid.fireHeadingChangeEvent("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    float-to-double v2, p1

    const-wide v4, 0x404ca5dc1a63c1f8L    # 57.29577951308232

    mul-double/2addr v2, v4

    double-to-int v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ");"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 170
    .local v0, "script":Ljava/lang/String;
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->injectJavaScript(Ljava/lang/String;)V

    .line 171
    return-void
.end method

.method public onShake()V
    .locals 2

    .prologue
    .line 131
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    const-string v1, "mraid.fireShakeEvent()"

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->injectJavaScript(Ljava/lang/String;)V

    .line 132
    return-void
.end method

.method public onTilt(FFF)V
    .locals 3
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "z"    # F

    .prologue
    .line 142
    iput p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mLastX:F

    .line 143
    iput p2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mLastY:F

    .line 144
    iput p3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mLastZ:F

    .line 146
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mraid.fireTiltChangeEvent("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->getTilt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 148
    .local v0, "script":Ljava/lang/String;
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->injectJavaScript(Ljava/lang/String;)V

    .line 149
    return-void
.end method

.method public startHeadingListener()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 99
    const-string v0, "SASMRAIDSensorController"

    const-string v1, "startHeadingListener"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mHeadingEnabled:Z

    .line 101
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->startTrackingHeading()V

    .line 102
    return-void
.end method

.method public startShakeListener()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 69
    const-string v0, "SASMRAIDSensorController"

    const-string v1, "startShakeListener"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mShakeEnabled:Z

    .line 71
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->startTrackingShake()V

    .line 72
    return-void
.end method

.method public startTiltListener()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 59
    const-string v0, "SASMRAIDSensorController"

    const-string v1, "startTiltListener"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mTiltEnabled:Z

    .line 61
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->startTrackingTilt()V

    .line 62
    return-void
.end method

.method public stopHeadingListener()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 109
    const-string v0, "SASMRAIDSensorController"

    const-string v1, "stopHeadingListener"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mHeadingEnabled:Z

    .line 111
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->stopTrackingHeading()V

    .line 112
    return-void
.end method

.method public stopShakeListener()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 89
    const-string v0, "SASMRAIDSensorController"

    const-string v1, "stopShakeListener"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mShakeEnabled:Z

    .line 91
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->stopTrackingShake()V

    .line 92
    return-void
.end method

.method public stopTiltListener()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 79
    const-string v0, "SASMRAIDSensorController"

    const-string v1, "stopTiltListener"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mTiltEnabled:Z

    .line 81
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->mAcceleratorListener:Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->stopTrackingTilt()V

    .line 82
    return-void
.end method
