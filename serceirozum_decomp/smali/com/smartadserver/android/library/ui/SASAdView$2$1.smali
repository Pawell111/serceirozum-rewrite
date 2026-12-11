.class Lcom/smartadserver/android/library/ui/SASAdView$2$1;
.super Ljava/lang/Thread;
.source "SASAdView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/ui/SASAdView$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/smartadserver/android/library/ui/SASAdView$2;

.field final synthetic val$localURL:Ljava/net/URL;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/ui/SASAdView$2;Ljava/net/URL;)V
    .locals 0

    .prologue
    .line 1006
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASAdView$2$1;->this$1:Lcom/smartadserver/android/library/ui/SASAdView$2;

    iput-object p2, p0, Lcom/smartadserver/android/library/ui/SASAdView$2$1;->val$localURL:Ljava/net/URL;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .prologue
    const/4 v3, 0x0

    .line 1008
    const/4 v0, 0x1

    new-array v6, v0, [Ljava/lang/String;

    .line 1009
    .local v6, "finalUrl":[Ljava/lang/String;
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView$2$1;->val$localURL:Ljava/net/URL;

    invoke-static {v0, v6}, Lcom/smartadserver/android/library/util/SASFileUtil;->getFileContentsFromURL(Ljava/net/URL;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1011
    .local v2, "htmlContents":Ljava/lang/String;
    const/4 v1, 0x0

    .line 1012
    .local v1, "baseURL":Ljava/lang/String;
    aget-object v0, v6, v3

    if-eqz v0, :cond_1

    .line 1013
    aget-object v0, v6, v3

    invoke-static {v0}, Lcom/smartadserver/android/library/util/SASUtil;->getBaseURL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1017
    :goto_0
    if-eqz v2, :cond_0

    const-string v0, "\"mraid.js\""

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1019
    const-string v0, "\"mraid.js\""

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->MRAID_BRIDGE_URL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 1021
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView$2$1;->this$1:Lcom/smartadserver/android/library/ui/SASAdView$2;

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->this$0:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    const-string v3, "text/html"

    const-string v4, "UTF-8"

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/smartadserver/android/library/ui/SASWebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1022
    return-void

    .line 1015
    :cond_1
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView$2$1;->this$1:Lcom/smartadserver/android/library/ui/SASAdView$2;

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView$2;->val$url:Ljava/lang/String;

    invoke-static {v0}, Lcom/smartadserver/android/library/util/SASUtil;->getBaseURL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method
