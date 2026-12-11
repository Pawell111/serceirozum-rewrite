.class Lcom/smartadserver/android/library/ui/SASWebView$1;
.super Landroid/webkit/WebChromeClient;
.source "SASWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/ui/SASWebView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/ui/SASWebView;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/ui/SASWebView;)V
    .locals 0

    .prologue
    .line 96
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASWebView$1;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 1
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "progress"    # I

    .prologue
    .line 98
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView$1;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-static {v0}, Lcom/smartadserver/android/library/ui/SASWebView;->access$000(Lcom/smartadserver/android/library/ui/SASWebView;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 99
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView$1;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-static {v0}, Lcom/smartadserver/android/library/ui/SASWebView;->access$000(Lcom/smartadserver/android/library/ui/SASWebView;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 101
    :cond_0
    return-void
.end method
