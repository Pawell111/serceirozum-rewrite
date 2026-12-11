.class Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;
.super Ljava/lang/Object;
.source "SASMRAIDVideoController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->playVideo(Ljava/lang/String;ZZZZ[ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V
    .locals 0

    .prologue
    .line 210
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 213
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$002(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;Lcom/smartadserver/android/library/ui/SASVideoView;)Lcom/smartadserver/android/library/ui/SASVideoView;

    .line 215
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$200(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v3

    invoke-virtual {v3}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "audio"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 217
    .local v0, "audioManager":Landroid/media/AudioManager;
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$300(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;->isAudioMuted()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_1

    .line 218
    :cond_0
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;

    move-result-object v3

    invoke-virtual {v3}, Lcom/smartadserver/android/library/ui/SASVideoView;->muteAudio()V

    .line 220
    :cond_1
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v3

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$500(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 221
    .local v1, "lParams":Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$600(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v3

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$700(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v4

    invoke-virtual {v1, v3, v4, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 223
    const-string v3, "SASMRAIDVideoController"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "create video view with params:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v5}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$600(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v5}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$700(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v5}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v5}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$500(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;

    move-result-object v3

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$300(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoConfig;->getURL()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/smartadserver/android/library/ui/SASVideoView;->setVideoPath(Ljava/lang/String;)V

    .line 225
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;

    move-result-object v3

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    iget-object v4, v4, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onVideoViewPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v3, v4}, Lcom/smartadserver/android/library/ui/SASVideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 226
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;

    move-result-object v3

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    iget-object v4, v4, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onVideoViewErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v3, v4}, Lcom/smartadserver/android/library/ui/SASVideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 227
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;

    move-result-object v3

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    iget-object v4, v4, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onVideoViewCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v3, v4}, Lcom/smartadserver/android/library/ui/SASVideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 228
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$200(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v3

    iget-object v3, v3, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$800(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Landroid/widget/RelativeLayout;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/smartadserver/android/library/ui/SASWebView;->removeView(Landroid/view/View;)V

    .line 229
    const/4 v2, -0x1

    .line 230
    .local v2, "zIndex":I
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$900(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)[I

    move-result-object v3

    array-length v3, v3

    const/4 v4, 0x6

    if-lt v3, v4, :cond_2

    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$900(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)[I

    move-result-object v3

    const/4 v4, 0x5

    aget v3, v3, v4

    if-nez v3, :cond_2

    .line 231
    const/4 v2, 0x0

    .line 233
    :cond_2
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$200(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v3

    iget-object v3, v3, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$800(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Landroid/widget/RelativeLayout;

    move-result-object v4

    invoke-virtual {v3, v4, v2, v1}, Lcom/smartadserver/android/library/ui/SASWebView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 235
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;

    move-result-object v3

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v5}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v5

    iget-object v6, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v6}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$500(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Lcom/smartadserver/android/library/ui/SASVideoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$800(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Landroid/widget/RelativeLayout;

    move-result-object v3

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 238
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$1000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    .line 239
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$1100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    .line 240
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$1200(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)V

    .line 242
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)Lcom/smartadserver/android/library/ui/SASVideoView;

    move-result-object v3

    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v4

    iget-object v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController$1;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-static {v5}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->access$500(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;)I

    move-result v5

    invoke-virtual {v3, v7, v7, v4, v5}, Lcom/smartadserver/android/library/ui/SASVideoView;->setBounds(IIII)V

    .line 243
    return-void
.end method
