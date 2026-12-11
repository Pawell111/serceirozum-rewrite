.class Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;
.super Ljava/lang/Object;
.source "SASInterstitialView.java"

# interfaces
.implements Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/smartadserver/android/library/SASInterstitialView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProxyHandler"
.end annotation


# instance fields
.field delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

.field final synthetic this$0:Lcom/smartadserver/android/library/SASInterstitialView;


# direct methods
.method public constructor <init>(Lcom/smartadserver/android/library/SASInterstitialView;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;)V
    .locals 0
    .param p2, "delegateHandler"    # Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    .prologue
    .line 74
    iput-object p1, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p2, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    .line 77
    return-void
.end method


# virtual methods
.method public adLoadingCompleted(Lcom/smartadserver/android/library/model/SASAdElement;)V
    .locals 8
    .param p1, "adElement"    # Lcom/smartadserver/android/library/model/SASAdElement;

    .prologue
    .line 82
    invoke-static {}, Lcom/smartadserver/android/library/SASInterstitialView;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string v5, "adLoadingCompleted in interstitial"

    invoke-static {v4, v5}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    invoke-virtual {v4}, Lcom/smartadserver/android/library/SASInterstitialView;->getExpandParentView()Landroid/widget/FrameLayout;

    move-result-object v3

    .line 87
    .local v3, "rootView":Landroid/view/View;
    if-nez v3, :cond_1

    .line 88
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    if-eqz v4, :cond_0

    .line 89
    new-instance v1, Lcom/smartadserver/android/library/exception/SASAdDisplayException;

    const-string v4, "Interstitial view could not be displayed. Ensure either that the parent Activity is passed to its constructor or that this interstitial is part of the UI hierarchy "

    invoke-direct {v1, v4}, Lcom/smartadserver/android/library/exception/SASAdDisplayException;-><init>(Ljava/lang/String;)V

    .line 91
    .local v1, "e":Lcom/smartadserver/android/library/exception/SASAdDisplayException;
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    invoke-interface {v4, v1}, Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;->adLoadingFailed(Ljava/lang/Exception;)V

    .line 150
    .end local v1    # "e":Lcom/smartadserver/android/library/exception/SASAdDisplayException;
    :cond_0
    :goto_0
    return-void

    .line 97
    :cond_1
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    iget-object v4, v4, Lcom/smartadserver/android/library/SASInterstitialView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v2, v4, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    .line 99
    .local v2, "mraidController":Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    new-instance v5, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler$1;

    invoke-direct {v5, p0}, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler$1;-><init>(Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;)V

    invoke-virtual {v4, v5}, Lcom/smartadserver/android/library/SASInterstitialView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 105
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    invoke-static {v4}, Lcom/smartadserver/android/library/SASInterstitialView;->access$100(Lcom/smartadserver/android/library/SASInterstitialView;)Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;

    move-result-object v5

    monitor-enter v5

    .line 108
    if-eqz v2, :cond_2

    .line 113
    :try_start_0
    invoke-virtual {v2}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->expand()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    :cond_2
    :try_start_1
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    invoke-static {v4}, Lcom/smartadserver/android/library/SASInterstitialView;->access$100(Lcom/smartadserver/android/library/SASInterstitialView;)Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 122
    :goto_1
    :try_start_2
    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 125
    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getAdDuration()I

    move-result v0

    .line 126
    .local v0, "duration":I
    if-lez v0, :cond_3

    .line 128
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    new-instance v5, Ljava/util/Timer;

    invoke-direct {v5}, Ljava/util/Timer;-><init>()V

    invoke-static {v4, v5}, Lcom/smartadserver/android/library/SASInterstitialView;->access$202(Lcom/smartadserver/android/library/SASInterstitialView;Ljava/util/Timer;)Ljava/util/Timer;

    .line 129
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->this$0:Lcom/smartadserver/android/library/SASInterstitialView;

    invoke-static {v4}, Lcom/smartadserver/android/library/SASInterstitialView;->access$200(Lcom/smartadserver/android/library/SASInterstitialView;)Ljava/util/Timer;

    move-result-object v4

    new-instance v5, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler$2;

    invoke-direct {v5, p0}, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler$2;-><init>(Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;)V

    int-to-long v6, v0

    invoke-virtual {v4, v5, v6, v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 146
    :cond_3
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    if-eqz v4, :cond_0

    .line 147
    iget-object v4, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    invoke-interface {v4, p1}, Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;->adLoadingCompleted(Lcom/smartadserver/android/library/model/SASAdElement;)V

    goto :goto_0

    .line 119
    .end local v0    # "duration":I
    :catch_0
    move-exception v1

    .line 120
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    .line 122
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v4

    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v4
.end method

.method public adLoadingFailed(Ljava/lang/Exception;)V
    .locals 1
    .param p1, "e"    # Ljava/lang/Exception;

    .prologue
    .line 154
    iget-object v0, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    if-eqz v0, :cond_0

    .line 155
    iget-object v0, p0, Lcom/smartadserver/android/library/SASInterstitialView$ProxyHandler;->delegateHandler:Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    invoke-interface {v0, p1}, Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;->adLoadingFailed(Ljava/lang/Exception;)V

    .line 157
    :cond_0
    return-void
.end method
