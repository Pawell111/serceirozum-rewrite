.class public Lcom/smartadserver/android/library/controller/SASAdViewController;
.super Ljava/lang/Object;
.source "SASAdViewController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final WEBVIEW_LOAD_TIMEOUT:I


# instance fields
.field private mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

.field public mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

.field public mMRAIDSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

.field public mMRAIDVideoController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

.field private mPendingLoadAdCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 36
    const-class v0, Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/smartadserver/android/library/ui/SASAdView;)V
    .locals 0
    .param p1, "SASAdView"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    .line 53
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/SASAdViewController;->enableMRAID()V

    .line 54
    return-void
.end method

.method static synthetic access$000(Lcom/smartadserver/android/library/controller/SASAdViewController;)Lcom/smartadserver/android/library/ui/SASAdView;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/SASAdViewController;

    .prologue
    .line 35
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .prologue
    .line 35
    sget-object v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private enableMRAID()V
    .locals 2

    .prologue
    .line 57
    sget-object v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->TAG:Ljava/lang/String;

    const-string v1, "create MRAID controller"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-direct {v0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    .line 60
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-direct {v0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    .line 61
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-direct {v0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDVideoController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    .line 63
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v1, Lcom/smartadserver/android/library/controller/SASAdViewController$1;

    invoke-direct {v1, p0}, Lcom/smartadserver/android/library/controller/SASAdViewController$1;-><init>(Lcom/smartadserver/android/library/controller/SASAdViewController;)V

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 72
    return-void
.end method


# virtual methods
.method public disableListeners()V
    .locals 2

    .prologue
    .line 395
    sget-object v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->TAG:Ljava/lang/String;

    const-string v1, "disableListeners"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    if-eqz v0, :cond_0

    .line 397
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->disableListeners()V

    .line 399
    :cond_0
    return-void
.end method

.method public displayAd(Lcom/smartadserver/android/library/model/SASAdElement;)Z
    .locals 12
    .param p1, "adElement"    # Lcom/smartadserver/android/library/model/SASAdElement;

    .prologue
    .line 283
    sget-object v9, Lcom/smartadserver/android/library/controller/SASAdViewController;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "displayAd: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getHtmlContents()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    const/4 v4, 0x1

    .line 287
    .local v4, "success":Z
    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getHtmlContents()Ljava/lang/String;

    move-result-object v9

    const-string v10, "<html"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_1

    .line 288
    const-string v8, "<!DOCTYPE html><html><head><meta name=\"viewport\" content=\"initial-scale=1.0, minimum-scale=1.0, maximum-scale=1.0, user-scalable=no\"/></head><body style=\"text-align:center;margin:0\">"

    .line 289
    .local v8, "wrappedHtml":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getHtmlContents()Ljava/lang/String;

    move-result-object v9

    const-string v10, "mraid.js"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_0

    .line 290
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "<script src=\"mraid.js\"></script>"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 292
    :cond_0
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getHtmlContents()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "</body></html>"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 293
    invoke-virtual {p1, v8}, Lcom/smartadserver/android/library/model/SASAdElement;->setHtmlContents(Ljava/lang/String;)V

    .line 296
    .end local v8    # "wrappedHtml":Ljava/lang/String;
    :cond_1
    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getHtmlContents()Ljava/lang/String;

    move-result-object v3

    .line 298
    .local v3, "htmlContent":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getHtmlContents()Ljava/lang/String;

    move-result-object v9

    const-string v10, "\"mraid.js\""

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 300
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->MRAID_BRIDGE_URL:Ljava/lang/String;

    .line 301
    .local v1, "bridgeURLString":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->isPrefetchable()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 303
    const-string v9, "/"

    invoke-virtual {v1, v9}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 311
    :cond_2
    :goto_0
    const-string v9, "\"mraid.js\""

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\""

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "\""

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v9, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 313
    sget-object v9, Lcom/smartadserver/android/library/controller/SASAdViewController;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "displayAd: MRAID script, set mraid bridge inside script "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    .end local v1    # "bridgeURLString":Ljava/lang/String;
    :goto_1
    iget-object v9, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v9}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->initMRAIDProperties()V

    .line 322
    iget-object v9, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    invoke-virtual {v9}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->init()V

    .line 323
    iget-object v9, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDVideoController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getCloseButtonPosition()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->setCloseButtonPosition(I)V

    .line 326
    move-object v0, v3

    .line 329
    .local v0, "adHtml":Ljava/lang/String;
    iget-object v9, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v7, v9, Lcom/smartadserver/android/library/ui/SASAdView;->mWebViewClient:Lcom/smartadserver/android/library/controller/SASWebViewClient;

    .line 330
    .local v7, "webViewClient":Lcom/smartadserver/android/library/controller/SASWebViewClient;
    iget-object v9, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v5, v9, Lcom/smartadserver/android/library/ui/SASAdView;->mWebChromeClient:Lcom/smartadserver/android/library/controller/SASWebChromeClient;

    .line 332
    .local v5, "webChromeClient":Lcom/smartadserver/android/library/controller/SASWebChromeClient;
    iget-object v9, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v6, v9, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    .line 334
    .local v6, "webView":Lcom/smartadserver/android/library/ui/SASWebView;
    monitor-enter v7

    .line 336
    :try_start_0
    invoke-virtual {v7}, Lcom/smartadserver/android/library/controller/SASWebViewClient;->clearAllErrors()V

    .line 337
    invoke-virtual {v5}, Lcom/smartadserver/android/library/controller/SASWebChromeClient;->clearAllErrors()V

    .line 339
    iget-object v9, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v10, Lcom/smartadserver/android/library/controller/SASAdViewController$4;

    invoke-direct {v10, p0, p1, v6, v0}, Lcom/smartadserver/android/library/controller/SASAdViewController$4;-><init>(Lcom/smartadserver/android/library/controller/SASAdViewController;Lcom/smartadserver/android/library/model/SASAdElement;Lcom/smartadserver/android/library/ui/SASWebView;Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 363
    const-wide/16 v10, 0x0

    :try_start_1
    invoke-virtual {v7, v10, v11}, Ljava/lang/Object;->wait(J)V

    .line 365
    sget-object v9, Lcom/smartadserver/android/library/controller/SASAdViewController;->TAG:Ljava/lang/String;

    const-string v10, "Wait finished"

    invoke-static {v9, v10}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    invoke-virtual {v7}, Lcom/smartadserver/android/library/controller/SASWebViewClient;->hasUnrecoverableErrors()Z

    move-result v9

    if-nez v9, :cond_3

    invoke-virtual {v5}, Lcom/smartadserver/android/library/controller/SASWebChromeClient;->hasUnrecoverableErrors()Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v9

    if-eqz v9, :cond_3

    .line 379
    :cond_3
    :goto_2
    :try_start_2
    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 381
    return v4

    .line 305
    .end local v0    # "adHtml":Ljava/lang/String;
    .end local v5    # "webChromeClient":Lcom/smartadserver/android/library/controller/SASWebChromeClient;
    .end local v6    # "webView":Lcom/smartadserver/android/library/ui/SASWebView;
    .end local v7    # "webViewClient":Lcom/smartadserver/android/library/controller/SASWebViewClient;
    .restart local v1    # "bridgeURLString":Ljava/lang/String;
    :cond_4
    sget-boolean v9, Lcom/smartadserver/android/library/util/SASUtil;->debugModeEnabled:Z

    if-eqz v9, :cond_2

    .line 306
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "?"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {}, Lcom/smartadserver/android/library/util/SASUtil;->getTimestamp()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_0

    .line 315
    .end local v1    # "bridgeURLString":Ljava/lang/String;
    :cond_5
    sget-object v9, Lcom/smartadserver/android/library/controller/SASAdViewController;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "displayAd not mraid: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getHtmlContents()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    iget-object v9, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    const-string v10, "default"

    invoke-virtual {v9, v10}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->setState(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 374
    .restart local v0    # "adHtml":Ljava/lang/String;
    .restart local v5    # "webChromeClient":Lcom/smartadserver/android/library/controller/SASWebChromeClient;
    .restart local v6    # "webView":Lcom/smartadserver/android/library/ui/SASWebView;
    .restart local v7    # "webViewClient":Lcom/smartadserver/android/library/controller/SASWebViewClient;
    :catch_0
    move-exception v2

    .line 377
    .local v2, "e":Ljava/lang/InterruptedException;
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_2

    .line 379
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v9

    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v9
.end method

.method public enableListeners()V
    .locals 2

    .prologue
    .line 385
    sget-object v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->TAG:Ljava/lang/String;

    const-string v1, "enableListeners"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    if-eqz v0, :cond_0

    .line 387
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDSensorController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDSensorController;->enableListeners()V

    .line 389
    :cond_0
    return-void
.end method

.method public isPendingLoadAd()Z
    .locals 1

    .prologue
    .line 403
    iget v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mPendingLoadAdCount:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public loadAd(ILjava/lang/String;ILjava/lang/String;ZLcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;ILorg/json/JSONObject;Z)V
    .locals 22
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "target"    # Ljava/lang/String;
    .param p5, "master"    # Z
    .param p6, "handler"    # Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;
    .param p7, "timeout"    # I
    .param p8, "extraParameters"    # Lorg/json/JSONObject;
    .param p9, "prefetch"    # Z

    .prologue
    .line 152
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    const-string v7, "loading"

    invoke-virtual {v5, v7}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->setState(Ljava/lang/String;)V

    .line 154
    if-eqz p9, :cond_3

    .line 156
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v5}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v17

    .line 158
    .local v17, "context":Landroid/content/Context;
    new-instance v20, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    move-object/from16 v2, p6

    move/from16 v3, p9

    invoke-direct {v0, v1, v2, v3}, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;-><init>(Lcom/smartadserver/android/library/controller/SASAdViewController;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;Z)V

    .line 161
    .local v20, "pHandler":Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;
    :try_start_0
    invoke-static/range {v17 .. v17}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getInstance(Landroid/content/Context;)Lcom/smartadserver/android/library/offline/SASAdCacheManager;

    move-result-object v6

    .line 162
    .local v6, "adCacheManager":Lcom/smartadserver/android/library/offline/SASAdCacheManager;
    move/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p4

    invoke-virtual {v6, v0, v1, v2, v3}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getOfflineAd(ILjava/lang/String;ILjava/lang/String;)Lcom/smartadserver/android/library/model/SASAdElement;

    move-result-object v21

    .line 164
    .local v21, "storedAd":Lcom/smartadserver/android/library/model/SASAdElement;
    if-eqz v21, :cond_2

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v5}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/smartadserver/android/library/util/SASUtil;->isConnected(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual/range {v21 .. v21}, Lcom/smartadserver/android/library/model/SASAdElement;->isNeedsDataConnection()Z

    move-result v5

    if-nez v5, :cond_2

    .line 166
    :cond_0
    new-instance v18, Lcom/smartadserver/android/library/controller/SASAdViewController$2;

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    invoke-direct {v0, v1, v2, v3}, Lcom/smartadserver/android/library/controller/SASAdViewController$2;-><init>(Lcom/smartadserver/android/library/controller/SASAdViewController;Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;Lcom/smartadserver/android/library/model/SASAdElement;)V

    .line 172
    .local v18, "displayAdRunnable":Ljava/lang/Runnable;
    invoke-static {}, Lcom/smartadserver/android/library/util/SASUtil;->isUIThread()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 173
    new-instance v16, Ljava/lang/Thread;

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 174
    .local v16, "asyncThread":Ljava/lang/Thread;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Thread;->start()V

    .line 188
    .end local v16    # "asyncThread":Ljava/lang/Thread;
    .end local v18    # "displayAdRunnable":Ljava/lang/Runnable;
    :goto_0
    new-instance v4, Lcom/smartadserver/android/library/controller/SASAdViewController$3;

    move-object/from16 v5, p0

    move/from16 v7, p1

    move-object/from16 v8, p2

    move/from16 v9, p3

    move-object/from16 v10, p4

    invoke-direct/range {v4 .. v10}, Lcom/smartadserver/android/library/controller/SASAdViewController$3;-><init>(Lcom/smartadserver/android/library/controller/SASAdViewController;Lcom/smartadserver/android/library/offline/SASAdCacheManager;ILjava/lang/String;ILjava/lang/String;)V

    .line 232
    .local v4, "backgroundAdRequestHandler":Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v7, v5, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElementProvider:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    move/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    move-object/from16 v11, p4

    move/from16 v12, p5

    move-object v13, v4

    move/from16 v14, p7

    move-object/from16 v15, p8

    invoke-virtual/range {v7 .. v15}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->loadAd(ILjava/lang/String;ILjava/lang/String;ZLcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;ILorg/json/JSONObject;)V

    .line 246
    .end local v4    # "backgroundAdRequestHandler":Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;
    .end local v6    # "adCacheManager":Lcom/smartadserver/android/library/offline/SASAdCacheManager;
    .end local v17    # "context":Landroid/content/Context;
    .end local v20    # "pHandler":Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;
    .end local v21    # "storedAd":Lcom/smartadserver/android/library/model/SASAdElement;
    :goto_1
    return-void

    .line 176
    .restart local v6    # "adCacheManager":Lcom/smartadserver/android/library/offline/SASAdCacheManager;
    .restart local v17    # "context":Landroid/content/Context;
    .restart local v18    # "displayAdRunnable":Ljava/lang/Runnable;
    .restart local v20    # "pHandler":Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;
    .restart local v21    # "storedAd":Lcom/smartadserver/android/library/model/SASAdElement;
    :cond_1
    invoke-interface/range {v18 .. v18}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Lcom/smartadserver/android/library/exception/SASAdCachingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 233
    .end local v6    # "adCacheManager":Lcom/smartadserver/android/library/offline/SASAdCacheManager;
    .end local v18    # "displayAdRunnable":Ljava/lang/Runnable;
    .end local v21    # "storedAd":Lcom/smartadserver/android/library/model/SASAdElement;
    :catch_0
    move-exception v19

    .line 234
    .local v19, "e":Lcom/smartadserver/android/library/exception/SASAdCachingException;
    move-object/from16 v0, v20

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->adLoadingFailed(Ljava/lang/Exception;)V

    .line 236
    invoke-virtual/range {v19 .. v19}, Lcom/smartadserver/android/library/exception/SASAdCachingException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/smartadserver/android/library/util/SASUtil;->logInfo(Ljava/lang/String;)V

    goto :goto_1

    .line 184
    .end local v19    # "e":Lcom/smartadserver/android/library/exception/SASAdCachingException;
    .restart local v6    # "adCacheManager":Lcom/smartadserver/android/library/offline/SASAdCacheManager;
    .restart local v21    # "storedAd":Lcom/smartadserver/android/library/model/SASAdElement;
    :cond_2
    :try_start_1
    new-instance v5, Lcom/smartadserver/android/library/exception/SASNoAdToDeliverFromCacheException;

    const-string v7, "No ad to deliver from cache with requested parameters"

    invoke-direct {v5, v7}, Lcom/smartadserver/android/library/exception/SASNoAdToDeliverFromCacheException;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v20

    invoke-virtual {v0, v5}, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;->adLoadingFailed(Ljava/lang/Exception;)V
    :try_end_1
    .catch Lcom/smartadserver/android/library/exception/SASAdCachingException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 242
    .end local v6    # "adCacheManager":Lcom/smartadserver/android/library/offline/SASAdCacheManager;
    .end local v17    # "context":Landroid/content/Context;
    .end local v20    # "pHandler":Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;
    .end local v21    # "storedAd":Lcom/smartadserver/android/library/model/SASAdElement;
    :cond_3
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v7, v5, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElementProvider:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    new-instance v13, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p6

    invoke-direct {v13, v0, v1, v5}, Lcom/smartadserver/android/library/controller/SASAdViewController$ProxyHandler;-><init>(Lcom/smartadserver/android/library/controller/SASAdViewController;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;Z)V

    move/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    move-object/from16 v11, p4

    move/from16 v12, p5

    move/from16 v14, p7

    move-object/from16 v15, p8

    invoke-virtual/range {v7 .. v15}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->loadAd(ILjava/lang/String;ILjava/lang/String;ZLcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;ILorg/json/JSONObject;)V

    goto :goto_1
.end method

.method public playSound(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 255
    const/4 v3, 0x2

    :try_start_0
    invoke-static {v3}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v2

    .line 256
    .local v2, "soundUri":Landroid/net/Uri;
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    .line 257
    .local v1, "mMediaPlayer":Landroid/media/MediaPlayer;
    invoke-virtual {v1, p1, v2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 258
    const-string v3, "audio"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 259
    .local v0, "audioManager":Landroid/media/AudioManager;
    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v3

    if-eqz v3, :cond_0

    .line 260
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 261
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V

    .line 262
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 266
    .end local v0    # "audioManager":Landroid/media/AudioManager;
    .end local v1    # "mMediaPlayer":Landroid/media/MediaPlayer;
    .end local v2    # "soundUri":Landroid/net/Uri;
    :cond_0
    :goto_0
    return-void

    .line 264
    :catch_0
    move-exception v3

    goto :goto_0
.end method

.method public releasePendingLoadAd()V
    .locals 3

    .prologue
    .line 411
    iget v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mPendingLoadAdCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mPendingLoadAdCount:I

    .line 412
    iget v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mPendingLoadAdCount:I

    if-gez v0, :cond_0

    .line 413
    const/4 v0, 0x0

    iput v0, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mPendingLoadAdCount:I

    .line 416
    :cond_0
    sget-object v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pendingLoadAdCount:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mPendingLoadAdCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    return-void
.end method

.method public setPendingLoadAdCount(I)V
    .locals 0
    .param p1, "count"    # I

    .prologue
    .line 407
    iput p1, p0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mPendingLoadAdCount:I

    .line 408
    return-void
.end method

.method public vibrate(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 270
    const-string v1, "vibrator"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    .line 272
    .local v0, "v":Landroid/os/Vibrator;
    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v2, v3}, Landroid/os/Vibrator;->vibrate(J)V

    .line 274
    return-void
.end method
