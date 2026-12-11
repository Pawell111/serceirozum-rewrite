.class Lcom/smartadserver/android/library/http/SASHttpRequestManager$3;
.super Ljava/util/TimerTask;
.source "SASHttpRequestManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/smartadserver/android/library/http/SASHttpRequestManager;->scheduleUrlCall()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;


# direct methods
.method constructor <init>(Lcom/smartadserver/android/library/http/SASHttpRequestManager;)V
    .locals 0

    .prologue
    .line 274
    iput-object p1, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$3;->this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 276
    iget-object v0, p0, Lcom/smartadserver/android/library/http/SASHttpRequestManager$3;->this$0:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-static {v0}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->access$000(Lcom/smartadserver/android/library/http/SASHttpRequestManager;)V

    .line 277
    return-void
.end method
