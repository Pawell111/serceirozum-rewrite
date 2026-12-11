.class public Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;
.super Ljava/lang/Object;
.source "SASMRAIDController.java"


# static fields
.field public static MRAID_BRIDGE_JS_NAME:Ljava/lang/String;

.field public static MRAID_BRIDGE_URL:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

.field private mDensity:F

.field private mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

.field private mOrientation:I

.field private mOrientationProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;

.field private mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

.field private mState:Ljava/lang/String;

.field private mViewable:Z

.field private maxHeight:I

.field private maxWidth:I

.field private resizePropertiesSet:Z

.field private stateChangeEventPending:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 30
    const-class v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    .line 33
    const-string v0, "http://cdn1.smartadserver.com/diff/templates/js/mobile/mraid/bridges/android-sdk-mraid-bridge-2.0.js"

    sput-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->MRAID_BRIDGE_URL:Ljava/lang/String;

    .line 37
    const-string v0, "mraidbridge"

    sput-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->MRAID_BRIDGE_JS_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/smartadserver/android/library/ui/SASAdView;)V
    .locals 5
    .param p1, "SASAdView"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    const/4 v3, 0x0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-boolean v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->stateChangeEventPending:Z

    .line 57
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    .line 58
    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v4}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 60
    .local v0, "context":Landroid/content/Context;
    iget-object v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v4}, Lcom/smartadserver/android/library/ui/SASAdView;->getVisibility()I

    move-result v4

    if-nez v4, :cond_0

    const/4 v3, 0x1

    :cond_0
    iput-boolean v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mViewable:Z

    .line 61
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v3}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/smartadserver/android/library/util/SASUtil;->getRotation(Landroid/content/Context;)I

    move-result v3

    iput v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientation:I

    .line 63
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 64
    .local v1, "metrics":Landroid/util/DisplayMetrics;
    const-string v3, "window"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    .line 65
    .local v2, "windowManager":Landroid/view/WindowManager;
    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 66
    iget v3, v1, Landroid/util/DisplayMetrics;->density:F

    iput v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    .line 68
    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->initMRAIDProperties()V

    .line 69
    return-void
.end method

.method static synthetic access$000(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$002(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;
    .param p1, "x1"    # Ljava/lang/String;

    .prologue
    .line 28
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/ui/SASAdView;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    return-object v0
.end method

.method static synthetic access$200(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientationProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;

    return-object v0
.end method

.method static synthetic access$300(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    return-object v0
.end method

.method static synthetic access$400(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    .prologue
    .line 28
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    return-object v0
.end method

.method private updateMRAIDProperties()V
    .locals 2

    .prologue
    .line 104
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->updateMaxSize()V

    .line 106
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->maxWidth:I

    iput v1, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->width:I

    .line 107
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->maxHeight:I

    iput v1, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->height:I

    .line 110
    return-void
.end method

.method private updateMaxSize()V
    .locals 4

    .prologue
    const v3, 0x1020002

    .line 120
    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASAdView;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 122
    .local v0, "contentView":Landroid/view/View;
    if-nez v0, :cond_0

    .line 124
    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v2

    instance-of v2, v2, Landroid/app/Activity;

    if-eqz v2, :cond_0

    .line 125
    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 129
    :cond_0
    if-eqz v0, :cond_1

    .line 130
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    div-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->maxWidth:I

    .line 131
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    div-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->maxHeight:I

    .line 138
    :goto_0
    return-void

    .line 134
    :cond_1
    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "window"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 135
    .local v1, "display":Landroid/view/Display;
    invoke-virtual {v1}, Landroid/view/Display;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    div-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->maxWidth:I

    .line 136
    invoke-virtual {v1}, Landroid/view/Display;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    div-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->maxHeight:I

    goto :goto_0
.end method


# virtual methods
.method public close()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 142
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    const-string v2, "close()"

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    invoke-static {}, Lcom/smartadserver/android/library/util/SASUtil;->isUIThread()Z

    move-result v0

    .line 146
    .local v0, "delayFireEvent":Z
    const-string v1, "expanded"

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "resized"

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v1, v1, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASWebView;->isInAppBrowserMode()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 147
    :cond_0
    const-string v1, "default"

    invoke-virtual {p0, v1, v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->setState(Ljava/lang/String;Z)V

    .line 149
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->collapseImpl()V

    .line 152
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->removeCloseButton()V

    .line 158
    :goto_0
    return-void

    .line 155
    :cond_1
    const-string v1, "hidden"

    invoke-virtual {p0, v1, v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->setState(Ljava/lang/String;Z)V

    .line 156
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->closeImpl()V

    goto :goto_0
.end method

.method public createCalendarEvent(Ljava/lang/String;)V
    .locals 24
    .param p1, "eventParameters"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 603
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElement:Lcom/smartadserver/android/library/model/SASAdElement;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/smartadserver/android/library/model/SASAdElement;->getClickPixelUrl()Ljava/lang/String;

    move-result-object v5

    .line 604
    .local v5, "clickPixelUrl":Ljava/lang/String;
    if-eqz v5, :cond_0

    const-string v19, ""

    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_0

    .line 605
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mHttpRequestManager:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    move-object/from16 v19, v0

    const/16 v20, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-virtual {v0, v5, v1}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->callUrl(Ljava/lang/String;Z)V

    .line 609
    :cond_0
    :try_start_0
    new-instance v12, Lorg/json/JSONObject;

    move-object/from16 v0, p1

    invoke-direct {v12, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 612
    .local v12, "event":Lorg/json/JSONObject;
    const-string v19, "start"

    const-wide/16 v20, -0x1

    move-object/from16 v0, v19

    move-wide/from16 v1, v20

    invoke-virtual {v12, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 613
    .local v6, "beginTimestamp":J
    const-string v19, "end"

    const-wide/16 v20, -0x1

    move-object/from16 v0, v19

    move-wide/from16 v1, v20

    invoke-virtual {v12, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 614
    .local v10, "endTimestamp":J
    const-string v19, "description"

    const-string v20, ""

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 615
    .local v8, "description":Ljava/lang/String;
    const-string v19, "summary"

    const-string v20, ""

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 616
    .local v17, "summary":Ljava/lang/String;
    const-string v19, "location"

    const-string v20, ""

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 617
    .local v14, "location":Ljava/lang/String;
    const-string v19, "recurrence"

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    .line 618
    .local v15, "recurrence":Lorg/json/JSONObject;
    const-string v19, "transparency"

    const-string v20, ""

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 620
    .local v18, "transparency":Ljava/lang/String;
    const-wide/16 v20, -0x1

    cmp-long v19, v10, v20

    if-eqz v19, :cond_1

    sub-long v20, v10, v6

    const-wide/32 v22, 0x5265c00

    cmp-long v19, v20, v22

    if-nez v19, :cond_2

    :cond_1
    const/4 v4, 0x1

    .line 622
    .local v4, "allDay":Z
    :goto_0
    const-wide/16 v20, -0x1

    cmp-long v19, v6, v20

    if-nez v19, :cond_3

    .line 624
    const-string v19, "Can not create calendar event: invalid start date"

    const-string v20, "createCalendarEvent"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    invoke-virtual {v0, v1, v2}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->fireErrorEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 672
    .end local v4    # "allDay":Z
    .end local v6    # "beginTimestamp":J
    .end local v8    # "description":Ljava/lang/String;
    .end local v10    # "endTimestamp":J
    .end local v12    # "event":Lorg/json/JSONObject;
    .end local v14    # "location":Ljava/lang/String;
    .end local v15    # "recurrence":Lorg/json/JSONObject;
    .end local v17    # "summary":Ljava/lang/String;
    .end local v18    # "transparency":Ljava/lang/String;
    :goto_1
    return-void

    .line 620
    .restart local v6    # "beginTimestamp":J
    .restart local v8    # "description":Ljava/lang/String;
    .restart local v10    # "endTimestamp":J
    .restart local v12    # "event":Lorg/json/JSONObject;
    .restart local v14    # "location":Ljava/lang/String;
    .restart local v15    # "recurrence":Lorg/json/JSONObject;
    .restart local v17    # "summary":Ljava/lang/String;
    .restart local v18    # "transparency":Ljava/lang/String;
    :cond_2
    const/4 v4, 0x0

    goto :goto_0

    .line 629
    .restart local v4    # "allDay":Z
    :cond_3
    cmp-long v19, v6, v10

    if-ltz v19, :cond_4

    const-wide/16 v20, -0x1

    cmp-long v19, v10, v20

    if-eqz v19, :cond_4

    .line 631
    const-string v19, "Can not create calendar event: start date is posterior to end date"

    const-string v20, "createCalendarEvent"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    invoke-virtual {v0, v1, v2}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->fireErrorEvent(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 667
    .end local v4    # "allDay":Z
    .end local v6    # "beginTimestamp":J
    .end local v8    # "description":Ljava/lang/String;
    .end local v10    # "endTimestamp":J
    .end local v12    # "event":Lorg/json/JSONObject;
    .end local v14    # "location":Ljava/lang/String;
    .end local v15    # "recurrence":Lorg/json/JSONObject;
    .end local v17    # "summary":Ljava/lang/String;
    .end local v18    # "transparency":Ljava/lang/String;
    :catch_0
    move-exception v9

    .line 669
    .local v9, "e":Lorg/json/JSONException;
    const-string v19, "Can not create calendar event: incorrect JSON format"

    const-string v20, "createCalendarEvent"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    invoke-virtual {v0, v1, v2}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->fireErrorEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 636
    .end local v9    # "e":Lorg/json/JSONException;
    .restart local v4    # "allDay":Z
    .restart local v6    # "beginTimestamp":J
    .restart local v8    # "description":Ljava/lang/String;
    .restart local v10    # "endTimestamp":J
    .restart local v12    # "event":Lorg/json/JSONObject;
    .restart local v14    # "location":Ljava/lang/String;
    .restart local v15    # "recurrence":Lorg/json/JSONObject;
    .restart local v17    # "summary":Ljava/lang/String;
    .restart local v18    # "transparency":Ljava/lang/String;
    :cond_4
    :try_start_1
    new-instance v13, Landroid/content/Intent;

    const-string v19, "android.intent.action.EDIT"

    move-object/from16 v0, v19

    invoke-direct {v13, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 637
    .local v13, "intent":Landroid/content/Intent;
    const-string v19, "vnd.android.cursor.item/event"

    move-object/from16 v0, v19

    invoke-virtual {v13, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 638
    const-string v19, "beginTime"

    move-object/from16 v0, v19

    invoke-virtual {v13, v0, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 640
    if-eqz v4, :cond_6

    .line 641
    const-string v19, "allDay"

    const/16 v20, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-virtual {v13, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 647
    :goto_2
    const-string v19, "title"

    move-object/from16 v0, v19

    move-object/from16 v1, v17

    invoke-virtual {v13, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 648
    const-string v19, "description"

    move-object/from16 v0, v19

    invoke-virtual {v13, v0, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 649
    const-string v19, "eventLocation"

    move-object/from16 v0, v19

    invoke-virtual {v13, v0, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 651
    const-string v19, "opaque"

    move-object/from16 v0, v19

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_7

    .line 652
    const-string v19, "availability"

    const/16 v20, 0x0

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-virtual {v13, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 658
    :goto_3
    if-eqz v15, :cond_5

    .line 659
    invoke-static {v15}, Lcom/smartadserver/android/library/util/SASUtil;->getCalendarEventRecurrenceString(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v16

    .line 660
    .local v16, "recurrenceString":Ljava/lang/String;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v19

    if-lez v19, :cond_5

    .line 661
    const-string v19, "rrule"

    move-object/from16 v0, v19

    move-object/from16 v1, v16

    invoke-virtual {v13, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 665
    .end local v16    # "recurrenceString":Ljava/lang/String;
    :cond_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v13}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 643
    :cond_6
    const-string v19, "allDay"

    const/16 v20, 0x0

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-virtual {v13, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 644
    const-string v19, "endTime"

    move-object/from16 v0, v19

    invoke-virtual {v13, v0, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    goto :goto_2

    .line 654
    :cond_7
    const-string v19, "availability"

    const/16 v20, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v20

    invoke-virtual {v13, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3
.end method

.method public createEvent(JLjava/lang/String;Ljava/lang/String;J)V
    .locals 7
    .param p1, "startTimestamp"    # J
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "body"    # Ljava/lang/String;
    .param p5, "endTimestamp"    # J
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    const/4 v6, 0x1

    .line 562
    const/4 v0, 0x0

    .line 563
    .local v0, "allDay":Z
    const-wide/16 v4, 0x0

    cmp-long v3, p5, v4

    if-nez v3, :cond_0

    .line 564
    const/4 v0, 0x1

    .line 568
    :cond_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.EDIT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 569
    .local v2, "intent":Landroid/content/Intent;
    const-string v3, "vnd.android.cursor.item/event"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 570
    const-string v3, "beginTime"

    invoke-virtual {v2, v3, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 572
    if-eqz v0, :cond_2

    .line 573
    const-string v3, "allDay"

    invoke-virtual {v2, v3, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 580
    :goto_0
    const-string v3, "title"

    invoke-virtual {v2, v3, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 581
    const-string v3, "description"

    invoke-virtual {v2, v3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 584
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v3, v3, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElement:Lcom/smartadserver/android/library/model/SASAdElement;

    invoke-virtual {v3}, Lcom/smartadserver/android/library/model/SASAdElement;->getClickPixelUrl()Ljava/lang/String;

    move-result-object v1

    .line 585
    .local v1, "clickPixelUrl":Ljava/lang/String;
    if-eqz v1, :cond_1

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 586
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v3, v3, Lcom/smartadserver/android/library/ui/SASAdView;->mHttpRequestManager:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-virtual {v3, v1, v6}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->callUrl(Ljava/lang/String;Z)V

    .line 589
    :cond_1
    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v3}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 591
    return-void

    .line 575
    .end local v1    # "clickPixelUrl":Ljava/lang/String;
    :cond_2
    const-string v3, "allDay"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 576
    const-string v3, "endTime"

    invoke-virtual {v2, v3, p5, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    goto :goto_0
.end method

.method public expand()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 168
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->expand(Ljava/lang/String;)V

    .line 169
    return-void
.end method

.method public expand(Ljava/lang/String;)V
    .locals 4
    .param p1, "url"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 184
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "expand():url:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    const-string v1, "hidden"

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 241
    :goto_0
    return-void

    .line 194
    :cond_0
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    iget-boolean v2, v2, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->collapseAfterAdOpened:Z

    iput-boolean v2, v1, Lcom/smartadserver/android/library/ui/SASAdView;->mCollapseAfterAdOpened:Z

    .line 197
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v1, v1, Lcom/smartadserver/android/library/ui/SASAdView;->mWebViewClient:Lcom/smartadserver/android/library/controller/SASWebViewClient;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/controller/SASWebViewClient;->hasUnrecoverableErrors()Z

    move-result v0

    .line 200
    .local v0, "htmlErrors":Z
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v2, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;

    invoke-direct {v2, p0, p1, v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$3;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;Ljava/lang/String;Z)V

    invoke-virtual {v1, v2}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public fireErrorEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "action"    # Ljava/lang/String;

    .prologue
    .line 249
    if-eqz p2, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\",\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 250
    .local v0, "actionParam":Ljava/lang/String;
    :goto_0
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "if (typeof mraid != \'undefined\') mraid.fireErrorEvent(\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/smartadserver/android/library/ui/SASAdView;->injectJavaScript(Ljava/lang/String;)V

    .line 251
    return-void

    .line 249
    .end local v0    # "actionParam":Ljava/lang/String;
    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public firePendingStateChangeEvent()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 354
    const-string v0, "loading"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->stateChangeEventPending:Z

    if-eqz v0, :cond_0

    .line 355
    iput-boolean v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->stateChangeEventPending:Z

    .line 356
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "if (typeof mraid != \'undefined\') mraid.fireStateChangeEvent(\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->injectJavaScript(Ljava/lang/String;)V

    .line 358
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mraid.fireStateChangeEvent(\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 360
    const-string v0, "expanded"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 361
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v0, v3}, Lcom/smartadserver/android/library/ui/SASAdView;->fireStateChangeEvent(I)V

    .line 370
    :cond_0
    :goto_0
    return-void

    .line 362
    :cond_1
    const-string v0, "default"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 363
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->fireStateChangeEvent(I)V

    goto :goto_0

    .line 364
    :cond_2
    const-string v0, "hidden"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 365
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->fireStateChangeEvent(I)V

    goto :goto_0

    .line 366
    :cond_3
    const-string v0, "resized"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 367
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->fireStateChangeEvent(I)V

    goto :goto_0
.end method

.method public fireSizeChangeEvent(II)V
    .locals 4
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    .line 374
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "if (typeof mraid != \'undefined\') mraid.fireSizeChangeEvent(\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-float v2, p1

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    div-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\",\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    int-to-float v2, p2

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    div-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->injectJavaScript(Ljava/lang/String;)V

    .line 375
    return-void
.end method

.method public getCurrentPosition()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 499
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASAdView;->getCurrentBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->getPositionAsJSON(Landroid/graphics/Rect;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDefaultPosition()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 504
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASAdView;->getDefaultBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->getPositionAsJSON(Landroid/graphics/Rect;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExpandPolicy()I
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 523
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getExpandPolicy()I

    move-result v0

    .line 524
    .local v0, "policy":I
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getExpandPolicy return: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    return v0
.end method

.method public getExpandProperties()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 421
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->toJSONString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLocation()Ljava/lang/String;
    .locals 6
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 712
    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASAdView;->getLocation()Landroid/location/Location;

    move-result-object v0

    .line 713
    .local v0, "location":Landroid/location/Location;
    const/4 v1, 0x0

    .line 714
    .local v1, "locationJSON":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 715
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{lat:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "lon:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "acc:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/location/Location;->getAccuracy()F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 719
    :cond_0
    sget-object v2, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getLocation: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    return-object v1
.end method

.method public getMaxHeight()I
    .locals 1

    .prologue
    .line 494
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->maxHeight:I

    return v0
.end method

.method public getMaxSizeString()Ljava/lang/String;
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 479
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 481
    .local v1, "jsonObject":Lorg/json/JSONObject;
    :try_start_0
    const-string v2, "width"

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->maxWidth:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 482
    const-string v2, "height"

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->maxHeight:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 483
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 485
    :goto_0
    return-object v2

    .line 484
    :catch_0
    move-exception v0

    .line 485
    .local v0, "e":Lorg/json/JSONException;
    const-string v2, ""

    goto :goto_0
.end method

.method public getMaxWidth()I
    .locals 1

    .prologue
    .line 490
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->maxWidth:I

    return v0
.end method

.method public getOrientation()I
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 688
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/smartadserver/android/library/util/SASUtil;->getRotation(Landroid/content/Context;)I

    move-result v0

    .line 689
    .local v0, "deviceOrientation":I
    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientation:I

    if-eq v0, v1, :cond_0

    .line 691
    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientation:I

    .line 693
    :cond_0
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getOrientation() return "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientation:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 694
    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientation:I

    return v1
.end method

.method public getOrientationProperties()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 473
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientationProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;->toJSONString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPlacementType()Ljava/lang/String;
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 678
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    instance-of v1, v1, Lcom/smartadserver/android/library/SASInterstitialView;

    if-eqz v1, :cond_0

    const-string v0, "interstitial"

    .line 679
    .local v0, "placementType":Ljava/lang/String;
    :goto_0
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getPlacementType() return: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 680
    return-object v0

    .line 678
    .end local v0    # "placementType":Ljava/lang/String;
    :cond_0
    const-string v0, "inline"

    goto :goto_0
.end method

.method public getPositionAsJSON(Landroid/graphics/Rect;)Ljava/lang/String;
    .locals 6
    .param p1, "position"    # Landroid/graphics/Rect;

    .prologue
    .line 508
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 510
    .local v1, "jsonObject":Lorg/json/JSONObject;
    :try_start_0
    const-string v2, "x"

    iget v3, p1, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    div-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 511
    const-string v2, "y"

    iget v3, p1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    div-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 512
    const-string v2, "width"

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    div-float/2addr v3, v4

    float-to-double v4, v3

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 513
    const-string v2, "height"

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    div-float/2addr v3, v4

    float-to-double v4, v3

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 514
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 516
    :goto_0
    return-object v2

    .line 515
    :catch_0
    move-exception v0

    .line 516
    .local v0, "e":Lorg/json/JSONException;
    const-string v2, ""

    goto :goto_0
.end method

.method public getResizeProperties()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 454
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->toJSONString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getState()Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 324
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getState() return: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    return-object v0
.end method

.method public initMRAIDProperties()V
    .locals 1

    .prologue
    .line 72
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    invoke-direct {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;-><init>()V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    .line 73
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    invoke-direct {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;-><init>()V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    .line 74
    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;

    invoke-direct {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;-><init>()V

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientationProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;

    .line 75
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->updateMRAIDProperties()V

    .line 76
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->resizePropertiesSet:Z

    .line 77
    return-void
.end method

.method public isCollapseAfterAdClicked()Z
    .locals 1

    .prologue
    .line 437
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    iget-boolean v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->collapseAfterAdOpened:Z

    return v0
.end method

.method public isLandscapeDevice()Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 701
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/smartadserver/android/library/util/SASUtil;->isLandscapeDevice(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public isViewable()Z
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 547
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isViewable() return: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mViewable:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 548
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mViewable:Z

    return v0
.end method

.method public onLocationChange()V
    .locals 3

    .prologue
    .line 705
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "if (typeof mraid != \'undefined\') mraid.fireLocationChangeEvent("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->getLocation()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ");"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 707
    .local v0, "script":Ljava/lang/String;
    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v1, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->injectJavaScript(Ljava/lang/String;)V

    .line 708
    return-void
.end method

.method public onOrientationChange(I)V
    .locals 3
    .param p1, "orientation"    # I

    .prologue
    .line 380
    iget v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientation:I

    if-eq p1, v0, :cond_1

    .line 381
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConfigurationChange(\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    iput p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientation:I

    .line 385
    invoke-direct {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->updateMRAIDProperties()V

    .line 386
    const-string v0, "resized"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 389
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$5;

    invoke-direct {v1, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$5;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)V

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->post(Ljava/lang/Runnable;)Z

    .line 398
    :cond_0
    const-string v0, "loading"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 399
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "if (typeof mraid != \'undefined\') mraid.fireOrientationChangeEvent(\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->injectJavaScript(Ljava/lang/String;)V

    .line 402
    :cond_1
    return-void
.end method

.method public open(Ljava/lang/String;)V
    .locals 3
    .param p1, "url"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 162
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "open(\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v0, p1}, Lcom/smartadserver/android/library/ui/SASAdView;->open(Ljava/lang/String;)V

    .line 164
    return-void
.end method

.method public request(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "display"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 553
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "request(\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\", \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 554
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    iget-object v0, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mHttpRequestManager:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    const-string v1, "proxy"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->callUrl(Ljava/lang/String;Z)V

    .line 555
    return-void
.end method

.method public reset()V
    .locals 2

    .prologue
    .line 85
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASAdView;->isEnableStateChangeEvent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 86
    const-string v0, "expanded"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->setState(Ljava/lang/String;Z)V

    .line 90
    :cond_0
    const-string v0, "expanded"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "resized"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 91
    :cond_1
    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->close()V

    .line 94
    :cond_2
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$1;

    invoke-direct {v1, p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$1;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;)V

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 100
    return-void
.end method

.method public resize()V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 258
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    const-string v1, "resize method called"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    const-string v0, "hidden"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 320
    :goto_0
    return-void

    .line 268
    :cond_0
    const-string v0, "expanded"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 269
    const-string v0, "Can not resize a container in EXPANDED state"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->fireErrorEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 274
    :cond_1
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->resizePropertiesSet:Z

    if-nez v0, :cond_2

    .line 275
    const-string v0, "Can not resize a container with no resize properties set first"

    const-string v1, "Call mraid.setResizeProperties(properties) first"

    invoke-virtual {p0, v0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->fireErrorEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 283
    :cond_2
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    iget v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->width:I

    if-gez v0, :cond_3

    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    iget v2, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->width:I

    .line 284
    .local v2, "resizePropsWidth":I
    :goto_1
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    iget v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->height:I

    if-gez v0, :cond_4

    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    iget v3, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->height:I

    .line 286
    .local v3, "resizePropsHeight":I
    :goto_2
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    iget v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->offsetX:I

    int-to-float v0, v0

    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    mul-float/2addr v0, v1

    float-to-int v4, v0

    .line 287
    .local v4, "resizePropsOffsetX":I
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    iget v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->offsetY:I

    int-to-float v0, v0

    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    mul-float/2addr v0, v1

    float-to-int v5, v0

    .line 289
    .local v5, "resizePropsOffsetY":I
    iget-object v6, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$4;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;IIII)V

    invoke-virtual {v6, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 283
    .end local v2    # "resizePropsWidth":I
    .end local v3    # "resizePropsHeight":I
    .end local v4    # "resizePropsOffsetX":I
    .end local v5    # "resizePropsOffsetY":I
    :cond_3
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    iget v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->width:I

    int-to-float v0, v0

    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    mul-float/2addr v0, v1

    float-to-int v2, v0

    goto :goto_1

    .line 284
    .restart local v2    # "resizePropsWidth":I
    :cond_4
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    iget v0, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->height:I

    int-to-float v0, v0

    iget v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mDensity:F

    mul-float/2addr v0, v1

    float-to-int v3, v0

    goto :goto_2
.end method

.method public setCollapseAfterAdClicked(Z)V
    .locals 1
    .param p1, "collapse"    # Z
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 433
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    iput-boolean p1, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->collapseAfterAdOpened:Z

    .line 434
    return-void
.end method

.method public setEnableStateChangeEvent(Z)V
    .locals 2
    .param p1, "enableStateChangeEvent"    # Z
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 174
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$2;

    invoke-direct {v1, p0, p1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController$2;-><init>(Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;Z)V

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 179
    return-void
.end method

.method public setExpandPolicy(I)V
    .locals 3
    .param p1, "expandPolicy"    # I
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 530
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setExpandPolicy("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v0, p1}, Lcom/smartadserver/android/library/ui/SASAdView;->setExpandPolicy(I)V

    .line 532
    return-void
.end method

.method public setExpandProperties(Ljava/lang/String;)V
    .locals 4
    .param p1, "JSONExpandProperties"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 407
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setExpandProperties("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    :try_start_0
    new-instance v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    invoke-direct {v1, p1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 417
    :goto_0
    return-void

    .line 414
    :catch_0
    move-exception v0

    .line 415
    .local v0, "e":Lorg/json/JSONException;
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Fail setting expand properties: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setExpandUseCustomCloseProperty(Z)V
    .locals 1
    .param p1, "useCustomClose"    # Z
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 426
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    if-eqz v0, :cond_0

    .line 427
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mExpandProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;

    iput-boolean p1, v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->useCustomClose:Z

    .line 429
    :cond_0
    return-void
.end method

.method public setOrientationProperties(Ljava/lang/String;)V
    .locals 4
    .param p1, "JSONOrientationProperties"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 463
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setOrientationProperties("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    :try_start_0
    new-instance v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;

    invoke-direct {v1, p1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mOrientationProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDOrientationProperties;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 469
    :goto_0
    return-void

    .line 466
    :catch_0
    move-exception v0

    .line 467
    .local v0, "e":Lorg/json/JSONException;
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Fail setting orientation properties: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setResizeProperties(Ljava/lang/String;)V
    .locals 4
    .param p1, "JSONResizeProperties"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 443
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setResizeProperties("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    :try_start_0
    new-instance v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    invoke-direct {v1, p1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mResizeProperties:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;

    .line 446
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->resizePropertiesSet:Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 450
    :goto_0
    return-void

    .line 447
    :catch_0
    move-exception v0

    .line 448
    .local v0, "e":Lorg/json/JSONException;
    sget-object v1, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Fail setting resize properties: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setState(Ljava/lang/String;)V
    .locals 1
    .param p1, "state"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 349
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->setState(Ljava/lang/String;Z)V

    .line 350
    return-void
.end method

.method public setState(Ljava/lang/String;Z)V
    .locals 3
    .param p1, "state"    # Ljava/lang/String;
    .param p2, "delayedFireEvent"    # Z

    .prologue
    .line 335
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    const-string v1, "resized"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 336
    :cond_0
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setState(\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\") from thread:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    iput-object p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    .line 340
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->stateChangeEventPending:Z

    .line 341
    if-nez p2, :cond_1

    .line 342
    invoke-virtual {p0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->firePendingStateChangeEvent()V

    .line 345
    :cond_1
    return-void
.end method

.method public setViewable(Z)V
    .locals 3
    .param p1, "viewable"    # Z

    .prologue
    .line 535
    iget-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mViewable:Z

    if-eq v0, p1, :cond_0

    .line 536
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setViewable("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 537
    iput-boolean p1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mViewable:Z

    .line 538
    const-string v0, "loading"

    iget-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mState:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 539
    sget-object v0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fireViewableChangeEvent("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mViewable:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 540
    iget-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mAdView:Lcom/smartadserver/android/library/ui/SASAdView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "if (typeof mraid != \'undefined\') mraid.fireViewableChangeEvent(\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->mViewable:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->injectJavaScript(Ljava/lang/String;)V

    .line 543
    :cond_0
    return-void
.end method
