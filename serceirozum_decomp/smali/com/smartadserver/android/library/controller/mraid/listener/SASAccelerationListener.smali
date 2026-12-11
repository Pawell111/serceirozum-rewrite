.class public Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;
.super Ljava/lang/Object;
.source "SASAccelerationListener.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# static fields
.field private static final FORCE_THRESHOLD:I = 0x1f4

.field private static final SHAKE_COUNT:I = 0x2

.field private static final SHAKE_DURATION:I = 0x3e8

.field private static final SHAKE_TIMEOUT:I = 0x1f4

.field private static final TIME_THRESHOLD:I = 0x64


# instance fields
.field private bAccReady:Z

.field private bMagReady:Z

.field private mAccVals:[F

.field private mActualOrientation:[F

.field mKey:Ljava/lang/String;

.field private mLastAccVals:[F

.field private mLastForce:J

.field private mLastShake:J

.field private mLastTime:J

.field private mMagVals:[F

.field mSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

.field private mSensorDelay:I

.field private mShakeCount:I

.field registeredHeadingListeners:I

.field registeredShakeListeners:I

.field registeredTiltListeners:I

.field private sensorManager:Landroid/hardware/SensorManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "sensorController"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x3

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredTiltListeners:I

    .line 43
    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredShakeListeners:I

    .line 44
    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredHeadingListeners:I

    .line 47
    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mSensorDelay:I

    .line 53
    new-array v0, v1, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    .line 56
    new-array v0, v1, [F

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastAccVals:[F

    .line 57
    new-array v0, v1, [F

    fill-array-data v0, :array_2

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mActualOrientation:[F

    .line 62
    iput-object p2, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    .line 63
    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->sensorManager:Landroid/hardware/SensorManager;

    .line 65
    return-void

    .line 53
    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    .line 56
    :array_1
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    .line 57
    :array_2
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
    .end array-data
.end method

.method private start()V
    .locals 4

    .prologue
    .line 154
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->sensorManager:Landroid/hardware/SensorManager;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object v0

    .line 155
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Sensor;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 156
    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->sensorManager:Landroid/hardware/SensorManager;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/Sensor;

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mSensorDelay:I

    invoke-virtual {v2, p0, v1, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 160
    :cond_0
    return-void
.end method

.method private startMag()V
    .locals 4

    .prologue
    .line 132
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->sensorManager:Landroid/hardware/SensorManager;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object v0

    .line 133
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Sensor;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 134
    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->sensorManager:Landroid/hardware/SensorManager;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/Sensor;

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mSensorDelay:I

    invoke-virtual {v2, p0, v1, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 135
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->start()V

    .line 139
    :cond_0
    return-void
.end method


# virtual methods
.method public getHeading()F
    .locals 2

    .prologue
    .line 242
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mActualOrientation:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .prologue
    .line 175
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 12
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .prologue
    .line 181
    iget-object v7, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v7}, Landroid/hardware/Sensor;->getType()I

    move-result v7

    packed-switch v7, :pswitch_data_0

    .line 194
    :goto_0
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mMagVals:[F

    if-eqz v7, :cond_0

    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    if-eqz v7, :cond_0

    iget-boolean v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->bAccReady:Z

    if-eqz v7, :cond_0

    iget-boolean v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->bMagReady:Z

    if-eqz v7, :cond_0

    .line 195
    const/4 v7, 0x0

    iput-boolean v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->bAccReady:Z

    .line 196
    const/4 v7, 0x0

    iput-boolean v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->bMagReady:Z

    .line 197
    const/16 v7, 0x9

    new-array v1, v7, [F

    .line 198
    .local v1, "R":[F
    const/16 v7, 0x9

    new-array v0, v7, [F

    .line 199
    .local v0, "I":[F
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    iget-object v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mMagVals:[F

    invoke-static {v1, v0, v7, v8}, Landroid/hardware/SensorManager;->getRotationMatrix([F[F[F[F)Z

    .line 201
    const/4 v7, 0x3

    new-array v7, v7, [F

    iput-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mActualOrientation:[F

    .line 203
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mActualOrientation:[F

    invoke-static {v1, v7}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    .line 204
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    iget-object v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mActualOrientation:[F

    const/4 v9, 0x0

    aget v8, v8, v9

    invoke-virtual {v7, v8}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->onHeadingChange(F)V

    .line 206
    .end local v0    # "I":[F
    .end local v1    # "R":[F
    :cond_0
    iget-object v7, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v7}, Landroid/hardware/Sensor;->getType()I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_4

    .line 207
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 209
    .local v4, "now":J
    iget-wide v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastForce:J

    sub-long v8, v4, v8

    const-wide/16 v10, 0x1f4

    cmp-long v7, v8, v10

    if-lez v7, :cond_1

    .line 210
    const/4 v7, 0x0

    iput v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mShakeCount:I

    .line 213
    :cond_1
    iget-wide v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastTime:J

    sub-long v8, v4, v8

    const-wide/16 v10, 0x64

    cmp-long v7, v8, v10

    if-lez v7, :cond_4

    .line 214
    iget-wide v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastTime:J

    sub-long v2, v4, v8

    .line 215
    .local v2, "diff":J
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    const/4 v8, 0x0

    aget v7, v7, v8

    iget-object v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    const/4 v9, 0x1

    aget v8, v8, v9

    add-float/2addr v7, v8

    iget-object v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    const/4 v9, 0x2

    aget v8, v8, v9

    add-float/2addr v7, v8

    iget-object v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastAccVals:[F

    const/4 v9, 0x0

    aget v8, v8, v9

    sub-float/2addr v7, v8

    iget-object v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastAccVals:[F

    const/4 v9, 0x1

    aget v8, v8, v9

    sub-float/2addr v7, v8

    iget-object v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastAccVals:[F

    const/4 v9, 0x2

    aget v8, v8, v9

    sub-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    long-to-float v8, v2

    div-float/2addr v7, v8

    const v8, 0x461c4000    # 10000.0f

    mul-float v6, v7, v8

    .line 219
    .local v6, "speed":F
    const/high16 v7, 0x43fa0000    # 500.0f

    cmpl-float v7, v6, v7

    if-lez v7, :cond_3

    .line 221
    iget v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mShakeCount:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mShakeCount:I

    const/4 v8, 0x2

    if-lt v7, v8, :cond_2

    iget-wide v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastShake:J

    sub-long v8, v4, v8

    const-wide/16 v10, 0x3e8

    cmp-long v7, v8, v10

    if-lez v7, :cond_2

    .line 222
    iput-wide v4, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastShake:J

    .line 223
    const/4 v7, 0x0

    iput v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mShakeCount:I

    .line 224
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    invoke-virtual {v7}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->onShake()V

    .line 226
    :cond_2
    iput-wide v4, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastForce:J

    .line 228
    :cond_3
    iput-wide v4, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastTime:J

    .line 229
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    iget-object v8, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    const/4 v9, 0x0

    aget v8, v8, v9

    iget-object v9, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    const/4 v10, 0x1

    aget v9, v9, v10

    iget-object v10, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    const/4 v11, 0x2

    aget v10, v10, v11

    invoke-virtual {v7, v8, v9, v10}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->onTilt(FFF)V

    .line 234
    .end local v2    # "diff":J
    .end local v4    # "now":J
    .end local v6    # "speed":F
    :cond_4
    return-void

    .line 184
    :pswitch_0
    iget-object v7, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {v7}, [F->clone()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    iput-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mMagVals:[F

    .line 185
    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->bMagReady:Z

    goto/16 :goto_0

    .line 189
    :pswitch_1
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    iput-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mLastAccVals:[F

    .line 190
    iget-object v7, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-virtual {v7}, [F->clone()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    iput-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mAccVals:[F

    .line 191
    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->bAccReady:Z

    goto/16 :goto_0

    .line 181
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setSensorDelay(I)V
    .locals 1
    .param p1, "delay"    # I

    .prologue
    .line 73
    iput p1, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->mSensorDelay:I

    .line 74
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredTiltListeners:I

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredShakeListeners:I

    if-lez v0, :cond_1

    .line 75
    :cond_0
    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->stop()V

    .line 76
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->start()V

    .line 78
    :cond_1
    return-void
.end method

.method public startTrackingHeading()V
    .locals 1

    .prologue
    .line 123
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredHeadingListeners:I

    if-nez v0, :cond_0

    .line 124
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->startMag()V

    .line 125
    :cond_0
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredHeadingListeners:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredHeadingListeners:I

    .line 126
    return-void
.end method

.method public startTrackingShake()V
    .locals 1

    .prologue
    .line 102
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredShakeListeners:I

    if-nez v0, :cond_0

    .line 103
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->setSensorDelay(I)V

    .line 104
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->start()V

    .line 106
    :cond_0
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredShakeListeners:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredShakeListeners:I

    .line 107
    return-void
.end method

.method public startTrackingTilt()V
    .locals 1

    .prologue
    .line 84
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredTiltListeners:I

    if-nez v0, :cond_0

    .line 85
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->start()V

    .line 86
    :cond_0
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredTiltListeners:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredTiltListeners:I

    .line 87
    return-void
.end method

.method public stop()V
    .locals 1

    .prologue
    .line 166
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredHeadingListeners:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredShakeListeners:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredTiltListeners:I

    if-nez v0, :cond_0

    .line 167
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->sensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 169
    :cond_0
    return-void
.end method

.method public stopAllListeners()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 249
    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredTiltListeners:I

    .line 250
    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredShakeListeners:I

    .line 251
    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredHeadingListeners:I

    .line 253
    :try_start_0
    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 256
    :goto_0
    return-void

    .line 254
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public stopTrackingHeading()V
    .locals 1

    .prologue
    .line 145
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredHeadingListeners:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredHeadingListeners:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredHeadingListeners:I

    if-nez v0, :cond_0

    .line 146
    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->stop()V

    .line 148
    :cond_0
    return-void
.end method

.method public stopTrackingShake()V
    .locals 1

    .prologue
    .line 113
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredShakeListeners:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredShakeListeners:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredShakeListeners:I

    if-nez v0, :cond_0

    .line 114
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->setSensorDelay(I)V

    .line 115
    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->stop()V

    .line 117
    :cond_0
    return-void
.end method

.method public stopTrackingTilt()V
    .locals 1

    .prologue
    .line 93
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredTiltListeners:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredTiltListeners:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->registeredTiltListeners:I

    if-nez v0, :cond_0

    .line 94
    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/listener/SASAccelerationListener;->stop()V

    .line 96
    :cond_0
    return-void
.end method
