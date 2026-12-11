.class Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;
.super Ljava/lang/Object;
.source "SASMRAIDController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->expand(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

.field final synthetic val$htmlErrors:Z

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;Ljava/lang/String;Z)V
    .locals 0

    .prologue
    .line 200
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    iput-object p2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->val$url:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->val$htmlErrors:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v4, 0x1

    const/4 v2, -0x1

    .line 205
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASAdView;->isEnableStateChangeEvent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 207
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    const-string v1, "expanded"

    invoke-virtual {v0, v1, v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->setState(Ljava/lang/String;Z)V

    .line 211
    :cond_0
    const-string v0, "default"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "expanded"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "resized"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 239
    :cond_1
    :goto_0
    return-void

    .line 215
    :cond_2
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->val$url:Ljava/lang/String;

    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$200(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;

    move-result-object v3

    iget-boolean v3, v3, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;->allowOrientationChange:Z

    if-nez v3, :cond_4

    :goto_1
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v3}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$200(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;

    move-result-object v3

    iget-object v5, v3, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;->forceOrientation:Ljava/lang/String;

    move v3, v2

    invoke-virtual/range {v0 .. v5}, Lcom/smartadserver/android/library/ui/SASAdView;->expand(Ljava/lang/String;IIZLjava/lang/String;)V

    .line 222
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->val$url:Ljava/lang/String;

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$300(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    move-result-object v0

    iget-boolean v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->useCustomClose:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->val$htmlErrors:Z

    if-eqz v0, :cond_5

    .line 224
    :cond_3
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    new-instance v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3$1;

    invoke-direct {v1, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3$1;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;)V

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->addCloseButton(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 215
    :cond_4
    const/4 v4, 0x0

    goto :goto_1

    .line 229
    :cond_5
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->val$url:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 231
    const-string v0, "interstitial"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->getPlacementType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 232
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;->this$0:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-static {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/ui/SASAdView;

    move-result-object v0

    new-instance v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3$2;

    invoke-direct {v1, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3$2;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;)V

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->addCloseArea(Landroid/view/View$OnClickListener;)V

    goto :goto_0
.end method
