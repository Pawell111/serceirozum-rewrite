.class public Lcom/smartadserver/android/library/ui/SASVideoView;
.super Landroid/widget/VideoView;
.source "SASVideoView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;
    }
.end annotation


# static fields
.field public static final DEFAULT_VOLUME:I = 0x5

.field private static final TAG:Ljava/lang/String; = "SASVideoView"


# instance fields
.field private isReleased:Z

.field private mAudioManager:Landroid/media/AudioManager;

.field private mForceHeight:I

.field private mForceWidth:I

.field private mMutedVolume:I

.field private mOnVideoViewVisibilityChangedListener:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    .line 32
    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceHeight:I

    .line 33
    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceWidth:I

    .line 34
    iput-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->isReleased:Z

    .line 37
    const/4 v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    .line 48
    invoke-direct {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->init()V

    .line 49
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1, p2}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 32
    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceHeight:I

    .line 33
    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceWidth:I

    .line 34
    iput-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->isReleased:Z

    .line 37
    const/4 v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    .line 53
    invoke-direct {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->init()V

    .line 54
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceHeight:I

    .line 33
    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceWidth:I

    .line 34
    iput-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->isReleased:Z

    .line 37
    const/4 v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    .line 58
    invoke-direct {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->init()V

    .line 59
    return-void
.end method

.method static synthetic access$000(Lcom/smartadserver/android/library/ui/SASVideoView;)I
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASVideoView;

    .prologue
    .line 27
    iget v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceWidth:I

    return v0
.end method

.method static synthetic access$100(Lcom/smartadserver/android/library/ui/SASVideoView;)I
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASVideoView;

    .prologue
    .line 27
    iget v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceHeight:I

    return v0
.end method

.method public static getImageViewButton(Landroid/content/Context;Landroid/graphics/Bitmap;II)Landroid/widget/ImageView;
    .locals 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "image"    # Landroid/graphics/Bitmap;
    .param p2, "horizontalAlignment"    # I
    .param p3, "verticalAlignment"    # I

    .prologue
    const/4 v11, 0x1

    const/high16 v10, 0x40c00000    # 6.0f

    .line 218
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 219
    .local v4, "imageView":Landroid/widget/ImageView;
    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 220
    invoke-virtual {v4, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 222
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 223
    .local v1, "dm":Landroid/util/DisplayMetrics;
    iget v8, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x40200000    # 2.5f

    div-float v0, v8, v9

    .line 226
    .local v0, "densityFactor":F
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v0

    div-float/2addr v8, v10

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 227
    .local v5, "marginX":I
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v0

    div-float/2addr v8, v10

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 228
    .local v6, "marginY":I
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v0

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    mul-int/lit8 v9, v5, 0x2

    add-int v7, v8, v9

    .line 229
    .local v7, "width":I
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v0

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    mul-int/lit8 v9, v6, 0x2

    add-int v2, v8, v9

    .line 231
    .local v2, "height":I
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v3, v7, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 232
    .local v3, "iconLp":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {v3, p3, v11}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 233
    invoke-virtual {v3, p2, v11}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 236
    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 237
    invoke-virtual {v4, v5, v6, v5, v6}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 239
    return-object v4
.end method

.method private init()V
    .locals 2

    .prologue
    .line 62
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mAudioManager:Landroid/media/AudioManager;

    .line 63
    return-void
.end method

.method private removeView()V
    .locals 1

    .prologue
    .line 212
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 213
    return-void
.end method


# virtual methods
.method public addBufferingProgressBar(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/widget/ProgressBar;
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v2, -0x2

    .line 127
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {v0, p1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 129
    .local v0, "bufferingProgressBar":Landroid/widget/ProgressBar;
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 130
    .local v1, "progressBarLp":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v2, 0xd

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 131
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 135
    return-object v0
.end method

.method public addMuteButton(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "parent"    # Landroid/view/ViewGroup;
    .param p3, "onMuteButtonClickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    const/16 v3, 0xc

    const/16 v2, 0xb

    .line 153
    const/4 v0, 0x0

    .line 155
    .local v0, "buttonMute":Landroid/widget/ImageView;
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->getCurrentVolume()I

    move-result v1

    if-eqz v1, :cond_0

    .line 156
    sget-object v1, Lcom/smartadserver/android/library/res/SASBitmapResources;->MUTE_BUTTON:Landroid/graphics/Bitmap;

    invoke-static {p1, v1, v2, v3}, Lcom/smartadserver/android/library/ui/SASVideoView;->getImageViewButton(Landroid/content/Context;Landroid/graphics/Bitmap;II)Landroid/widget/ImageView;

    move-result-object v0

    .line 162
    :goto_0
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 169
    return-object v0

    .line 158
    :cond_0
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->muteAudio()V

    .line 159
    sget-object v1, Lcom/smartadserver/android/library/res/SASBitmapResources;->UNMUTE_BUTTON:Landroid/graphics/Bitmap;

    invoke-static {p1, v1, v2, v3}, Lcom/smartadserver/android/library/ui/SASVideoView;->getImageViewButton(Landroid/content/Context;Landroid/graphics/Bitmap;II)Landroid/widget/ImageView;

    move-result-object v0

    goto :goto_0
.end method

.method public addPlayButton(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "parent"    # Landroid/view/ViewGroup;
    .param p3, "onPauseButtonClickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 139
    sget-object v1, Lcom/smartadserver/android/library/res/SASBitmapResources;->PLAY_BUTTON:Landroid/graphics/Bitmap;

    const/16 v2, 0x9

    const/16 v3, 0xc

    invoke-static {p1, v1, v2, v3}, Lcom/smartadserver/android/library/ui/SASVideoView;->getImageViewButton(Landroid/content/Context;Landroid/graphics/Bitmap;II)Landroid/widget/ImageView;

    move-result-object v0

    .line 142
    .local v0, "buttonPlay":Landroid/widget/ImageView;
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 149
    return-object v0
.end method

.method public getCurrentVolume()I
    .locals 2

    .prologue
    .line 107
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    return v0
.end method

.method public getOnVideoViewVisibilityChangedListener()Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;
    .locals 1

    .prologue
    .line 103
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mOnVideoViewVisibilityChangedListener:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;

    return-object v0
.end method

.method public isMuted()Z
    .locals 2

    .prologue
    .line 119
    iget v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public muteAudio()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 90
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->getCurrentVolume()I

    move-result v0

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    .line 91
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v2, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 92
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .prologue
    .line 186
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASVideoView;->setOnVideoViewVisibilityChangedListener(Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;)V

    .line 187
    invoke-super {p0}, Landroid/widget/VideoView;->onDetachedFromWindow()V

    .line 188
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 85
    iget v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceWidth:I

    iget v1, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceHeight:I

    invoke-virtual {p0, v0, v1}, Lcom/smartadserver/android/library/ui/SASVideoView;->setMeasuredDimension(II)V

    .line 86
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 2
    .param p1, "visibility"    # I

    .prologue
    .line 174
    invoke-super {p0, p1}, Landroid/widget/VideoView;->onWindowVisibilityChanged(I)V

    .line 176
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mOnVideoViewVisibilityChangedListener:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_0

    .line 177
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mOnVideoViewVisibilityChangedListener:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;

    .line 178
    .local v0, "listener":Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;
    if-eqz v0, :cond_0

    .line 179
    invoke-interface {v0, p1}, Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;->onVideoViewVisibilityChanged(I)V

    .line 182
    .end local v0    # "listener":Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;
    :cond_0
    return-void
.end method

.method public release()V
    .locals 2

    .prologue
    .line 195
    iget-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->isReleased:Z

    if-eqz v0, :cond_1

    .line 209
    :cond_0
    :goto_0
    return-void

    .line 198
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->isReleased:Z

    .line 200
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->stopPlayback()V

    .line 201
    invoke-direct {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->removeView()V

    .line 202
    iget v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 203
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->unMuteAudio()V

    goto :goto_0
.end method

.method public removeOnVideoViewVisibilityChangedListener()V
    .locals 1

    .prologue
    .line 99
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mOnVideoViewVisibilityChangedListener:Ljava/lang/ref/WeakReference;

    .line 100
    return-void
.end method

.method public setBounds(IIII)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I

    .prologue
    .line 68
    iput p4, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceHeight:I

    .line 69
    iput p3, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mForceWidth:I

    .line 71
    new-instance v0, Lcom/smartadserver/android/library/ui/SASVideoView$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/smartadserver/android/library/ui/SASVideoView$1;-><init>(Lcom/smartadserver/android/library/ui/SASVideoView;II)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASVideoView;->post(Ljava/lang/Runnable;)Z

    .line 81
    return-void
.end method

.method public setMutedVolume(I)V
    .locals 0
    .param p1, "mutedVolume"    # I

    .prologue
    .line 123
    iput p1, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    .line 124
    return-void
.end method

.method public setOnVideoViewVisibilityChangedListener(Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;)V
    .locals 1
    .param p1, "listener"    # Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;

    .prologue
    .line 95
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mOnVideoViewVisibilityChangedListener:Ljava/lang/ref/WeakReference;

    .line 96
    return-void
.end method

.method public unMuteAudio()V
    .locals 4

    .prologue
    .line 111
    iget v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    if-nez v0, :cond_0

    .line 112
    const/4 v0, 0x5

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    iget v2, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 115
    const/4 v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASVideoView;->mMutedVolume:I

    .line 116
    return-void
.end method
