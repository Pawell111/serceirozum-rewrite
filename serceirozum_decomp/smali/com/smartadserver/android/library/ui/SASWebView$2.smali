.class Lcom/smartadserver/android/library/ui/SASWebView$2;
.super Landroid/webkit/WebViewClient;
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
    .line 104
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASWebView$2;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 122
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 123
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView$2;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASWebView;->isUseProgressBar()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 124
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView$2;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-static {v0}, Lcom/smartadserver/android/library/ui/SASWebView;->access$000(Lcom/smartadserver/android/library/ui/SASWebView;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 126
    :cond_0
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "favicon"    # Landroid/graphics/Bitmap;

    .prologue
    .line 114
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 115
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView$2;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASWebView;->isUseProgressBar()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView$2;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-static {v0}, Lcom/smartadserver/android/library/ui/SASWebView;->access$000(Lcom/smartadserver/android/library/ui/SASWebView;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 118
    :cond_0
    return-void
.end method
