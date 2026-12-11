.class public Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;
.super Ljava/lang/Object;
.source "SASMRAIDVideoController.java"

# interfaces
.implements Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;


# static fields
.field private static final ERROR_EVENT_NAME:Ljava/lang/String; = "sas_mediaError"

.field public static MRAID_VIDEO_JS_NAME:Ljava/lang/String; = null

.field private static final TAG:Ljava/lang/String; = "SASMRAIDVideoController"

.field private static final VIDEO_POSITION_BOTTOM:I = 0x2

.field private static final VIDEO_POSITION_MIDDLE:I = 0x1

.field private static final VIDEO_POSITION_TOP:I


# instance fields
.field private mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

.field private mBufferingProgressBar:Landroid/widget/ProgressBar;

.field private mButtonMute:Landroid/widget/ImageView;

.field private mButtonPlay:Landroid/widget/ImageView;

.field private mCloseButtonPosition:I

.field private mHandler:Landroid/os/Handler;

.field private mHandlerHasToStop:Z

.field private mHeight:I

.field private mIsVideoViewGone:Z

.field private mPositionParams:[I

.field private mPositionX:I

.field private mPositionY:I

.field private mRelativePosition:I

.field private mStartEventSent:Z

.field private mVideoConfig:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

.field private mVideoContainer:Landroid/widget/RelativeLayout;

.field private mVideoPosition:I

.field final mVideoPositionRunnable:Ljava/lang/Runnable;

.field private mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

.field private mWidth:I

.field onMuteButtonClickListener:Landroid/view/View$OnClickListener;

.field onPauseButtonClickListener:Landroid/view/View$OnClickListener;

.field public onVideoViewCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field public onVideoViewErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

.field public onVideoViewPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 43
    const-string v0, "mraidvideo"

    sput-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->MRAID_VIDEO_JS_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/smartadserver/android/library/ui/SASAdView;)V
    .locals 2
    .param p1, "adView"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    const/4 v0, 0x0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mIsVideoViewGone:Z

    .line 72
    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHandlerHasToStop:Z

    .line 268
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$2;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$2;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onVideoViewCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 286
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$3;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$3;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onVideoViewErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    .line 298
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$4;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$4;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onVideoViewPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    .line 305
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$5;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$5;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoPositionRunnable:Ljava/lang/Runnable;

    .line 321
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$6;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$6;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onPauseButtonClickListener:Landroid/view/View$OnClickListener;

    .line 333
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$7;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$7;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onMuteButtonClickListener:Landroid/view/View$OnClickListener;

    .line 82
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    .line 83
    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoContainer:Landroid/widget/RelativeLayout;

    .line 84
    return-void
.end method

.method static synthetic access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    return-object v0
.end method

.method static synthetic access$002(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;Lcom/smartadserver/android/library/ui/SASVideoView;)Lcom/smartadserver/android/library/ui/SASVideoView;
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;
    .param p1, "x1"    # Lcom/smartadserver/android/library/ui/SASVideoView;

    .prologue
    .line 40
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    return-object p1
.end method

.method static synthetic access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->getVideoView()Lcom/smartadserver/android/library/ui/SASVideoView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->addControlsIfNecessary()V

    return-void
.end method

.method static synthetic access$1100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->addBufferingProgressBar()V

    return-void
.end method

.method static synthetic access$1200(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->autostartVideoIfNecessary()V

    return-void
.end method

.method static synthetic access$1300(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->sendSASMediaEndedJavascriptEvent()V

    return-void
.end method

.method static synthetic access$1400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;
    .param p1, "x1"    # Z

    .prologue
    .line 40
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->startVideo(Z)V

    return-void
.end method

.method static synthetic access$1500(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Landroid/widget/ImageView;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonPlay:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 40
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->raiseError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Landroid/widget/ProgressBar;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mBufferingProgressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Z
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->hasInitializedVideoView()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1902(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;I)I
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;
    .param p1, "x1"    # I

    .prologue
    .line 40
    iput p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoPosition:I

    return p1
.end method

.method static synthetic access$200(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASAdView;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Z
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHandlerHasToStop:Z

    return v0
.end method

.method static synthetic access$2002(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;
    .param p1, "x1"    # Z

    .prologue
    .line 40
    iput-boolean p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHandlerHasToStop:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2200(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->pauseVideo()V

    return-void
.end method

.method static synthetic access$2300(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->sendSASMediaPlayJavascriptEvent()V

    return-void
.end method

.method static synthetic access$2400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Landroid/widget/ImageView;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonMute:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$2500(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;F)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;
    .param p1, "x1"    # F

    .prologue
    .line 40
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->sendSASMediaVolumeChangedJavascriptEvent(F)V

    return-void
.end method

.method static synthetic access$300(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoConfig:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    return-object v0
.end method

.method static synthetic access$400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    return v0
.end method

.method static synthetic access$500(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    return v0
.end method

.method static synthetic access$600(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionX:I

    return v0
.end method

.method static synthetic access$700(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionY:I

    return v0
.end method

.method static synthetic access$800(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Landroid/widget/RelativeLayout;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoContainer:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method static synthetic access$900(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)[I
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionParams:[I

    return-object v0
.end method

.method private addBufferingProgressBar()V
    .locals 3

    .prologue
    .line 250
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1, v2}, Lcom/smartadserver/android/library/ui/SASVideoView;->addBufferingProgressBar(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/widget/ProgressBar;

    move-result-object v0

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mBufferingProgressBar:Landroid/widget/ProgressBar;

    .line 251
    return-void
.end method

.method private addControlsIfNecessary()V
    .locals 4

    .prologue
    .line 260
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoConfig:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;->hasControls()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 261
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoContainer:Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onPauseButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1, v2, v3}, Lcom/smartadserver/android/library/ui/SASVideoView;->addPlayButton(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonPlay:Landroid/widget/ImageView;

    .line 263
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoConfig:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;->isAudioMuted()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoConfig:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;->hasControls()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 264
    :cond_1
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoContainer:Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onMuteButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1, v2, v3}, Lcom/smartadserver/android/library/ui/SASVideoView;->addMuteButton(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View$OnClickListener;)Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonMute:Landroid/widget/ImageView;

    .line 266
    :cond_2
    return-void
.end method

.method private autostartVideoIfNecessary()V
    .locals 1

    .prologue
    .line 254
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoConfig:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;->isAutoPlay()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 255
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->startVideo()V

    .line 257
    :cond_0
    return-void
.end method

.method private computeSizeParameters()V
    .locals 11

    .prologue
    const/4 v10, 0x4

    const/4 v5, 0x1

    const/4 v9, -0x1

    const/4 v6, 0x0

    .line 349
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionParams:[I

    const/4 v8, 0x2

    aget v7, v7, v8

    invoke-direct {p0, v7}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->getDimensionInPixel(I)I

    move-result v7

    iput v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    .line 350
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionParams:[I

    const/4 v8, 0x3

    aget v7, v7, v8

    invoke-direct {p0, v7}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->getDimensionInPixel(I)I

    move-result v7

    iput v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    .line 353
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v7}, Lcom/smartadserver/android/library/ui/SASAdView;->getWidth()I

    move-result v1

    .line 354
    .local v1, "adViewWidth":I
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v7}, Lcom/smartadserver/android/library/ui/SASAdView;->getHeight()I

    move-result v0

    .line 356
    .local v0, "adViewHeight":I
    iget v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    int-to-float v7, v7

    iget v8, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    int-to-float v8, v8

    div-float v4, v7, v8

    .line 357
    .local v4, "videoRatio":F
    int-to-float v7, v1

    int-to-float v8, v0

    div-float/2addr v7, v8

    cmpg-float v7, v7, v4

    if-gez v7, :cond_2

    move v3, v5

    .line 360
    .local v3, "matchWidth":Z
    :goto_0
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionParams:[I

    aget v7, v7, v10

    if-eq v7, v9, :cond_4

    .line 363
    iget-object v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionParams:[I

    aget v5, v5, v10

    iput v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mRelativePosition:I

    .line 365
    if-eqz v3, :cond_3

    .line 366
    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    .line 367
    iget v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    int-to-float v5, v5

    div-float/2addr v5, v4

    float-to-int v5, v5

    iput v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    .line 368
    iput v6, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionX:I

    .line 377
    :goto_1
    iget v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mRelativePosition:I

    .line 378
    .local v2, "computedPosition":I
    iget-object v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v5}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/smartadserver/android/library/util/SASUtil;->getScreenOrientation(Landroid/content/Context;)I

    move-result v5

    if-nez v5, :cond_0

    .line 380
    const/4 v2, 0x1

    .line 384
    :cond_0
    packed-switch v2, :pswitch_data_0

    .line 403
    .end local v2    # "computedPosition":I
    :cond_1
    :goto_2
    return-void

    .end local v3    # "matchWidth":Z
    :cond_2
    move v3, v6

    .line 357
    goto :goto_0

    .line 371
    .restart local v3    # "matchWidth":Z
    :cond_3
    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    .line 372
    iget v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    int-to-float v5, v5

    mul-float/2addr v5, v4

    float-to-int v5, v5

    iput v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    .line 373
    iget v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    sub-int v5, v1, v5

    div-int/lit8 v5, v5, 0x2

    iput v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionX:I

    goto :goto_1

    .line 386
    .restart local v2    # "computedPosition":I
    :pswitch_0
    iput v6, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionY:I

    goto :goto_2

    .line 390
    :pswitch_1
    iget v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    sub-int v5, v0, v5

    div-int/lit8 v5, v5, 0x2

    iput v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionY:I

    goto :goto_2

    .line 394
    :pswitch_2
    iget v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    sub-int v5, v0, v5

    iput v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionY:I

    goto :goto_2

    .line 399
    .end local v2    # "computedPosition":I
    :cond_4
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionParams:[I

    aget v7, v7, v6

    if-eq v7, v9, :cond_1

    .line 400
    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionParams:[I

    aget v6, v7, v6

    invoke-direct {p0, v6}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->getDimensionInPixel(I)I

    move-result v6

    iput v6, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionY:I

    .line 401
    iget-object v6, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionParams:[I

    aget v5, v6, v5

    invoke-direct {p0, v5}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->getDimensionInPixel(I)I

    move-result v5

    iput v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionX:I

    goto :goto_2

    .line 384
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private getDimensionInPixel(I)I
    .locals 1
    .param p1, "dpSize"    # I

    .prologue
    .line 475
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASAdView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/smartadserver/android/library/util/SASUtil;->getDimensionInPixels(ILandroid/content/res/Resources;)I

    move-result v0

    return v0
.end method

.method private getVideoView()Lcom/smartadserver/android/library/ui/SASVideoView;
    .locals 2

    .prologue
    .line 480
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->hasInitializedVideoView()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 481
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASVideoView;->release()V

    .line 482
    :cond_0
    new-instance v0, Lcom/smartadserver/android/library/ui/SASVideoView;

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/smartadserver/android/library/ui/SASVideoView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    .line 483
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    invoke-virtual {v0, p0}, Lcom/smartadserver/android/library/ui/SASVideoView;->setOnVideoViewVisibilityChangedListener(Lcom/smartadserver/android/library/ui/SASVideoView$OnVideoViewVisibilityChanged;)V

    .line 484
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mIsVideoViewGone:Z

    .line 486
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHandler:Landroid/os/Handler;

    .line 488
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    return-object v0
.end method

.method private hasInitializedVideoView()Z
    .locals 1

    .prologue
    .line 546
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private pauseVideo()V
    .locals 2

    .prologue
    .line 455
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonPlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 456
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonPlay:Landroid/widget/ImageView;

    sget-object v1, Lcom/smartadserver/android/library/res/SASBitmapResources;->PLAY_BUTTON:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 458
    :cond_0
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->sendSASMediaPauseJavascriptEvent()V

    .line 459
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASVideoView;->pause()V

    .line 460
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHandlerHasToStop:Z

    .line 461
    return-void
.end method

.method private raiseError(Ljava/lang/String;)V
    .locals 2
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 428
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    const-string v1, "sas_mediaError"

    invoke-virtual {v0, p1, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->raiseError(Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    return-void
.end method

.method private sendSASMediaEndedJavascriptEvent()V
    .locals 3

    .prologue
    .line 410
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    const-string v1, "sas_mediaEnded"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/smartadserver/android/library/ui/SASAdView;->sendJavascriptEvent(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 411
    return-void
.end method

.method private sendSASMediaPauseJavascriptEvent()V
    .locals 3

    .prologue
    .line 418
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    const-string v1, "sas_mediaPause"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/smartadserver/android/library/ui/SASAdView;->sendJavascriptEvent(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 419
    return-void
.end method

.method private sendSASMediaPlayJavascriptEvent()V
    .locals 3

    .prologue
    .line 414
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    const-string v1, "sas_mediaPlay"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/smartadserver/android/library/ui/SASAdView;->sendJavascriptEvent(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 415
    return-void
.end method

.method private sendSASMediaStartedJavascriptEvent()V
    .locals 3

    .prologue
    .line 406
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    const-string v1, "sas_mediaStarted"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/smartadserver/android/library/ui/SASAdView;->sendJavascriptEvent(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 407
    return-void
.end method

.method private sendSASMediaVolumeChangedJavascriptEvent(F)V
    .locals 3
    .param p1, "volume"    # F

    .prologue
    .line 422
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 423
    .local v0, "parameters":Ljava/util/ArrayList;
    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 424
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    const-string v2, "sas_mediaVolumeChanged"

    invoke-virtual {v1, v2, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->sendJavascriptEvent(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 425
    return-void
.end method

.method private startVideo()V
    .locals 1

    .prologue
    .line 432
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->startVideo(Z)V

    .line 433
    return-void
.end method

.method private startVideo(Z)V
    .locals 2
    .param p1, "showBufferingProgressBar"    # Z

    .prologue
    .line 436
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonPlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 437
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonPlay:Landroid/widget/ImageView;

    sget-object v1, Lcom/smartadserver/android/library/res/SASBitmapResources;->PAUSE_BUTTON:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 439
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASVideoView;->start()V

    .line 440
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoPositionRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 442
    if-eqz p1, :cond_2

    .line 443
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mBufferingProgressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 448
    :goto_0
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mStartEventSent:Z

    if-nez v0, :cond_1

    .line 449
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->sendSASMediaStartedJavascriptEvent()V

    .line 450
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mStartEventSent:Z

    .line 452
    :cond_1
    return-void

    .line 445
    :cond_2
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mBufferingProgressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0
.end method


# virtual methods
.method public onOrientationChanged()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 464
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->hasInitializedVideoView()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 465
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->computeSizeParameters()V

    .line 466
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 467
    .local v0, "lParams":Landroid/widget/RelativeLayout$LayoutParams;
    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 468
    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 469
    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionX:I

    iget v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionY:I

    invoke-virtual {v0, v1, v2, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 470
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    iget v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    invoke-virtual {v1, v4, v4, v2, v3}, Lcom/smartadserver/android/library/ui/SASVideoView;->setBounds(IIII)V

    .line 472
    .end local v0    # "lParams":Landroid/widget/RelativeLayout$LayoutParams;
    :cond_0
    return-void
.end method

.method public onVideoViewVisibilityChanged(I)V
    .locals 2
    .param p1, "newVisibility"    # I

    .prologue
    const/4 v1, 0x1

    .line 510
    const/16 v0, 0x8

    if-ne p1, v0, :cond_1

    .line 511
    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mIsVideoViewGone:Z

    .line 512
    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHandlerHasToStop:Z

    .line 521
    :cond_0
    :goto_0
    return-void

    .line 513
    :cond_1
    if-nez p1, :cond_0

    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mIsVideoViewGone:Z

    if-eqz v0, :cond_0

    .line 514
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mIsVideoViewGone:Z

    .line 515
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoPosition:I

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASVideoView;->seekTo(I)V

    .line 516
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoConfig:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;->isAutoPlay()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 517
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->startVideo()V

    goto :goto_0

    .line 519
    :cond_2
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->pauseVideo()V

    goto :goto_0
.end method

.method public playVideo(Ljava/lang/String;ZZZZ[ILjava/lang/String;Ljava/lang/String;)V
    .locals 16
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "audioMuted"    # Z
    .param p3, "autoPlay"    # Z
    .param p4, "showControls"    # Z
    .param p5, "loop"    # Z
    .param p6, "positionProperties"    # [I
    .param p7, "startStyle"    # Ljava/lang/String;
    .param p8, "stopStyle"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 155
    const-string v2, "SASMRAIDVideoController"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "playVideo: url: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " audioMuted: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v0, p2

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " autoPlay: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v0, p3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " controls: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v0, p4

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " loop: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v0, p5

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " x: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x0

    aget v4, p6, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " y: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    aget v4, p6, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " width: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x2

    aget v4, p6, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " height: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x3

    aget v4, p6, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " sasPosition: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x4

    aget v4, p6, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " startStyle: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p7

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " stopStyle: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p8

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    move-object/from16 v0, p6

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionParams:[I

    .line 161
    invoke-direct/range {p0 .. p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->computeSizeParameters()V

    .line 163
    new-instance v2, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    move-object/from16 v0, p0

    iget v4, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    move-object/from16 v3, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p5

    move/from16 v9, p4

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    invoke-direct/range {v2 .. v11}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;-><init>(Ljava/lang/String;IIZZZZLjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoConfig:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    .line 167
    invoke-static/range {p1 .. p1}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 168
    const-string v2, "Invalid url!"

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->raiseError(Ljava/lang/String;)V

    .line 247
    :cond_0
    :goto_0
    return-void

    .line 172
    :cond_1
    const-string v2, "SASMRAIDVideoController"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "request create video view with params:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionX:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mPositionY:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mWidth:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHeight:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    const/4 v14, 0x0

    .line 176
    .local v14, "newActivityStarted":Z
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoConfig:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;->isFullscreenStartStyle()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 178
    :try_start_0
    new-instance v13, Landroid/content/Intent;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/smartadserver/android/library/ui/SASPlayerActivity;

    invoke-direct {v13, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 179
    .local v13, "myIntent":Landroid/content/Intent;
    new-instance v15, Landroid/os/Bundle;

    invoke-direct {v15}, Landroid/os/Bundle;-><init>()V

    .line 180
    .local v15, "parameters":Landroid/os/Bundle;
    const-string v2, "videoConfig"

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoConfig:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    invoke-virtual {v15, v2, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 181
    const-string v2, "closeButtonPosition"

    move-object/from16 v0, p0

    iget v3, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mCloseButtonPosition:I

    invoke-virtual {v15, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 182
    const-string v2, "isCloseButtonVisible"

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v3}, Lcom/smartadserver/android/library/ui/SASAdView;->isCloseButtonVisible()Z

    move-result v3

    invoke-virtual {v15, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 184
    invoke-virtual {v13, v15}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 185
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 191
    const-wide/16 v2, 0x1f4

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 201
    :goto_1
    const/4 v14, 0x1

    .line 209
    .end local v13    # "myIntent":Landroid/content/Intent;
    .end local v15    # "parameters":Landroid/os/Bundle;
    :cond_2
    :goto_2
    if-nez v14, :cond_0

    .line 210
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v3, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    invoke-virtual {v2, v3}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 192
    .restart local v13    # "myIntent":Landroid/content/Intent;
    .restart local v15    # "parameters":Landroid/os/Bundle;
    :catch_0
    move-exception v12

    .line 194
    .local v12, "e":Ljava/lang/InterruptedException;
    :try_start_2
    invoke-virtual {v12}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    .line 204
    .end local v12    # "e":Ljava/lang/InterruptedException;
    .end local v13    # "myIntent":Landroid/content/Intent;
    .end local v15    # "parameters":Landroid/os/Bundle;
    :catch_1
    move-exception v12

    .line 205
    .local v12, "e":Landroid/content/ActivityNotFoundException;
    invoke-virtual {v12}, Landroid/content/ActivityNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/smartadserver/android/library/util/SASUtil;->logWarning(Ljava/lang/String;)V

    goto :goto_2
.end method

.method public playVideoInNativePlayer(Ljava/lang/String;)V
    .locals 17
    .param p1, "url"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 94
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v11

    .line 96
    .local v11, "ctx":Landroid/content/Context;
    new-instance v12, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v12, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 97
    .local v12, "intent":Landroid/content/Intent;
    invoke-static/range {p1 .. p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "video/mp4"

    invoke-virtual {v12, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 99
    const/4 v3, 0x0

    .line 100
    .local v3, "forceMute":Z
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/media/AudioManager;

    .line 101
    .local v10, "audioManager":Landroid/media/AudioManager;
    invoke-virtual {v10}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    invoke-virtual {v10}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v1

    if-nez v1, :cond_0

    .line 103
    const/4 v3, 0x1

    .line 107
    :cond_0
    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/high16 v2, 0x10000

    invoke-virtual {v1, v12, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v13

    .line 108
    .local v13, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 109
    if-eqz v3, :cond_1

    .line 111
    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-virtual {v10, v1, v2, v4}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 113
    :cond_1
    invoke-virtual {v11, v12}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 131
    :goto_0
    return-void

    .line 118
    :cond_2
    :try_start_0
    new-instance v14, Landroid/media/MediaPlayer;

    invoke-direct {v14}, Landroid/media/MediaPlayer;-><init>()V

    .line 119
    .local v14, "mp":Landroid/media/MediaPlayer;
    move-object/from16 v0, p1

    invoke-virtual {v14, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 120
    invoke-virtual {v14}, Landroid/media/MediaPlayer;->prepare()V

    .line 121
    invoke-virtual {v14}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v16

    .line 122
    .local v16, "videoWidth":I
    invoke-virtual {v14}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v15

    .line 123
    .local v15, "videoHeight":I
    invoke-virtual {v14}, Landroid/media/MediaPlayer;->release()V

    .line 125
    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v1, 0x5

    new-array v7, v1, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v7, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput v2, v7, v1

    const/4 v1, 0x2

    aput v16, v7, v1

    const/4 v1, 0x3

    aput v15, v7, v1

    const/4 v1, 0x4

    const/4 v2, 0x0

    aput v2, v7, v1

    const-string v8, "fullscreen"

    const-string v9, "exit"

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v9}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->playVideo(Ljava/lang/String;ZZZZ[ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 127
    .end local v14    # "mp":Landroid/media/MediaPlayer;
    .end local v15    # "videoHeight":I
    .end local v16    # "videoWidth":I
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public releasePlayer()V
    .locals 2

    .prologue
    .line 492
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mHandlerHasToStop:Z

    .line 493
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->hasInitializedVideoView()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 494
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$8;

    invoke-direct {v1, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$8;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 506
    :cond_0
    return-void
.end method

.method public setCloseButtonPosition(I)V
    .locals 0
    .param p1, "closeButtonPosition"    # I

    .prologue
    .line 524
    iput p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mCloseButtonPosition:I

    .line 525
    return-void
.end method

.method public volumeChanged()V
    .locals 3

    .prologue
    .line 528
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->hasInitializedVideoView()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 529
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASVideoView;->getCurrentVolume()I

    move-result v0

    .line 530
    .local v0, "currentVolume":I
    int-to-float v1, v0

    invoke-direct {p0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->sendSASMediaVolumeChangedJavascriptEvent(F)V

    .line 531
    if-nez v0, :cond_1

    .line 532
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lcom/smartadserver/android/library/ui/SASVideoView;->setMutedVolume(I)V

    .line 533
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonMute:Landroid/widget/ImageView;

    if-eqz v1, :cond_0

    .line 534
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonMute:Landroid/widget/ImageView;

    sget-object v2, Lcom/smartadserver/android/library/res/SASBitmapResources;->UNMUTE_BUTTON:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 543
    .end local v0    # "currentVolume":I
    :cond_0
    :goto_0
    return-void

    .line 537
    .restart local v0    # "currentVolume":I
    :cond_1
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mVideoView:Lcom/smartadserver/android/library/ui/SASVideoView;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Lcom/smartadserver/android/library/ui/SASVideoView;->setMutedVolume(I)V

    .line 538
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonMute:Landroid/widget/ImageView;

    if-eqz v1, :cond_0

    .line 539
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->mButtonMute:Landroid/widget/ImageView;

    sget-object v2, Lcom/smartadserver/android/library/res/SASBitmapResources;->MUTE_BUTTON:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0
.end method
