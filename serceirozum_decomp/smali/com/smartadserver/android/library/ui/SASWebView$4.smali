.class Lcom/smartadserver/android/library/ui/SASWebView$4;
.super Ljava/lang/Object;
.source "SASWebView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/ui/SASWebView;->initNavigationBar()V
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
    .line 209
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASWebView$4;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 211
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView$4;->this$0:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-static {v0}, Lcom/smartadserver/android/library/ui/SASWebView;->access$100(Lcom/smartadserver/android/library/ui/SASWebView;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->goForward()V

    .line 212
    return-void
.end method
