.class public Lcom/smartadserver/android/library/ui/SASWebView;
.super Landroid/widget/RelativeLayout;
.source "SASWebView.java"


# static fields
.field public static RULE_KEYS:[I

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private closeProgressContainer:Landroid/widget/RelativeLayout;

.field private inAppBrowserCloseButton:Landroid/widget/ImageButton;

.field private isDestroyed:Z

.field private mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

.field private mInternalWebView:Landroid/webkit/WebView;

.field private mNavigationControlBar:Landroid/widget/LinearLayout;

.field private progressBar:Landroid/widget/ProgressBar;

.field private useProgressBar:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 35
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/smartadserver/android/library/ui/SASWebView;->RULE_KEYS:[I

    .line 42
    const-class v0, Lcom/smartadserver/android/library/ui/SASWebView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/ui/SASWebView;->TAG:Ljava/lang/String;

    return-void

    .line 35
    nop

    :array_0
    .array-data 4
        0xa
        0xb
        0xc
        0x9
        0xe
        0xf
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/16 v9, 0xd

    const/4 v5, 0x1

    const/4 v8, -0x1

    const/4 v7, -0x2

    const/4 v6, 0x0

    .line 78
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 47
    iput-boolean v6, p0, Lcom/smartadserver/android/library/ui/SASWebView;->useProgressBar:Z

    .line 48
    iput-boolean v6, p0, Lcom/smartadserver/android/library/ui/SASWebView;->isDestroyed:Z

    .line 83
    new-instance v3, Landroid/webkit/WebView;

    invoke-direct {v3, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    .line 84
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    .line 85
    .local v2, "settings":Landroid/webkit/WebSettings;
    invoke-virtual {v2, v5}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 86
    sget-object v3, Landroid/webkit/WebSettings$PluginState;->ON:Landroid/webkit/WebSettings$PluginState;

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setPluginState(Landroid/webkit/WebSettings$PluginState;)V

    .line 90
    invoke-virtual {v2, v5}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 92
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    const/high16 v4, 0x2000000

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setScrollBarStyle(I)V

    .line 93
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v3, v6}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 94
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v3, v6}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    .line 96
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    new-instance v4, Lcom/smartadserver/android/library/ui/SASWebView$1;

    invoke-direct {v4, p0}, Lcom/smartadserver/android/library/ui/SASWebView$1;-><init>(Lcom/smartadserver/android/library/ui/SASWebView;)V

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 104
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    new-instance v4, Lcom/smartadserver/android/library/ui/SASWebView$2;

    invoke-direct {v4, p0}, Lcom/smartadserver/android/library/ui/SASWebView$2;-><init>(Lcom/smartadserver/android/library/ui/SASWebView;)V

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 132
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v3, v5}, Landroid/webkit/WebView;->setFocusable(Z)V

    .line 133
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v3, v5}, Landroid/webkit/WebView;->setFocusableInTouchMode(Z)V

    .line 153
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v4}, Lcom/smartadserver/android/library/ui/SASWebView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    invoke-direct {p0}, Lcom/smartadserver/android/library/ui/SASWebView;->initNavigationBar()V

    .line 161
    new-instance v3, Lcom/smartadserver/android/library/ui/SASCloseButton;

    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASWebView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/smartadserver/android/library/ui/SASCloseButton;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

    .line 162
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 163
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setVisibility(I)V

    .line 165
    new-instance v3, Landroid/widget/ProgressBar;

    const/4 v4, 0x0

    const v5, 0x1010287

    invoke-direct {v3, p1, v4, v5}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->progressBar:Landroid/widget/ProgressBar;

    .line 166
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->progressBar:Landroid/widget/ProgressBar;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 168
    new-instance v3, Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASWebView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->closeProgressContainer:Landroid/widget/RelativeLayout;

    .line 169
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 170
    .local v0, "lp1":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {v0, v9, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 171
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->closeProgressContainer:Landroid/widget/RelativeLayout;

    iget-object v4, p0, Lcom/smartadserver/android/library/ui/SASWebView;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v4, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

    invoke-virtual {v3}, Lcom/smartadserver/android/library/ui/SASCloseButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 173
    .local v1, "lp2":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {v1, v9, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 174
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->closeProgressContainer:Landroid/widget/RelativeLayout;

    iget-object v4, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 176
    iget-object v3, p0, Lcom/smartadserver/android/library/ui/SASWebView;->closeProgressContainer:Landroid/widget/RelativeLayout;

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v4}, Lcom/smartadserver/android/library/ui/SASWebView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    invoke-super {p0, v6}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 180
    return-void
.end method

.method static synthetic access$000(Lcom/smartadserver/android/library/ui/SASWebView;)Landroid/widget/ProgressBar;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASWebView;

    .prologue
    .line 33
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->progressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$100(Lcom/smartadserver/android/library/ui/SASWebView;)Landroid/webkit/WebView;
    .locals 1
    .param p0, "x0"    # Lcom/smartadserver/android/library/ui/SASWebView;

    .prologue
    .line 33
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    return-object v0
.end method

.method public static applyLayoutRules([ILandroid/widget/RelativeLayout$LayoutParams;)V
    .locals 3
    .param p0, "ruleValues"    # [I
    .param p1, "layoutParams"    # Landroid/widget/RelativeLayout$LayoutParams;

    .prologue
    .line 315
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v1, Lcom/smartadserver/android/library/ui/SASWebView;->RULE_KEYS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 316
    sget-object v1, Lcom/smartadserver/android/library/ui/SASWebView;->RULE_KEYS:[I

    aget v1, v1, v0

    aget v2, p0, v0

    invoke-virtual {p1, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 315
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 319
    :cond_0
    return-void
.end method

.method public static computeLayoutRulesForCloseButtonPosition(I)[I
    .locals 8
    .param p0, "position"    # I

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 284
    const/4 v1, -0x1

    .line 286
    .local v1, "trueValue":I
    packed-switch p0, :pswitch_data_0

    .line 306
    const/4 v2, 0x6

    new-array v0, v2, [I

    aput v1, v0, v3

    aput v3, v0, v4

    aput v3, v0, v5

    aput v1, v0, v6

    aput v3, v0, v7

    const/4 v2, 0x5

    aput v3, v0, v2

    .line 311
    .local v0, "ruleValues":[I
    :goto_0
    return-object v0

    .line 288
    .end local v0    # "ruleValues":[I
    :pswitch_0
    const/4 v2, 0x6

    new-array v0, v2, [I

    aput v1, v0, v3

    aput v1, v0, v4

    aput v3, v0, v5

    aput v3, v0, v6

    aput v3, v0, v7

    const/4 v2, 0x5

    aput v3, v0, v2

    .line 289
    .restart local v0    # "ruleValues":[I
    goto :goto_0

    .line 291
    .end local v0    # "ruleValues":[I
    :pswitch_1
    const/4 v2, 0x6

    new-array v0, v2, [I

    aput v3, v0, v3

    aput v3, v0, v4

    aput v1, v0, v5

    aput v1, v0, v6

    aput v3, v0, v7

    const/4 v2, 0x5

    aput v3, v0, v2

    .line 292
    .restart local v0    # "ruleValues":[I
    goto :goto_0

    .line 294
    .end local v0    # "ruleValues":[I
    :pswitch_2
    const/4 v2, 0x6

    new-array v0, v2, [I

    aput v3, v0, v3

    aput v1, v0, v4

    aput v1, v0, v5

    aput v3, v0, v6

    aput v3, v0, v7

    const/4 v2, 0x5

    aput v3, v0, v2

    .line 295
    .restart local v0    # "ruleValues":[I
    goto :goto_0

    .line 297
    .end local v0    # "ruleValues":[I
    :pswitch_3
    const/4 v2, 0x6

    new-array v0, v2, [I

    aput v1, v0, v3

    aput v3, v0, v4

    aput v3, v0, v5

    aput v3, v0, v6

    aput v1, v0, v7

    const/4 v2, 0x5

    aput v3, v0, v2

    .line 298
    .restart local v0    # "ruleValues":[I
    goto :goto_0

    .line 300
    .end local v0    # "ruleValues":[I
    :pswitch_4
    const/4 v2, 0x6

    new-array v0, v2, [I

    aput v3, v0, v3

    aput v3, v0, v4

    aput v1, v0, v5

    aput v3, v0, v6

    aput v1, v0, v7

    const/4 v2, 0x5

    aput v3, v0, v2

    .line 301
    .restart local v0    # "ruleValues":[I
    goto :goto_0

    .line 303
    .end local v0    # "ruleValues":[I
    :pswitch_5
    const/4 v2, 0x6

    new-array v0, v2, [I

    aput v3, v0, v3

    aput v3, v0, v4

    aput v3, v0, v5

    aput v3, v0, v6

    aput v1, v0, v7

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 304
    .restart local v0    # "ruleValues":[I
    goto :goto_0

    .line 286
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method private initNavigationBar()V
    .locals 12

    .prologue
    const/4 v11, -0x1

    const/4 v10, 0x0

    .line 184
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASWebView;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 185
    .local v1, "ctx":Landroid/content/Context;
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    .line 186
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 189
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v9, 0x2

    new-array v9, v9, [I

    fill-array-data v9, :array_0

    invoke-direct {v4, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 192
    .local v4, "gd":Landroid/graphics/drawable/GradientDrawable;
    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 194
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 198
    new-instance v0, Landroid/widget/ImageButton;

    invoke-direct {v0, v1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 199
    .local v0, "backButton":Landroid/widget/ImageButton;
    invoke-virtual {v0, v10}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 200
    sget-object v8, Lcom/smartadserver/android/library/res/SASBitmapResources;->IN_APP_BROWSER_BACK:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v8}, Landroid/widget/ImageButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 201
    new-instance v8, Lcom/smartadserver/android/library/ui/SASWebView$3;

    invoke-direct {v8, p0}, Lcom/smartadserver/android/library/ui/SASWebView$3;-><init>(Lcom/smartadserver/android/library/ui/SASWebView;)V

    invoke-virtual {v0, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    new-instance v3, Landroid/widget/ImageButton;

    invoke-direct {v3, v1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 207
    .local v3, "forwardButton":Landroid/widget/ImageButton;
    invoke-virtual {v3, v10}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 208
    sget-object v8, Lcom/smartadserver/android/library/res/SASBitmapResources;->IN_APP_BROWSER_FORWARD:Landroid/graphics/Bitmap;

    invoke-virtual {v3, v8}, Landroid/widget/ImageButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 209
    new-instance v8, Lcom/smartadserver/android/library/ui/SASWebView$4;

    invoke-direct {v8, p0}, Lcom/smartadserver/android/library/ui/SASWebView$4;-><init>(Lcom/smartadserver/android/library/ui/SASWebView;)V

    invoke-virtual {v3, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    new-instance v7, Landroid/widget/ImageButton;

    invoke-direct {v7, v1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 215
    .local v7, "refreshButton":Landroid/widget/ImageButton;
    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 216
    sget-object v8, Lcom/smartadserver/android/library/res/SASBitmapResources;->IN_APP_BROWSER_REFRESH:Landroid/graphics/Bitmap;

    invoke-virtual {v7, v8}, Landroid/widget/ImageButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 217
    new-instance v8, Lcom/smartadserver/android/library/ui/SASWebView$5;

    invoke-direct {v8, p0}, Lcom/smartadserver/android/library/ui/SASWebView$5;-><init>(Lcom/smartadserver/android/library/ui/SASWebView;)V

    invoke-virtual {v7, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    new-instance v8, Landroid/widget/ImageButton;

    invoke-direct {v8, v1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    iput-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->inAppBrowserCloseButton:Landroid/widget/ImageButton;

    .line 225
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->inAppBrowserCloseButton:Landroid/widget/ImageButton;

    invoke-virtual {v8, v10}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 226
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->inAppBrowserCloseButton:Landroid/widget/ImageButton;

    sget-object v9, Lcom/smartadserver/android/library/res/SASBitmapResources;->IN_APP_BROWSER_CLOSE:Landroid/graphics/Bitmap;

    invoke-virtual {v8, v9}, Landroid/widget/ImageButton;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 228
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 230
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 233
    .local v2, "filler":Landroid/widget/ImageView;
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 234
    invoke-virtual {v2}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 235
    .local v5, "llp":Landroid/widget/LinearLayout$LayoutParams;
    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 236
    iput v11, v5, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 237
    const/high16 v8, 0x3f800000    # 1.0f

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 239
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/smartadserver/android/library/ui/SASWebView;->inAppBrowserCloseButton:Landroid/widget/ImageButton;

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    new-instance v6, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v6, v11, v8}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 244
    .local v6, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v8, 0xc

    invoke-virtual {v6, v8, v11}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 247
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 249
    iget-object v8, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v8, v6}, Lcom/smartadserver/android/library/ui/SASWebView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    return-void

    .line 189
    :array_0
    .array-data 4
        -0x9e9d9f
        -0xececed
    .end array-data
.end method


# virtual methods
.method public addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;
    .param p2, "interfaceName"    # Ljava/lang/String;

    .prologue
    .line 362
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 363
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 1
    .param p1, "child"    # Landroid/view/View;
    .param p2, "index"    # I
    .param p3, "params"    # Landroid/view/ViewGroup$LayoutParams;

    .prologue
    .line 259
    invoke-super {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 260
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->closeProgressContainer:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_0

    .line 261
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->closeProgressContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASWebView;->bringChildToFront(Landroid/view/View;)V

    .line 262
    :cond_0
    return-void
.end method

.method public clearCache(Z)V
    .locals 1
    .param p1, "b"    # Z

    .prologue
    .line 393
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 394
    return-void
.end method

.method public clearView()V
    .locals 1

    .prologue
    .line 376
    iget-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->isDestroyed:Z

    if-nez v0, :cond_0

    .line 377
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearView()V

    .line 378
    :cond_0
    return-void
.end method

.method public destroy()V
    .locals 3

    .prologue
    .line 397
    sget-object v0, Lcom/smartadserver/android/library/ui/SASWebView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDestroy called on webview: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/smartadserver/android/library/util/SASUtil;->logDebug(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    iget-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->isDestroyed:Z

    if-nez v0, :cond_0

    .line 399
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->isDestroyed:Z

    .line 400
    new-instance v0, Lcom/smartadserver/android/library/ui/SASWebView$6;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/ui/SASWebView$6;-><init>(Lcom/smartadserver/android/library/ui/SASWebView;)V

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASWebView;->post(Ljava/lang/Runnable;)Z

    .line 413
    :cond_0
    return-void
.end method

.method public getCloseButtonVisibility()I
    .locals 1

    .prologue
    .line 341
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASCloseButton;->getVisibility()I

    move-result v0

    return v0
.end method

.method public getSettings()Landroid/webkit/WebSettings;
    .locals 1

    .prologue
    .line 358
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    return-object v0
.end method

.method public isInAppBrowserMode()Z
    .locals 2

    .prologue
    .line 427
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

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

.method public isUseProgressBar()Z
    .locals 1

    .prologue
    .line 62
    iget-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->useProgressBar:Z

    return v0
.end method

.method public loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "baseUrl"    # Ljava/lang/String;
    .param p2, "data"    # Ljava/lang/String;
    .param p3, "mimeType"    # Ljava/lang/String;
    .param p4, "encoding"    # Ljava/lang/String;
    .param p5, "historyUrl"    # Ljava/lang/String;

    .prologue
    .line 371
    iget-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->isDestroyed:Z

    if-nez v0, :cond_0

    .line 372
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    :cond_0
    return-void
.end method

.method public loadUrl(Ljava/lang/String;)V
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 366
    iget-boolean v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->isDestroyed:Z

    if-nez v0, :cond_0

    .line 367
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 368
    :cond_0
    return-void
.end method

.method public setBackgroundColor(I)V
    .locals 1
    .param p1, "color"    # I

    .prologue
    .line 328
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 329
    return-void
.end method

.method public setCloseButtonOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1
    .param p1, "clickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 353
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

    invoke-virtual {v0, p1}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 354
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->inAppBrowserCloseButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    return-void
.end method

.method public setCloseButtonPosition(I)V
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 278
    invoke-static {p1}, Lcom/smartadserver/android/library/ui/SASWebView;->computeLayoutRulesForCloseButtonPosition(I)[I

    move-result-object v1

    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->closeProgressContainer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-static {v1, v0}, Lcom/smartadserver/android/library/ui/SASWebView;->applyLayoutRules([ILandroid/widget/RelativeLayout$LayoutParams;)V

    .line 279
    invoke-virtual {p0}, Lcom/smartadserver/android/library/ui/SASWebView;->forceLayout()V

    .line 280
    return-void
.end method

.method public setCloseButtonSize(II)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    const/4 v0, -0x1

    .line 345
    if-eq p1, v0, :cond_0

    if-ne p2, v0, :cond_1

    .line 346
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

    invoke-virtual {v0}, Lcom/smartadserver/android/library/ui/SASCloseButton;->reset()V

    .line 350
    :goto_0
    return-void

    .line 348
    :cond_1
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

    invoke-virtual {v0, p1, p2}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setCloseArea(II)V

    goto :goto_0
.end method

.method public setCloseButtonVisibility(I)V
    .locals 1
    .param p1, "visibility"    # I

    .prologue
    .line 337
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mCloseButton:Lcom/smartadserver/android/library/ui/SASCloseButton;

    invoke-virtual {v0, p1}, Lcom/smartadserver/android/library/ui/SASCloseButton;->setVisibility(I)V

    .line 338
    return-void
.end method

.method public setInAppBrowserMode(Z)V
    .locals 3
    .param p1, "inAppBrowserMode"    # Z

    .prologue
    const/4 v2, 0x0

    .line 416
    if-eqz p1, :cond_0

    .line 417
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 418
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASWebView;->setCloseButtonVisibility(I)V

    .line 419
    invoke-virtual {p0, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->setUseProgressBar(Z)V

    .line 425
    :goto_0
    return-void

    .line 421
    :cond_0
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mNavigationControlBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 422
    invoke-virtual {p0, v2}, Lcom/smartadserver/android/library/ui/SASWebView;->setCloseButtonVisibility(I)V

    .line 423
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/smartadserver/android/library/ui/SASWebView;->setUseProgressBar(Z)V

    goto :goto_0
.end method

.method public setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    .locals 1
    .param p1, "l"    # Landroid/view/View$OnTouchListener;

    .prologue
    .line 333
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 334
    return-void
.end method

.method public setPictureListener(Landroid/webkit/WebView$PictureListener;)V
    .locals 1
    .param p1, "listener"    # Landroid/webkit/WebView$PictureListener;

    .prologue
    .line 389
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setPictureListener(Landroid/webkit/WebView$PictureListener;)V

    .line 390
    return-void
.end method

.method public setUseProgressBar(Z)V
    .locals 0
    .param p1, "useProgressBar"    # Z

    .prologue
    .line 70
    iput-boolean p1, p0, Lcom/smartadserver/android/library/ui/SASWebView;->useProgressBar:Z

    .line 71
    return-void
.end method

.method public setWebChromeClient(Landroid/webkit/WebChromeClient;)V
    .locals 1
    .param p1, "client"    # Landroid/webkit/WebChromeClient;

    .prologue
    .line 385
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 386
    return-void
.end method

.method public setWebViewClient(Landroid/webkit/WebViewClient;)V
    .locals 1
    .param p1, "client"    # Landroid/webkit/WebViewClient;

    .prologue
    .line 381
    iget-object v0, p0, Lcom/smartadserver/android/library/ui/SASWebView;->mInternalWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 382
    return-void
.end method
