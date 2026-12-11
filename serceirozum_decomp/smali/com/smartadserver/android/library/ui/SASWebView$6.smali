.class Lcom/smartadserver/android/library/ui/SASWebView$6;
.super Ljava/lang/Object;
.source "SASWebView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/ui/SASWebView;->destroy()V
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
    .line 400
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASWebView$6;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 402
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASWebView$6;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASWebView$6;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-static {v2}, Lcom/smartadserver/android/library/ui/SASWebView;->access$100(Lcom/smartadserver/android/library/ui/SASWebView;)Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->removeView(Landroid/view/View;)V

    .line 403
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 405
    .local v0, "dummy":Ljava/lang/Object;
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASWebView$6;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    sget-object v2, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->MRAID_BRIDGE_JS_NAME:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 406
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASWebView$6;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    sget-object v2, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->MRAID_SENSOR_JS_NAME:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 407
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASWebView$6;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    sget-object v2, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->MRAID_VIDEO_JS_NAME:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 408
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASWebView$6;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-static {v1}, Lcom/smartadserver/android/library/ui/SASWebView;->access$100(Lcom/smartadserver/android/library/ui/SASWebView;)Landroid/webkit/WebView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 409
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASWebView$6;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-static {v1}, Lcom/smartadserver/android/library/ui/SASWebView;->access$100(Lcom/smartadserver/android/library/ui/SASWebView;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebView;->destroy()V

    .line 410
    return-void
.end method
