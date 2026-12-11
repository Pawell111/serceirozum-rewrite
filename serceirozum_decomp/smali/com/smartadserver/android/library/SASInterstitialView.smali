.class public Lcom/smartadserver/android/library/SASInterstitialView;
.super Lcom/smartadserver/android/library/ui/SASAdView;
.source "SASInterstitialView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private internalExpandListener:Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;

.field private mAdTimer:Ljava/util/Timer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 23
    const-class v0, Lcom/smartadserver/android/library/SASInterstitialView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/SASInterstitialView;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 33
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/ui/SASAdView;-><init>(Landroid/content/Context;)V

    .line 34
    invoke-direct {p0}, Lcom/smartadserver/android/library/SASInterstitialView;->init()V

    .line 35
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attributeSet"    # Landroid/util/AttributeSet;

    .prologue
    .line 43
    invoke-direct {p0, p1, p2}, Lcom/smartadserver/android/library/ui/SASAdView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 44
    invoke-direct {p0}, Lcom/smartadserver/android/library/SASInterstitialView;->init()V

    .line 45
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .prologue
    .line 20
    sget-object v0, Lcom/smartadserver/android/library/SASInterstitialView;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/smartadserver/android/library/SASInterstitialView;)Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/SASInterstitialView;

    .prologue
    .line 20
    iget-object v0, p0, Lcom/smartadserver/android/library/SASInterstitialView;->internalExpandListener:Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;

    return-object v0
.end method

.method static synthetic access$200(Lcom/smartadserver/android/library/SASInterstitialView;)Ljava/util/Timer;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/SASInterstitialView;

    .prologue
    .line 20
    iget-object v0, p0, Lcom/smartadserver/android/library/SASInterstitialView;->mAdTimer:Ljava/util/Timer;

    return-object v0
.end method

.method static synthetic access$202(Lcom/smartadserver/android/library/SASInterstitialView;Ljava/util/Timer;)Ljava/util/Timer;
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/SASInterstitialView;
    .param p1, "x1"    # Ljava/util/Timer;

    .prologue
    .line 20
    iput-object p1, p0, Lcom/smartadserver/android/library/SASInterstitialView;->mAdTimer:Ljava/util/Timer;

    return-object p1
.end method

.method static synthetic access$300(Lcom/smartadserver/android/library/SASInterstitialView;)Z
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/SASInterstitialView;

    .prologue
    .line 20
    iget-boolean v0, p0, Lcom/smartadserver/android/library/SASInterstitialView;->mAdWasOpened:Z

    return v0
.end method

.method private cleanup()V
    .locals 2

    .prologue
    .line 186
    iget-object v0, p0, Lcom/smartadserver/android/library/SASInterstitialView;->mAdTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 187
    iget-object v0, p0, Lcom/smartadserver/android/library/SASInterstitialView;->mAdTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 188
    sget-object v0, Lcom/smartadserver/android/library/SASInterstitialView;->TAG:Ljava/lang/String;

    const-string v1, "cancel timer"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    :cond_0
    return-void
.end method

.method private init()V
    .locals 1

    .prologue
    .line 51
    new-instance v0, Lcom/smartadserver/android/library/SASInterstitialView$1;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/SASInterstitialView$1;-><init>(Lcom/smartadserver/android/library/SASInterstitialView;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/SASInterstitialView;->internalExpandListener:Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;

    .line 61
    iget-object v0, p0, Lcom/smartadserver/android/library/SASInterstitialView;->internalExpandListener:Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/SASInterstitialView;->addStateChangeListener(Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;)V

    .line 62
    return-void
.end method


# virtual methods
.method public closeImpl()V
    .locals 0

    .prologue
    .line 208
    invoke-super {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->closeImpl()V

    .line 209
    invoke-direct {p0}, Lcom/smartadserver/android/library/SASInterstitialView;->cleanup()V

    .line 210
    return-void
.end method

.method public collapseImpl()V
    .locals 0

    .prologue
    .line 178
    invoke-super {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->collapseImpl()V

    .line 180
    invoke-virtual {p0}, Lcom/smartadserver/android/library/SASInterstitialView;->close()V

    .line 181
    return-void
.end method

.method public expand(Ljava/lang/String;IIZ)V
    .locals 1
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "lockOrientation"    # Z

    .prologue
    const/4 v0, -0x1

    .line 169
    invoke-super {p0, p1, v0, v0, p4}, Lcom/smartadserver/android/library/ui/SASAdView;->expand(Ljava/lang/String;IIZ)V

    .line 170
    return-void
.end method

.method public installLoaderView(Landroid/view/View;)V
    .locals 1
    .param p1, "loaderView"    # Landroid/view/View;

    .prologue
    .line 230
    new-instance v0, Lcom/smartadserver/android/library/SASInterstitialView$2;

    invoke-direct {v0, p0, p1}, Lcom/smartadserver/android/library/SASInterstitialView$2;-><init>(Lcom/smartadserver/android/library/SASInterstitialView;Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/SASInterstitialView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 238
    return-void
.end method

.method protected loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;IZ)V
    .locals 9
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "master"    # Z
    .param p5, "target"    # Ljava/lang/String;
    .param p6, "handler"    # Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;
    .param p7, "timeout"    # I
    .param p8, "prefetch"    # Z

    .prologue
    .line 221
    new-instance v6, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;

    invoke-direct {v6, p0, p6}, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;-><init>(Lcom/smartadserver/android/library/SASInterstitialView;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;)V

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-super/range {v0 .. v8}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;IZ)V

    .line 222
    return-void
.end method

.method public onDestroy()V
    .locals 0

    .prologue
    .line 198
    invoke-super {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->onDestroy()V

    .line 199
    invoke-direct {p0}, Lcom/smartadserver/android/library/SASInterstitialView;->cleanup()V

    .line 200
    return-void
.end method

.method public removeLoaderView(Landroid/view/View;)V
    .locals 1
    .param p1, "loaderView"    # Landroid/view/View;

    .prologue
    .line 246
    if-eqz p1, :cond_0

    .line 247
    new-instance v0, Lcom/smartadserver/android/library/SASInterstitialView$3;

    invoke-direct {v0, p0, p1}, Lcom/smartadserver/android/library/SASInterstitialView$3;-><init>(Lcom/smartadserver/android/library/SASInterstitialView;Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/SASInterstitialView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 258
    :cond_0
    return-void
.end method
