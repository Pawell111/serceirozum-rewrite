.class public abstract Lcom/smartadserver/android/library/ui/SASAdView;
.super Landroid/widget/RelativeLayout;
.source "SASAdView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;,
        Lcom/smartadserver/android/library/ui/SASAdView$StateChangeEvent;,
        Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;
    }
.end annotation


# static fields
.field public static DEFAULT_AD_LOADING_TIMEOUT:I = 0x0

.field public static DEFAULT_AD_PREFETCH_TIMEOUT:I = 0x0

.field public static final EXPAND_ALIGN_CENTER:I = 0x8

.field public static final EXPAND_ALIGN_LEFT:I = 0x4

.field public static final EXPAND_ALIGN_RIGHT:I = 0x10

.field public static final EXPAND_FROM_BOTTOM:I = 0x2

.field public static final EXPAND_FROM_TOP:I = 0x1

.field private static HAS_LOGGED_SDK_VERSION:Z = false

.field private static final ORIENTATION_NOT_SET:I = -0xa

.field private static final TAG:Ljava/lang/String;

.field private static sBaseUrl:Ljava/lang/String;

.field private static sDefaultAdLoadingTimeout:I

.field private static sDefaultAdPrefetchTimeout:I

.field private static useHashedAndroidId:Z


# instance fields
.field private fillerTag:Ljava/lang/Object;

.field private handler:Landroid/os/Handler;

.field public mAdElement:Lcom/smartadserver/android/library/model/SASAdElement;

.field public mAdElementProvider:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

.field public mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

.field protected mAdWasOpened:Z

.field public mCollapseAfterAdOpened:Z

.field private mCurrentLoaderView:Landroid/view/View;

.field private mDefaultLayoutParams:Landroid/view/ViewGroup$LayoutParams;

.field private mEnableStateChangeEvent:Z

.field private mExpandParentContainer:Landroid/widget/FrameLayout;

.field private mExpandPolicy:I

.field private mExpanded:Z

.field private mGeoLocation:Landroid/location/Location;

.field public mHttpRequestManager:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

.field private mIntermediateExpandLayoutParams:Landroid/view/ViewGroup$LayoutParams;

.field private mIsRequestLayoutNeeded:Z

.field private mOrientation:I

.field public mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

.field private mStateListeners:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private mViewIndex:I

.field public mWebChromeClient:Lcom/smartadserver/android/library/controller/SASWebChromeClient;

.field public mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

.field public mWebViewClient:Lcom/smartadserver/android/library/controller/SASWebViewClient;

.field private mloaderView:Landroid/view/View;

.field private modalOverlay:Landroid/view/View;

.field private originalViewParentRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 60
    const-class v0, Lcom/smartadserver/android/library/ui/SASAdView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    .line 63
    sput-boolean v1, Lcom/smartadserver/android/library/ui/SASAdView;->HAS_LOGGED_SDK_VERSION:Z

    .line 64
    sput-boolean v1, Lcom/smartadserver/android/library/ui/SASAdView;->useHashedAndroidId:Z

    .line 73
    const/16 v0, 0x1770

    sput v0, Lcom/smartadserver/android/library/ui/SASAdView;->DEFAULT_AD_LOADING_TIMEOUT:I

    .line 81
    const/16 v0, 0x2710

    sput v0, Lcom/smartadserver/android/library/ui/SASAdView;->DEFAULT_AD_PREFETCH_TIMEOUT:I

    .line 84
    sget v0, Lcom/smartadserver/android/library/ui/SASAdView;->DEFAULT_AD_LOADING_TIMEOUT:I

    sput v0, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdLoadingTimeout:I

    .line 85
    sget v0, Lcom/smartadserver/android/library/ui/SASAdView;->DEFAULT_AD_PREFETCH_TIMEOUT:I

    sput v0, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdPrefetchTimeout:I

    .line 217
    const-string v0, "http://mobile.smartadserver.com"

    sput-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->sBaseUrl:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 306
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 87
    iput-boolean v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpanded:Z

    .line 88
    const/16 v0, -0xa

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mOrientation:I

    .line 131
    const/4 v0, 0x5

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpandPolicy:I

    .line 134
    iput-boolean v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdWasOpened:Z

    .line 148
    iput-boolean v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mEnableStateChangeEvent:Z

    .line 281
    const/4 v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mViewIndex:I

    .line 282
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->fillerTag:Ljava/lang/Object;

    .line 292
    iput-boolean v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mCollapseAfterAdOpened:Z

    .line 654
    iput-boolean v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mIsRequestLayoutNeeded:Z

    .line 307
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/ui/SASAdView;->initialize(Landroid/content/Context;)V

    .line 308
    sget-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v1, "SASAdview created"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attributeSet"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 317
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 87
    iput-boolean v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpanded:Z

    .line 88
    const/16 v0, -0xa

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mOrientation:I

    .line 131
    const/4 v0, 0x5

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpandPolicy:I

    .line 134
    iput-boolean v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdWasOpened:Z

    .line 148
    iput-boolean v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mEnableStateChangeEvent:Z

    .line 281
    const/4 v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mViewIndex:I

    .line 282
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->fillerTag:Ljava/lang/Object;

    .line 292
    iput-boolean v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mCollapseAfterAdOpened:Z

    .line 654
    iput-boolean v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mIsRequestLayoutNeeded:Z

    .line 318
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/ui/SASAdView;->initialize(Landroid/content/Context;)V

    .line 319
    sget-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v1, "SASAdview created"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    return-void
.end method

.method static synthetic access$000(Lcom/smartadserver/android/library/ui/SASAdView;)Z
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    .line 58
    iget-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpanded:Z

    return v0
.end method

.method static synthetic access$002(Lcom/smartadserver/android/library/ui/SASAdView;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASAdView;
    .param p1, "x1"    # Z

    .prologue
    .line 58
    iput-boolean p1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpanded:Z

    return p1
.end method

.method static synthetic access$100(Lcom/smartadserver/android/library/ui/SASAdView;)I
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    .line 58
    iget v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpandPolicy:I

    return v0
.end method

.method static synthetic access$200(Lcom/smartadserver/android/library/ui/SASAdView;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mIntermediateExpandLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    return-object v0
.end method

.method static synthetic access$202(Lcom/smartadserver/android/library/ui/SASAdView;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASAdView;
    .param p1, "x1"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    .line 58
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mIntermediateExpandLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    return-object p1
.end method

.method static synthetic access$300(Lcom/smartadserver/android/library/ui/SASAdView;)Z
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    .line 58
    invoke-direct {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->moveViewToForeground()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/smartadserver/android/library/ui/SASAdView;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->modalOverlay:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$500(Lcom/smartadserver/android/library/ui/SASAdView;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    .line 58
    invoke-direct {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->removeFullScreenWebView()V

    return-void
.end method

.method static synthetic access$600(Lcom/smartadserver/android/library/ui/SASAdView;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    .line 58
    invoke-direct {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->moveViewToBackground()V

    return-void
.end method

.method static synthetic access$700(Lcom/smartadserver/android/library/ui/SASAdView;)V
    .locals 0
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASAdView;

    .prologue
    .line 58
    invoke-direct {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->restoreOrientation()V

    return-void
.end method

.method private displayViewInfo()V
    .locals 4

    .prologue
    .line 1509
    sget-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\nid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "mWebView size:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASWebView;->getWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " x "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASWebView;->getHeight()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "         visibility:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASWebView;->getVisibility()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "mSecondaryWebView size:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASWebView;->getWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " x "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASWebView;->getHeight()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "                  visibility:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASWebView;->getVisibility()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "mExpanded: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpanded:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "mViewIndex: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mViewIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "getParent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "getRootView().findViewById(R.id.content): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getRootView()Landroid/view/View;

    move-result-object v2

    const v3, 0x1020002

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "index in parent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/smartadserver/android/library/util/SASUtil;->getViewIndexInParent(Landroid/view/View;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 1523
    return-void
.end method

.method public static enableLogging()V
    .locals 0

    .prologue
    .line 169
    invoke-static {}, Lcom/smartadserver/android/library/util/SASUtil;->enableLogging()V

    .line 170
    return-void
.end method

.method private firstLetterInUppercase(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x1

    .line 1774
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getBaseUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 224
    sget-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->sBaseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public static getDefaultAdLoadingTimeout()I
    .locals 1

    .prologue
    .line 192
    sget v0, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdLoadingTimeout:I

    return v0
.end method

.method public static getDefaultAdPrefetchTimeout()I
    .locals 1

    .prologue
    .line 206
    sget v0, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdPrefetchTimeout:I

    return v0
.end method

.method private getViewBounds(Landroid/view/View;)Landroid/graphics/Rect;
    .locals 8
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 1056
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 1058
    .local v2, "currentPosition":Landroid/graphics/Rect;
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getExpandParentView()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 1060
    .local v0, "contentView":Landroid/view/View;
    const/4 v6, 0x2

    new-array v4, v6, [I

    .line 1061
    .local v4, "locationOnScreen":[I
    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1064
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 1065
    .local v1, "contentViewRect":Landroid/graphics/Rect;
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 1068
    iget v6, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    add-int/2addr v6, v7

    iput v6, v1, Landroid/graphics/Rect;->top:I

    .line 1069
    iget v6, v1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    sub-int/2addr v6, v7

    iput v6, v1, Landroid/graphics/Rect;->bottom:I

    .line 1070
    iget v6, v1, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    add-int/2addr v6, v7

    iput v6, v1, Landroid/graphics/Rect;->left:I

    .line 1071
    iget v6, v1, Landroid/graphics/Rect;->right:I

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v7

    sub-int/2addr v6, v7

    iput v6, v1, Landroid/graphics/Rect;->right:I

    .line 1074
    const/4 v6, 0x0

    aget v6, v4, v6

    iget v7, v1, Landroid/graphics/Rect;->left:I

    sub-int v3, v6, v7

    .line 1075
    .local v3, "left":I
    const/4 v6, 0x1

    aget v6, v4, v6

    iget v7, v1, Landroid/graphics/Rect;->top:I

    sub-int v5, v6, v7

    .line 1076
    .local v5, "top":I
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    add-int/2addr v6, v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v7

    add-int/2addr v7, v5

    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/graphics/Rect;->set(IIII)V

    .line 1078
    return-object v2
.end method

.method private initFullScreenWebView(Landroid/content/Context;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v5, -0x1

    const/4 v4, 0x1

    .line 1454
    new-instance v2, Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-direct {v2, p1}, Lcom/smartadserver/android/library/ui/SASWebView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    .line 1456
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 1457
    .local v1, "settings":Landroid/webkit/WebSettings;
    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 1458
    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 1460
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/smartadserver/android/library/ui/SASWebView;->setCloseButtonVisibility(I)V

    .line 1461
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    new-instance v3, Lcom/smartadserver/android/library/ui/SASAdView$8;

    invoke-direct {v3, p0}, Lcom/smartadserver/android/library/ui/SASAdView$8;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;)V

    invoke-virtual {v2, v3}, Lcom/smartadserver/android/library/ui/SASWebView;->setCloseButtonOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1476
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Lcom/smartadserver/android/library/ui/SASWebView;->setVisibility(I)V

    .line 1477
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 1478
    .local v0, "lParams":Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {p0, v2, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1480
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v2, v4}, Lcom/smartadserver/android/library/ui/SASWebView;->setUseProgressBar(Z)V

    .line 1484
    return-void
.end method

.method private initMainWebView(Landroid/content/Context;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 1393
    new-instance v1, Lcom/smartadserver/android/library/ui/SASAdView$7;

    invoke-direct {v1, p0, p1, p1}, Lcom/smartadserver/android/library/ui/SASAdView$7;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;Landroid/content/Context;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    .line 1422
    new-instance v1, Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-direct {v1, p0}, Lcom/smartadserver/android/library/controller/SASAdViewController;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;)V

    iput-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    .line 1425
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v1, v4}, Lcom/smartadserver/android/library/ui/SASWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 1426
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v1, v4}, Lcom/smartadserver/android/library/ui/SASWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 1427
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 1428
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v1, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->setBackgroundColor(I)V

    .line 1430
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 1431
    .local v0, "lParams":Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {p0, v1, v2, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1432
    return-void
.end method

.method private initialize(Landroid/content/Context;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x1

    .line 1280
    sget-object v1, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v2, "initialize(context)"

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 1281
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->getInstance(Landroid/content/Context;)Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    move-result-object v1

    iput-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mHttpRequestManager:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    .line 1282
    new-instance v1, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    invoke-direct {v1, p1}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElementProvider:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    .line 1285
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/ui/SASAdView;->initFullScreenWebView(Landroid/content/Context;)V

    .line 1287
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/ui/SASAdView;->initMainWebView(Landroid/content/Context;)V

    .line 1289
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mStateListeners:Ljava/util/Vector;

    .line 1291
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->handler:Landroid/os/Handler;

    .line 1293
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-virtual {v1, v4}, Lcom/smartadserver/android/library/controller/SASAdViewController;->setPendingLoadAdCount(I)V

    .line 1295
    sget-boolean v1, Lcom/smartadserver/android/library/ui/SASAdView;->HAS_LOGGED_SDK_VERSION:Z

    if-nez v1, :cond_0

    .line 1296
    const-string v1, "Current SDK Version : 4.0.0"

    invoke-static {v1}, Lcom/smartadserver/android/library/util/SASUtil;->logInfo(Ljava/lang/String;)V

    .line 1297
    const/4 v1, 0x1

    sput-boolean v1, Lcom/smartadserver/android/library/ui/SASAdView;->HAS_LOGGED_SDK_VERSION:Z

    .line 1301
    :cond_0
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->modalOverlay:Landroid/view/View;

    .line 1302
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->modalOverlay:Landroid/view/View;

    const/high16 v2, -0x56000000

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1304
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->modalOverlay:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1305
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 1306
    .local v0, "lParams":Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->modalOverlay:Landroid/view/View;

    invoke-virtual {p0, v1, v4, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1308
    return-void
.end method

.method public static isUseHashedAndroidId()Z
    .locals 1

    .prologue
    .line 178
    sget-boolean v0, Lcom/smartadserver/android/library/ui/SASAdView;->useHashedAndroidId:Z

    return v0
.end method

.method private moveViewToBackground()V
    .locals 7

    .prologue
    const/4 v6, -0x1

    const/4 v5, 0x0

    .line 1161
    sget-object v3, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v4, "moveViewToBackground"

    invoke-static {v3, v4}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 1163
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getExpandParentView()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 1166
    .local v0, "contentView":Landroid/widget/FrameLayout;
    invoke-virtual {p0, v5, v5, v5, v5}, Lcom/smartadserver/android/library/ui/SASAdView;->setPadding(IIII)V

    .line 1168
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v3

    if-le v3, v6, :cond_0

    .line 1169
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1172
    :cond_0
    iget v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mViewIndex:I

    if-le v3, v6, :cond_2

    .line 1173
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->originalViewParentRef:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_1

    .line 1174
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->originalViewParentRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 1175
    .local v2, "spaceFillerParent":Landroid/view/ViewGroup;
    if-eqz v2, :cond_1

    .line 1176
    iget v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mViewIndex:I

    iget-object v4, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mDefaultLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, p0, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1177
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->fillerTag:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 1178
    .local v1, "spaceFiller":Landroid/widget/FrameLayout;
    if-eqz v1, :cond_1

    .line 1179
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1183
    .end local v1    # "spaceFiller":Landroid/widget/FrameLayout;
    .end local v2    # "spaceFillerParent":Landroid/view/ViewGroup;
    :cond_1
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->originalViewParentRef:Ljava/lang/ref/WeakReference;

    .line 1184
    iput v6, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mViewIndex:I

    .line 1186
    :cond_2
    return-void
.end method

.method private moveViewToForeground()Z
    .locals 9

    .prologue
    .line 1113
    const/4 v5, 0x0

    .line 1116
    .local v5, "success":Z
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    iput-object v7, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mDefaultLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    .line 1120
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getExpandParentView()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 1122
    .local v0, "contentView":Landroid/widget/FrameLayout;
    if-eqz v0, :cond_1

    .line 1123
    const/4 v5, 0x1

    .line 1125
    invoke-static {p0}, Lcom/smartadserver/android/library/util/SASUtil;->getViewIndexInParent(Landroid/view/View;)I

    move-result v7

    iput v7, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mViewIndex:I

    .line 1129
    iget v7, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mViewIndex:I

    const/4 v8, -0x1

    if-le v7, v8, :cond_0

    .line 1130
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v4, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1131
    .local v4, "spaceFiller":Landroid/widget/FrameLayout;
    iget-object v7, p0, Lcom/smartadserver/android/library/ui/SASAdView;->fillerTag:Ljava/lang/Object;

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 1132
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getVisibility()I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1133
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1134
    iget-object v7, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mDefaultLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    iget v6, v7, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1135
    .local v6, "width":I
    iget-object v7, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mDefaultLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    iget v2, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1136
    .local v2, "height":I
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v6, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 1137
    .local v1, "fillerLayoutParams":Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 1138
    .local v3, "parentView":Landroid/view/ViewGroup;
    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-direct {v7, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v7, p0, Lcom/smartadserver/android/library/ui/SASAdView;->originalViewParentRef:Ljava/lang/ref/WeakReference;

    .line 1139
    iget v7, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mViewIndex:I

    invoke-virtual {v3, v4, v7, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1140
    invoke-virtual {v3, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1144
    .end local v1    # "fillerLayoutParams":Landroid/view/ViewGroup$LayoutParams;
    .end local v2    # "height":I
    .end local v3    # "parentView":Landroid/view/ViewGroup;
    .end local v4    # "spaceFiller":Landroid/widget/FrameLayout;
    .end local v6    # "width":I
    :cond_0
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1147
    :cond_1
    if-eqz v5, :cond_2

    .line 1148
    sget-object v7, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v8, "moveViewToForeground succeeded"

    invoke-static {v7, v8}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 1153
    :goto_0
    return v5

    .line 1150
    :cond_2
    sget-object v7, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v8, "moveViewToForeground failed"

    invoke-static {v7, v8}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method private removeFullScreenWebView()V
    .locals 4

    .prologue
    const/4 v3, -0x1

    .line 1439
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASWebView;->clearView()V

    .line 1440
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->setInAppBrowserMode(Z)V

    .line 1441
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    const-string v2, "about:blank"

    invoke-virtual {v1, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->loadUrl(Ljava/lang/String;)V

    .line 1442
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->setVisibility(I)V

    .line 1443
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1444
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getExpandParentView()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 1445
    .local v0, "contentView":Landroid/widget/FrameLayout;
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->invalidate()V

    .line 1446
    return-void
.end method

.method private restoreOrientation()V
    .locals 4

    .prologue
    const/16 v3, -0xa

    .line 1858
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    instance-of v1, v1, Landroid/app/Activity;

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mOrientation:I

    if-eq v1, v3, :cond_0

    .line 1860
    sget-object v1, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v2, "restore rotation mode"

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 1862
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 1863
    .local v0, "activity":Landroid/app/Activity;
    iget v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mOrientation:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 1864
    iput v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mOrientation:I

    .line 1866
    .end local v0    # "activity":Landroid/app/Activity;
    :cond_0
    return-void
.end method

.method public static setBaseUrl(Ljava/lang/String;)V
    .locals 0
    .param p0, "baseUrl"    # Ljava/lang/String;

    .prologue
    .line 233
    if-eqz p0, :cond_0

    .line 234
    sput-object p0, Lcom/smartadserver/android/library/ui/SASAdView;->sBaseUrl:Ljava/lang/String;

    .line 236
    :cond_0
    return-void
.end method

.method public static setDefaultAdLoadingTimeout(I)V
    .locals 0
    .param p0, "sAdLoadingTimeout"    # I

    .prologue
    .line 199
    sput p0, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdLoadingTimeout:I

    .line 200
    return-void
.end method

.method public static setDefaultAdPrefetchTimeout(I)V
    .locals 0
    .param p0, "sAdPrefetchTimeout"    # I

    .prologue
    .line 213
    sput p0, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdPrefetchTimeout:I

    .line 214
    return-void
.end method

.method public static setUseHashedAndroidId(Z)V
    .locals 0
    .param p0, "useHashedAndroidId"    # Z

    .prologue
    .line 185
    sput-boolean p0, Lcom/smartadserver/android/library/ui/SASAdView;->useHashedAndroidId:Z

    .line 186
    return-void
.end method


# virtual methods
.method public addCloseArea(Landroid/view/View$OnClickListener;)V
    .locals 1
    .param p1, "onClickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 1561
    new-instance v0, Lcom/smartadserver/android/library/ui/SASAdView$11;

    invoke-direct {v0, p0, p1}, Lcom/smartadserver/android/library/ui/SASAdView$11;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 1568
    return-void
.end method

.method public addCloseButton(Landroid/view/View$OnClickListener;)V
    .locals 1
    .param p1, "onClickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 1544
    new-instance v0, Lcom/smartadserver/android/library/ui/SASAdView$10;

    invoke-direct {v0, p0, p1}, Lcom/smartadserver/android/library/ui/SASAdView$10;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 1554
    return-void
.end method

.method public addStateChangeListener(Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;)V
    .locals 1
    .param p1, "stateListener"    # Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;

    .prologue
    .line 1594
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mStateListeners:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 1595
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mStateListeners:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1597
    :cond_0
    return-void
.end method

.method public close()V
    .locals 2

    .prologue
    .line 1271
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->close()V

    .line 1273
    const-string v0, "default"

    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v1, v1, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->getState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1274
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->close()V

    .line 1277
    :cond_0
    return-void
.end method

.method public closeImpl()V
    .locals 2

    .prologue
    .line 1247
    sget-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v1, "closeImpl()"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 1249
    new-instance v0, Lcom/smartadserver/android/library/ui/SASAdView$4;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/ui/SASAdView$4;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 1264
    return-void
.end method

.method public collapse()V
    .locals 4

    .prologue
    .line 1194
    sget-object v2, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v3, "collapse"

    invoke-static {v2, v3}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 1195
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v2, v2, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->getState()Ljava/lang/String;

    move-result-object v1

    .line 1196
    .local v1, "mraidState":Ljava/lang/String;
    const-string v2, "expanded"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "resized"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/ui/SASWebView;->isInAppBrowserMode()Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_0
    const/4 v0, 0x1

    .line 1199
    .local v0, "doCollapse":Z
    :goto_0
    if-eqz v0, :cond_1

    .line 1200
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v2, v2, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->close()V

    .line 1202
    :cond_1
    return-void

    .line 1196
    .end local v0    # "doCollapse":Z
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public collapseImpl()V
    .locals 2

    .prologue
    .line 1210
    sget-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v1, "collapseImpl()"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 1212
    new-instance v0, Lcom/smartadserver/android/library/ui/SASAdView$3;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/ui/SASAdView$3;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 1239
    return-void
.end method

.method public displayAndPrefetchAd(ILjava/lang/String;IZ)V
    .locals 9
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "master"    # Z

    .prologue
    .line 470
    const-string v5, ""

    const/4 v6, 0x0

    sget v7, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdPrefetchTimeout:I

    const/4 v8, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v8}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;IZ)V

    .line 471
    return-void
.end method

.method public displayAndPrefetchAd(ILjava/lang/String;IZLjava/lang/String;)V
    .locals 9
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "master"    # Z
    .param p5, "target"    # Ljava/lang/String;

    .prologue
    .line 483
    const/4 v6, 0x0

    sget v7, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdPrefetchTimeout:I

    const/4 v8, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v8}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;IZ)V

    .line 484
    return-void
.end method

.method public displayAndPrefetchAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;)V
    .locals 9
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "master"    # Z
    .param p5, "target"    # Ljava/lang/String;
    .param p6, "handler"    # Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    .prologue
    .line 498
    sget v7, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdPrefetchTimeout:I

    const/4 v8, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v8}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;IZ)V

    .line 499
    return-void
.end method

.method public displayAndPrefetchAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;I)V
    .locals 9
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "master"    # Z
    .param p5, "target"    # Ljava/lang/String;
    .param p6, "handler"    # Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;
    .param p7, "timeout"    # I

    .prologue
    .line 514
    const/4 v8, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v8}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;IZ)V

    .line 515
    return-void
.end method

.method public executeOnUIThread(Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "r"    # Ljava/lang/Runnable;

    .prologue
    .line 1495
    invoke-static {}, Lcom/smartadserver/android/library/util/SASUtil;->isUIThread()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1496
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1505
    :goto_0
    return-void

    .line 1498
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 1499
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 1502
    :cond_1
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0
.end method

.method public expand(IIZ)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "lockOrientation"    # Z

    .prologue
    .line 729
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/smartadserver/android/library/ui/SASAdView;->expand(Ljava/lang/String;IIZ)V

    .line 730
    return-void
.end method

.method public expand(Ljava/lang/String;II)V
    .locals 1
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 719
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->expand(Ljava/lang/String;IIZ)V

    .line 720
    return-void
.end method

.method public expand(Ljava/lang/String;IIIIZZZLjava/lang/String;Z)V
    .locals 16
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "offsetX"    # I
    .param p5, "offsetY"    # I
    .param p6, "useExpandPolicy"    # Z
    .param p7, "allowOffscreen"    # Z
    .param p8, "lockOrientation"    # Z
    .param p9, "forceOrientation"    # Ljava/lang/String;
    .param p10, "isModal"    # Z

    .prologue
    .line 785
    sget-object v1, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "view.expand("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", w:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v0, p2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", h:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v0, p3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", offX:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v0, p4

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", offY:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v0, p5

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 791
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/ui/SASWebView;->isInAppBrowserMode()Z

    move-result v1

    if-nez v1, :cond_4

    if-nez p8, :cond_0

    const-string v1, "none"

    move-object/from16 v0, p9

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    :cond_0
    const/4 v14, 0x1

    .line 794
    .local v14, "needToSetOrientation":Z
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    instance-of v1, v1, Landroid/app/Activity;

    if-eqz v1, :cond_3

    if-eqz v14, :cond_3

    .line 795
    invoke-virtual/range {p0 .. p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v11

    check-cast v11, Landroid/app/Activity;

    .line 798
    .local v11, "activity":Landroid/app/Activity;
    invoke-virtual {v11}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v15

    .line 800
    .local v15, "pm":Landroid/content/pm/PackageManager;
    :try_start_0
    invoke-virtual {v11}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    const/16 v2, 0x81

    invoke-virtual {v15, v1, v2}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v12

    .line 801
    .local v12, "activityInfo":Landroid/content/pm/ActivityInfo;
    if-eqz v12, :cond_3

    .line 802
    iget v1, v12, Landroid/content/pm/ActivityInfo;->configChanges:I

    or-int/lit16 v1, v1, 0x80

    if-lez v1, :cond_3

    .line 805
    move-object/from16 v0, p0

    iget v1, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mOrientation:I

    const/16 v2, -0xa

    if-ne v1, v2, :cond_1

    .line 806
    invoke-virtual {v11}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v1

    move-object/from16 v0, p0

    iput v1, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mOrientation:I

    .line 807
    sget-object v1, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lock rotation, current orientation: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/smartadserver/android/library/ui/SASAdView;->mOrientation:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 811
    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/smartadserver/android/library/util/SASUtil;->getScreenOrientation(Landroid/content/Context;)I

    move-result v13

    .line 812
    .local v13, "desiredOrientation":I
    const-string v1, "none"

    move-object/from16 v0, p9

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 813
    const-string v1, "portrait"

    move-object/from16 v0, p9

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 814
    const/4 v13, 0x1

    .line 819
    :cond_2
    :goto_1
    invoke-virtual {v11, v13}, Landroid/app/Activity;->setRequestedOrientation(I)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 826
    .end local v11    # "activity":Landroid/app/Activity;
    .end local v12    # "activityInfo":Landroid/content/pm/ActivityInfo;
    .end local v13    # "desiredOrientation":I
    .end local v15    # "pm":Landroid/content/pm/PackageManager;
    :cond_3
    :goto_2
    new-instance v1, Lcom/smartadserver/android/library/ui/SASAdView$2;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p10

    invoke-direct/range {v1 .. v10}, Lcom/smartadserver/android/library/ui/SASAdView$2;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;Ljava/lang/String;IIIIZZZ)V

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 1053
    return-void

    .line 791
    .end local v14    # "needToSetOrientation":Z
    :cond_4
    const/4 v14, 0x0

    goto/16 :goto_0

    .line 815
    .restart local v11    # "activity":Landroid/app/Activity;
    .restart local v12    # "activityInfo":Landroid/content/pm/ActivityInfo;
    .restart local v13    # "desiredOrientation":I
    .restart local v14    # "needToSetOrientation":Z
    .restart local v15    # "pm":Landroid/content/pm/PackageManager;
    :cond_5
    :try_start_1
    const-string v1, "landscape"

    move-object/from16 v0, p9

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    move-result v1

    if-eqz v1, :cond_2

    .line 816
    const/4 v13, 0x0

    goto :goto_1

    .line 822
    .end local v12    # "activityInfo":Landroid/content/pm/ActivityInfo;
    .end local v13    # "desiredOrientation":I
    :catch_0
    move-exception v1

    goto :goto_2
.end method

.method public expand(Ljava/lang/String;IIZ)V
    .locals 11
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "lockOrientation"    # Z

    .prologue
    const/4 v4, 0x0

    const/4 v6, 0x1

    .line 742
    const-string v9, "none"

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v5, v4

    move v7, v6

    move v8, p4

    move v10, v6

    invoke-virtual/range {v0 .. v10}, Lcom/smartadserver/android/library/ui/SASAdView;->expand(Ljava/lang/String;IIIIZZZLjava/lang/String;Z)V

    .line 743
    return-void
.end method

.method public expand(Ljava/lang/String;IIZLjava/lang/String;)V
    .locals 11
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "lockOrientation"    # Z
    .param p5, "forceOrientation"    # Ljava/lang/String;

    .prologue
    .line 755
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v10, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v8, p4

    move-object/from16 v9, p5

    invoke-virtual/range {v0 .. v10}, Lcom/smartadserver/android/library/ui/SASAdView;->expand(Ljava/lang/String;IIIIZZZLjava/lang/String;Z)V

    .line 756
    return-void
.end method

.method public fireStateChangeEvent(I)V
    .locals 4
    .param p1, "eventType"    # I

    .prologue
    .line 1614
    iget-boolean v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mEnableStateChangeEvent:Z

    if-eqz v3, :cond_2

    .line 1615
    const/4 v0, 0x0

    .line 1616
    .local v0, "event":Lcom/smartadserver/android/library/ui/SASAdView$StateChangeEvent;
    const/4 v3, 0x1

    if-eq p1, v3, :cond_0

    if-eqz p1, :cond_0

    const/4 v3, 0x2

    if-eq p1, v3, :cond_0

    const/4 v3, 0x3

    if-ne p1, v3, :cond_1

    .line 1620
    :cond_0
    new-instance v0, Lcom/smartadserver/android/library/ui/SASAdView$StateChangeEvent;

    .end local v0    # "event":Lcom/smartadserver/android/library/ui/SASAdView$StateChangeEvent;
    const/4 v3, 0x0

    invoke-direct {v0, p0, p1, v3}, Lcom/smartadserver/android/library/ui/SASAdView$StateChangeEvent;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;ILcom/smartadserver/android/library/ui/SASAdView$1;)V

    .line 1623
    .restart local v0    # "event":Lcom/smartadserver/android/library/ui/SASAdView$StateChangeEvent;
    :cond_1
    if-eqz v0, :cond_2

    .line 1624
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mStateListeners:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;

    .line 1625
    .local v2, "listener":Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;
    invoke-interface {v2, v0}, Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;->onStateChanged(Lcom/smartadserver/android/library/ui/SASAdView$StateChangeEvent;)V

    goto :goto_0

    .line 1629
    .end local v0    # "event":Lcom/smartadserver/android/library/ui/SASAdView$StateChangeEvent;
    .end local v1    # "i$":Ljava/util/Iterator;
    .end local v2    # "listener":Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;
    :cond_2
    return-void
.end method

.method public getCurrentBounds()Landroid/graphics/Rect;
    .locals 1

    .prologue
    .line 1086
    invoke-direct {p0, p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getViewBounds(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentLoaderView()Landroid/view/View;
    .locals 1

    .prologue
    .line 329
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mCurrentLoaderView:Landroid/view/View;

    return-object v0
.end method

.method public getDefaultBounds()Landroid/graphics/Rect;
    .locals 4

    .prologue
    .line 1094
    const/4 v1, 0x0

    .line 1097
    .local v1, "defaultPosition":Landroid/graphics/Rect;
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getExpandParentView()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 1098
    .local v0, "contentView":Landroid/view/View;
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->fillerTag:Ljava/lang/Object;

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 1099
    .local v2, "spaceFiller":Landroid/view/View;
    if-eqz v2, :cond_0

    .line 1100
    invoke-direct {p0, v2}, Lcom/smartadserver/android/library/ui/SASAdView;->getViewBounds(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v1

    .line 1105
    :goto_0
    return-object v1

    .line 1102
    :cond_0
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getCurrentBounds()Landroid/graphics/Rect;

    move-result-object v1

    goto :goto_0
.end method

.method public getExpandParentContainer()Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 1339
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpandParentContainer:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getExpandParentView()Landroid/widget/FrameLayout;
    .locals 4

    .prologue
    .line 676
    const/4 v1, 0x0

    .line 677
    .local v1, "expandParentView":Landroid/widget/FrameLayout;
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpandParentContainer:Landroid/widget/FrameLayout;

    if-eqz v3, :cond_1

    .line 678
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpandParentContainer:Landroid/widget/FrameLayout;

    .line 701
    :cond_0
    :goto_0
    return-object v1

    .line 680
    :cond_1
    const/4 v2, 0x0

    .line 681
    .local v2, "rootContentView":Landroid/view/View;
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 682
    .local v0, "context":Landroid/content/Context;
    instance-of v3, v0, Landroid/app/Activity;

    if-eqz v3, :cond_2

    .line 684
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    .line 691
    :goto_1
    instance-of v3, v2, Landroid/widget/FrameLayout;

    if-eqz v3, :cond_3

    move-object v1, v2

    .line 692
    check-cast v1, Landroid/widget/FrameLayout;

    goto :goto_0

    .line 687
    :cond_2
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getRootView()Landroid/view/View;

    move-result-object v2

    goto :goto_1

    .line 693
    :cond_3
    if-eqz v2, :cond_0

    .line 695
    const v3, 0x1020002

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 696
    instance-of v3, v2, Landroid/widget/FrameLayout;

    if-eqz v3, :cond_0

    move-object v1, v2

    .line 697
    check-cast v1, Landroid/widget/FrameLayout;

    goto :goto_0
.end method

.method public getExpandPolicy()I
    .locals 1

    .prologue
    .line 339
    iget v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpandPolicy:I

    return v0
.end method

.method public getLoaderView()Landroid/view/View;
    .locals 1

    .prologue
    .line 1318
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mloaderView:Landroid/view/View;

    return-object v0
.end method

.method public getLocation()Landroid/location/Location;
    .locals 2

    .prologue
    .line 1683
    const/4 v0, 0x0

    .line 1684
    .local v0, "location":Landroid/location/Location;
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mGeoLocation:Landroid/location/Location;

    if-eqz v1, :cond_0

    .line 1685
    new-instance v0, Landroid/location/Location;

    .end local v0    # "location":Landroid/location/Location;
    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mGeoLocation:Landroid/location/Location;

    invoke-direct {v0, v1}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    .line 1687
    .restart local v0    # "location":Landroid/location/Location;
    :cond_0
    return-object v0
.end method

.method public handleKeyUpEvent(ILandroid/view/KeyEvent;)V
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 1761
    const/16 v0, 0x19

    if-eq p1, v0, :cond_0

    const/16 v0, 0x18

    if-ne p1, v0, :cond_1

    .line 1762
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDVideoController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->volumeChanged()V

    .line 1764
    :cond_1
    return-void
.end method

.method public injectJavaScript(Ljava/lang/String;)V
    .locals 1
    .param p1, "jsScript"    # Ljava/lang/String;

    .prologue
    .line 1376
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 1377
    new-instance v0, Lcom/smartadserver/android/library/ui/SASAdView$6;

    invoke-direct {v0, p0, p1}, Lcom/smartadserver/android/library/ui/SASAdView$6;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 1385
    :cond_0
    return-void
.end method

.method public abstract installLoaderView(Landroid/view/View;)V
.end method

.method public isAdWasOpened()Z
    .locals 1

    .prologue
    .line 1715
    iget-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdWasOpened:Z

    return v0
.end method

.method public isCloseButtonVisible()Z
    .locals 2

    .prologue
    .line 1854
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASWebView;->getCloseButtonVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isEnableStateChangeEvent()Z
    .locals 1

    .prologue
    .line 1645
    iget-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mEnableStateChangeEvent:Z

    return v0
.end method

.method public isExpanded()Z
    .locals 2

    .prologue
    .line 708
    const-string v0, "expanded"

    iget-object v1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v1, v1, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->getState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public loadAd(ILjava/lang/String;IZ)V
    .locals 8
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "master"    # Z

    .prologue
    .line 361
    const-string v5, ""

    const/4 v6, 0x0

    sget v7, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdLoadingTimeout:I

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v7}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;I)V

    .line 362
    return-void
.end method

.method public loadAd(ILjava/lang/String;IZLjava/lang/String;)V
    .locals 8
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "master"    # Z
    .param p5, "target"    # Ljava/lang/String;

    .prologue
    .line 374
    const/4 v6, 0x0

    sget v7, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdLoadingTimeout:I

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v7}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;I)V

    .line 375
    return-void
.end method

.method public loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;)V
    .locals 8
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "master"    # Z
    .param p5, "target"    # Ljava/lang/String;
    .param p6, "handler"    # Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;

    .prologue
    .line 389
    sget v7, Lcom/smartadserver/android/library/ui/SASAdView;->sDefaultAdLoadingTimeout:I

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v7}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;I)V

    .line 390
    return-void
.end method

.method public loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;I)V
    .locals 9
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "master"    # Z
    .param p5, "target"    # Ljava/lang/String;
    .param p6, "handler"    # Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;
    .param p7, "timeout"    # I

    .prologue
    .line 405
    const/4 v8, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v8}, Lcom/smartadserver/android/library/ui/SASAdView;->loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;IZ)V

    .line 406
    return-void
.end method

.method protected loadAd(ILjava/lang/String;IZLjava/lang/String;Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;IZ)V
    .locals 15
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "master"    # Z
    .param p5, "target"    # Ljava/lang/String;
    .param p6, "handler"    # Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;
    .param p7, "timeout"    # I
    .param p8, "prefetch"    # Z

    .prologue
    .line 422
    sget-object v2, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "loadAd("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v0, p1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", \""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p2

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v0, p3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p5

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v0, p4

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p6

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-virtual {v2}, Lcom/smartadserver/android/library/controller/SASAdViewController;->isPendingLoadAd()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 426
    if-eqz p6, :cond_0

    .line 428
    new-instance v2, Lcom/smartadserver/android/library/exception/SASPendingRequestException;

    const-string v3, "An ad request is currently pending on this SASAdView"

    invoke-direct {v2, v3}, Lcom/smartadserver/android/library/exception/SASPendingRequestException;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p6

    invoke-interface {v0, v2}, Lcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;->adLoadingFailed(Ljava/lang/Exception;)V

    .line 459
    :cond_0
    :goto_0
    return-void

    .line 436
    :cond_1
    if-eqz p8, :cond_4

    const/4 v12, 0x2

    .line 437
    .local v12, "count":I
    :goto_1
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-virtual {v2, v12}, Lcom/smartadserver/android/library/controller/SASAdViewController;->setPendingLoadAdCount(I)V

    .line 440
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->reset()V

    .line 442
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getLoaderView()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mCurrentLoaderView:Landroid/view/View;

    .line 443
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mCurrentLoaderView:Landroid/view/View;

    if-eqz v2, :cond_2

    .line 444
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mCurrentLoaderView:Landroid/view/View;

    invoke-virtual {p0, v2}, Lcom/smartadserver/android/library/ui/SASAdView;->installLoaderView(Landroid/view/View;)V

    .line 447
    :cond_2
    const/4 v10, 0x0

    .line 448
    .local v10, "parameters":Lorg/json/JSONObject;
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mGeoLocation:Landroid/location/Location;

    if-eqz v2, :cond_3

    .line 450
    :try_start_0
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 451
    .end local v10    # "parameters":Lorg/json/JSONObject;
    .local v14, "parameters":Lorg/json/JSONObject;
    :try_start_1
    const-string v2, "longitude"

    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mGeoLocation:Landroid/location/Location;

    invoke-virtual {v3}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    invoke-virtual {v14, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 452
    const-string v2, "latitude"

    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mGeoLocation:Landroid/location/Location;

    invoke-virtual {v3}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-virtual {v14, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v10, v14

    .line 458
    .end local v14    # "parameters":Lorg/json/JSONObject;
    .restart local v10    # "parameters":Lorg/json/JSONObject;
    :cond_3
    :goto_2
    iget-object v2, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    move/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p5

    move/from16 v7, p4

    move-object/from16 v8, p6

    move/from16 v9, p7

    move/from16 v11, p8

    invoke-virtual/range {v2 .. v11}, Lcom/smartadserver/android/library/controller/SASAdViewController;->loadAd(ILjava/lang/String;ILjava/lang/String;ZLcom/smartadserver/android/library/ui/SASAdView$AdResponseHandler;ILorg/json/JSONObject;Z)V

    goto :goto_0

    .line 436
    .end local v10    # "parameters":Lorg/json/JSONObject;
    .end local v12    # "count":I
    :cond_4
    const/4 v12, 0x1

    goto :goto_1

    .line 453
    .restart local v10    # "parameters":Lorg/json/JSONObject;
    .restart local v12    # "count":I
    :catch_0
    move-exception v13

    .line 454
    .local v13, "e":Lorg/json/JSONException;
    :goto_3
    invoke-virtual {v13}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_2

    .line 453
    .end local v10    # "parameters":Lorg/json/JSONObject;
    .end local v13    # "e":Lorg/json/JSONException;
    .restart local v14    # "parameters":Lorg/json/JSONObject;
    :catch_1
    move-exception v13

    move-object v10, v14

    .end local v14    # "parameters":Lorg/json/JSONObject;
    .restart local v10    # "parameters":Lorg/json/JSONObject;
    goto :goto_3
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .prologue
    .line 617
    sget-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v1, "onAttachedToWindow()"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 620
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/SASAdViewController;->enableListeners()V

    .line 621
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 661
    sget-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v1, "onConfigurationChanged"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 662
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 663
    invoke-direct {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->displayViewInfo()V

    .line 664
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mIsRequestLayoutNeeded:Z

    .line 665
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 1580
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElementProvider:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    if-eqz v0, :cond_0

    .line 1581
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElementProvider:Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/provider/http/SASHttpAdElementProvider;->attachToContext(Landroid/content/Context;)V

    .line 1584
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASWebView;->destroy()V

    .line 1585
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mSecondaryWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASWebView;->destroy()V

    .line 1587
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 628
    sget-object v0, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v1, "onDetachedFromWindow()"

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 629
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 631
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/SASAdViewController;->disableListeners()V

    .line 632
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->firePendingStateChangeEvent()V

    .line 633
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 2
    .param p1, "changed"    # Z
    .param p2, "l"    # I
    .param p3, "t"    # I
    .param p4, "r"    # I
    .param p5, "b"    # I

    .prologue
    .line 1698
    invoke-super/range {p0 .. p5}, Landroid/widget/RelativeLayout;->onLayout(ZIIII)V

    .line 1699
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/smartadserver/android/library/util/SASUtil;->getRotation(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->onOrientationChange(I)V

    .line 1700
    iget-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mIsRequestLayoutNeeded:Z

    if-eqz v0, :cond_0

    .line 1701
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDVideoController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->onOrientationChanged()V

    .line 1702
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mIsRequestLayoutNeeded:Z

    .line 1705
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->isShown()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->setViewable(Z)V

    .line 1706
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->firePendingStateChangeEvent()V

    .line 1707
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 2
    .param p1, "changedView"    # Landroid/view/View;
    .param p2, "visibility"    # I

    .prologue
    .line 643
    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    .line 644
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    if-eqz v0, :cond_0

    .line 645
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->isShown()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->setViewable(Z)V

    .line 646
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->firePendingStateChangeEvent()V

    .line 648
    :cond_0
    return-void
.end method

.method public open(Ljava/lang/String;)V
    .locals 8
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x1

    .line 543
    const-string v4, "sas:click"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 544
    iget-object v4, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElement:Lcom/smartadserver/android/library/model/SASAdElement;

    invoke-virtual {v4}, Lcom/smartadserver/android/library/model/SASAdElement;->getClickUrl()Ljava/lang/String;

    move-result-object p1

    .line 547
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    .line 548
    sget-object v4, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v5, "open(url) failed: url is empty"

    invoke-static {v4, v5}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 609
    :goto_0
    return-void

    .line 553
    :cond_1
    iget-object v4, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElement:Lcom/smartadserver/android/library/model/SASAdElement;

    if-eqz v4, :cond_6

    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/smartadserver/android/library/util/SASUtil;->isConnected(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 554
    sget-object v4, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "open("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    iget-object v4, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElement:Lcom/smartadserver/android/library/model/SASAdElement;

    invoke-virtual {v4}, Lcom/smartadserver/android/library/model/SASAdElement;->getClickPixelUrl()Ljava/lang/String;

    move-result-object v0

    .line 559
    .local v0, "clickPixelUrl":Ljava/lang/String;
    if-eqz v0, :cond_2

    const-string v4, ""

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 560
    iget-object v4, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mHttpRequestManager:Lcom/smartadserver/android/library/http/SASHttpRequestManager;

    invoke-virtual {v4, v0, v7}, Lcom/smartadserver/android/library/http/SASHttpRequestManager;->callUrl(Ljava/lang/String;Z)V

    .line 563
    :cond_2
    iput-boolean v7, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdWasOpened:Z

    .line 565
    iget-object v4, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdElement:Lcom/smartadserver/android/library/model/SASAdElement;

    invoke-virtual {v4}, Lcom/smartadserver/android/library/model/SASAdElement;->isOpenClickInApplication()Z

    move-result v4

    if-nez v4, :cond_5

    .line 567
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 570
    .local v3, "intent":Landroid/content/Intent;
    :try_start_0
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 572
    .local v1, "ctx":Landroid/content/Context;
    instance-of v4, v1, Landroid/app/Activity;

    if-nez v4, :cond_3

    .line 574
    const/high16 v4, 0x10000000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 577
    :cond_3
    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 580
    const-wide/16 v4, 0x3e8

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 587
    .end local v1    # "ctx":Landroid/content/Context;
    :goto_1
    iget-boolean v4, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mCollapseAfterAdOpened:Z

    if-eqz v4, :cond_4

    .line 588
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASAdView;->collapse()V

    goto :goto_0

    .line 590
    :cond_4
    iget-object v4, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v4, v4, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDVideoController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;

    invoke-virtual {v4}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDVideoController;->releasePlayer()V

    goto :goto_0

    .line 594
    .end local v3    # "intent":Landroid/content/Intent;
    :cond_5
    move-object v2, p1

    .line 595
    .local v2, "finalUrl":Ljava/lang/String;
    new-instance v4, Lcom/smartadserver/android/library/ui/SASAdView$1;

    invoke-direct {v4, p0, v2}, Lcom/smartadserver/android/library/ui/SASAdView$1;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 607
    .end local v0    # "clickPixelUrl":Ljava/lang/String;
    .end local v2    # "finalUrl":Ljava/lang/String;
    :cond_6
    sget-object v4, Lcom/smartadserver/android/library/ui/SASAdView;->TAG:Ljava/lang/String;

    const-string v5, "open(url) failed: no internet connection or adElement is null"

    invoke-static {v4, v5}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 584
    .restart local v0    # "clickPixelUrl":Ljava/lang/String;
    .restart local v3    # "intent":Landroid/content/Intent;
    :catch_0
    move-exception v4

    goto :goto_1

    .line 581
    :catch_1
    move-exception v4

    goto :goto_1
.end method

.method public raiseError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "errorMessage"    # Ljava/lang/String;
    .param p2, "javascriptEvent"    # Ljava/lang/String;

    .prologue
    .line 1725
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1726
    .local v0, "parameters":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1727
    invoke-virtual {p0, p2, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->sendJavascriptEvent(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 1728
    return-void
.end method

.method public removeCloseButton()V
    .locals 2

    .prologue
    .line 1531
    new-instance v0, Lcom/smartadserver/android/library/ui/SASAdView$9;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/ui/SASAdView$9;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 1536
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mWebView:Lcom/smartadserver/android/library/ui/SASWebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/ui/SASWebView;->setCloseButtonOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1537
    return-void
.end method

.method public abstract removeLoaderView(Landroid/view/View;)V
.end method

.method public removeStateChangeListener(Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;)Z
    .locals 1
    .param p1, "stateListener"    # Lcom/smartadserver/android/library/ui/SASAdView$OnStateChangeListener;

    .prologue
    .line 1605
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mStateListeners:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 1359
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->reset()V

    .line 1360
    new-instance v0, Lcom/smartadserver/android/library/ui/SASAdView$5;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/ui/SASAdView$5;-><init>(Lcom/smartadserver/android/library/ui/SASAdView;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->executeOnUIThread(Ljava/lang/Runnable;)V

    .line 1368
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdWasOpened:Z

    .line 1369
    return-void
.end method

.method public sendJavascriptEvent(Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 4
    .param p1, "eventName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 1737
    .local p2, "parameters":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1738
    .local v0, "builder":Ljava/lang/StringBuilder;
    const-string v3, "if (typeof mraid != \'undefined\') mraid.fire"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1739
    invoke-direct {p0, p1}, Lcom/smartadserver/android/library/ui/SASAdView;->firstLetterInUppercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1740
    const-string v3, "Event("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1741
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_1

    .line 1742
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1743
    .local v2, "parameter":Ljava/lang/String;
    const-string v3, "\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1744
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1745
    const-string v3, "\","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1747
    .end local v2    # "parameter":Ljava/lang/String;
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 1749
    .end local v1    # "i$":Ljava/util/Iterator;
    :cond_1
    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1751
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/smartadserver/android/library/ui/SASAdView;->injectJavaScript(Ljava/lang/String;)V

    .line 1752
    return-void
.end method

.method public setCoordinates(DD)V
    .locals 3
    .param p1, "latitude"    # D
    .param p3, "longitude"    # D

    .prologue
    .line 1655
    new-instance v0, Landroid/location/Location;

    const-string v1, "user"

    invoke-direct {v0, v1}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 1656
    .local v0, "geoLoc":Landroid/location/Location;
    invoke-virtual {v0, p3, p4}, Landroid/location/Location;->setLongitude(D)V

    .line 1657
    invoke-virtual {v0, p1, p2}, Landroid/location/Location;->setLatitude(D)V

    .line 1658
    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASAdView;->setLocation(Landroid/location/Location;)V

    .line 1659
    return-void
.end method

.method public setEnableStateChangeEvent(Z)V
    .locals 0
    .param p1, "enableStateChangeEvent"    # Z

    .prologue
    .line 1637
    iput-boolean p1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mEnableStateChangeEvent:Z

    .line 1638
    return-void
.end method

.method public setExpandParentContainer(Landroid/widget/FrameLayout;)V
    .locals 0
    .param p1, "expandParentContainer"    # Landroid/widget/FrameLayout;

    .prologue
    .line 1352
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpandParentContainer:Landroid/widget/FrameLayout;

    .line 1353
    return-void
.end method

.method public setExpandPolicy(I)V
    .locals 0
    .param p1, "expandPolicy"    # I

    .prologue
    .line 349
    iput p1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mExpandPolicy:I

    .line 350
    return-void
.end method

.method public setLoaderView(Landroid/view/View;)V
    .locals 0
    .param p1, "loaderView"    # Landroid/view/View;

    .prologue
    .line 1327
    iput-object p1, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mloaderView:Landroid/view/View;

    .line 1328
    return-void
.end method

.method public setLocation(Landroid/location/Location;)V
    .locals 1
    .param p1, "location"    # Landroid/location/Location;

    .prologue
    .line 1668
    if-eqz p1, :cond_0

    .line 1669
    new-instance v0, Landroid/location/Location;

    invoke-direct {v0, p1}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mGeoLocation:Landroid/location/Location;

    .line 1670
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mAdViewController:Lcom/smartadserver/android/library/controller/SASAdViewController;

    iget-object v0, v0, Lcom/smartadserver/android/library/controller/SASAdViewController;->mMRAIDController:Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->onLocationChange()V

    .line 1676
    :goto_0
    return-void

    .line 1672
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/smartadserver/android/library/ui/SASAdView;->mGeoLocation:Landroid/location/Location;

    goto :goto_0
.end method
