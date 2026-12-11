.class public Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;
.super Ljava/lang/Object;
.source "SASMRAIDExpandProperties.java"


# static fields
.field public static final COLLAPSE_AFTER_AD_OPENED_DEFAULT_VALUE:Z = false

.field public static final COLLAPSE_AFTER_AD_OPENED_PROPERTY:Ljava/lang/String; = "collapseAfterAdOpened"

.field public static final HEIGHT_PROPERTY:Ljava/lang/String; = "height"

.field public static final IS_MODAL_PROPERTY:Ljava/lang/String; = "isModal"

.field public static final USE_CUSTOM_CLOSE_PROPERTY:Ljava/lang/String; = "useCustomClose"

.field public static final WIDTH_PROPERTY:Ljava/lang/String; = "width"


# instance fields
.field public collapseAfterAdOpened:Z

.field public height:I

.field public isModal:Z

.field public useCustomClose:Z

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->width:I

    .line 29
    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->height:I

    .line 30
    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->useCustomClose:Z

    .line 31
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->isModal:Z

    .line 33
    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->collapseAfterAdOpened:Z

    .line 34
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 4
    .param p1, "jsonString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    const/4 v2, -0x1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 38
    .local v0, "object":Lorg/json/JSONObject;
    const-string v1, "width"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->width:I

    .line 39
    const-string v1, "height"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->height:I

    .line 40
    const-string v1, "useCustomClose"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->useCustomClose:Z

    .line 42
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->isModal:Z

    .line 43
    const-string v1, "collapseAfterAdOpened"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->collapseAfterAdOpened:Z

    .line 44
    return-void
.end method


# virtual methods
.method public toJSONString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 48
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 50
    .local v1, "jsonObject":Lorg/json/JSONObject;
    :try_start_0
    const-string v2, "width"

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->width:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 51
    const-string v2, "height"

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->height:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 52
    const-string v2, "useCustomClose"

    iget-boolean v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->useCustomClose:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 53
    const-string v2, "isModal"

    iget-boolean v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->isModal:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 54
    const-string v2, "collapseAfterAdOpened"

    iget-boolean v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDExpandProperties;->collapseAfterAdOpened:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 56
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 58
    :goto_0
    return-object v2

    .line 57
    :catch_0
    move-exception v0

    .line 58
    .local v0, "e":Lorg/json/JSONException;
    const-string v2, ""

    goto :goto_0
.end method
