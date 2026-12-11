.class public Lcom/smartadserver/android/library/SASBannerView;
.super Lcom/smartadserver/android/library/ui/SASAdView;
.source "SASBannerView.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 17
    const-class v0, Lcom/smartadserver/android/library/SASBannerView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/SASBannerView;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 24
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/ui/SASAdView;-><init>(Landroid/content/Context;)V

    .line 25
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attributeSet"    # Landroid/util/AttributeSet;

    .prologue
    .line 33
    invoke-direct {p0, p1, p2}, Lcom/smartadserver/android/library/ui/SASAdView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 34
    return-void
.end method


# virtual methods
.method public installLoaderView(Landroid/view/View;)V
    .locals 1
    .param p1, "loaderView"    # Landroid/view/View;

    .prologue
    .line 42
    if-eqz p1, :cond_0

    .line 43
    new-instance v0, Lcom/smartadserver/android/library/SASBannerView$1;

    invoke-direct {v0, p0, p1}, Lcom/smartadserver/android/library/SASBannerView$1;-><init>(Lcom/smartadserver/android/library/SASBannerView;Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/SASBannerView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 50
    :cond_0
    return-void
.end method

.method public removeLoaderView(Landroid/view/View;)V
    .locals 1
    .param p1, "loaderView"    # Landroid/view/View;

    .prologue
    .line 59
    if-eqz p1, :cond_0

    .line 60
    new-instance v0, Lcom/smartadserver/android/library/SASBannerView$2;

    invoke-direct {v0, p0, p1}, Lcom/smartadserver/android/library/SASBannerView$2;-><init>(Lcom/smartadserver/android/library/SASBannerView;Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/SASBannerView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 70
    :cond_0
    return-void
.end method
