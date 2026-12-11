.class Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;
.super Ljava/lang/Object;
.source "SASMRAIDController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->resize()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

.field final synthetic val$resizePropsHeight:I

.field final synthetic val$resizePropsOffsetX:I

.field final synthetic val$resizePropsOffsetY:I

.field final synthetic val$resizePropsWidth:I


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;IIII)V
    .locals 0

    .prologue
    .line 289
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    iput p2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->val$resizePropsWidth:I

    iput p3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->val$resizePropsHeight:I

    iput p4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->val$resizePropsOffsetX:I

    iput p5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->val$resizePropsOffsetY:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .prologue
    const/4 v6, 0x0

    .line 294
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASAdView;->isEnableStateChangeEvent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 296
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    const-string v1, "resized"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->setState(Ljava/lang/String;Z)V

    .line 304
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    const/4 v1, 0x0

    iget v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->val$resizePropsWidth:I

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->val$resizePropsHeight:I

    iget v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->val$resizePropsOffsetX:I

    iget v5, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->val$resizePropsOffsetY:I

    iget-object v7, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v7}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    move-result-object v7

    iget-boolean v7, v7, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->allowOffscreen:Z

    const-string v9, "none"

    move v8, v6

    move v10, v6

    invoke-virtual/range {v0 .. v10}, Lcom/smartadserver/android/library/ui/SASAdView;->expand(Ljava/lang/String;IIIIZZZLjava/lang/String;Z)V

    .line 308
    const-string v0, "none"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    move-result-object v1

    iget-object v1, v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 310
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    new-instance v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4$1;

    invoke-direct {v1, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4$1;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;)V

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->addCloseArea(Landroid/view/View$OnClickListener;)V

    .line 316
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    move-result-object v1

    invoke-virtual {v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->getCustomClosePositionAsInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASWebView;->setCloseButtonPosition(I)V

    .line 318
    :cond_1
    return-void
.end method
