.class public Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;
.super Ljava/lang/Object;
.source "SASMRAIDResizeProperties.java"


# static fields
.field public static final ALLOW_OFFSCREEN_PROPERTY:Ljava/lang/String; = "allowOffscreen"

.field public static final BOTTOM_CENTER:Ljava/lang/String; = "bottom-center"

.field public static final BOTTOM_LEFT:Ljava/lang/String; = "bottom-left"

.field public static final BOTTOM_RIGHT:Ljava/lang/String; = "bottom-right"

.field public static final CENTER:Ljava/lang/String; = "center"

.field public static final CUSTOM_CLOSE_POSITION_PROPERTY:Ljava/lang/String; = "customClosePosition"

.field public static final HEIGHT_PROPERTY:Ljava/lang/String; = "height"

.field public static final NONE:Ljava/lang/String; = "none"

.field public static final OFFSET_X_PROPERTY:Ljava/lang/String; = "offsetX"

.field public static final OFFSET_Y_PROPERTY:Ljava/lang/String; = "offsetY"

.field public static final TOP_CENTER:Ljava/lang/String; = "top-center"

.field public static final TOP_LEFT:Ljava/lang/String; = "top-left"

.field public static final TOP_RIGHT:Ljava/lang/String; = "top-right"

.field public static final WIDTH_PROPERTY:Ljava/lang/String; = "width"


# instance fields
.field public allowOffscreen:Z

.field public customClosePosition:Ljava/lang/String;

.field public height:I

.field public offsetX:I

.field public offsetY:I

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    const/4 v0, -0x1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-boolean v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->allowOffscreen:Z

    .line 43
    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->width:I

    .line 44
    iput v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->height:I

    .line 45
    const-string v0, "top-right"

    iput-object v0, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    .line 46
    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->offsetX:I

    .line 47
    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->offsetY:I

    .line 48
    iput-boolean v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->allowOffscreen:Z

    .line 50
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 5
    .param p1, "jsonString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, -0x1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-boolean v4, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->allowOffscreen:Z

    .line 59
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 60
    .local v0, "object":Lorg/json/JSONObject;
    const-string v1, "width"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->width:I

    .line 61
    const-string v1, "height"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->height:I

    .line 62
    const-string v1, "customClosePosition"

    const-string v2, "top-right"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    .line 63
    const-string v1, "offsetX"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->offsetX:I

    .line 64
    const-string v1, "offsetY"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->offsetY:I

    .line 65
    const-string v1, "allowOffscreen"

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->allowOffscreen:Z

    .line 66
    return-void
.end method


# virtual methods
.method public getCustomClosePositionAsInt()I
    .locals 3

    .prologue
    .line 95
    const/4 v0, 0x1

    .line 97
    .local v0, "intPosition":I
    const-string v1, "top-left"

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 98
    const/4 v0, 0x0

    .line 113
    :cond_0
    :goto_0
    return v0

    .line 99
    :cond_1
    const-string v1, "top-center"

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 100
    const/4 v0, 0x4

    goto :goto_0

    .line 101
    :cond_2
    const-string v1, "bottom-left"

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 102
    const/4 v0, 0x2

    goto :goto_0

    .line 103
    :cond_3
    const-string v1, "bottom-center"

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 104
    const/4 v0, 0x5

    goto :goto_0

    .line 105
    :cond_4
    const-string v1, "bottom-right"

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 106
    const/4 v0, 0x3

    goto :goto_0

    .line 107
    :cond_5
    const-string v1, "center"

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 108
    const/4 v0, 0x6

    goto :goto_0

    .line 109
    :cond_6
    const-string v1, "none"

    iget-object v2, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 110
    const/4 v0, 0x6

    goto :goto_0
.end method

.method public toJSONString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 74
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 76
    .local v1, "jsonObject":Lorg/json/JSONObject;
    :try_start_0
    const-string v2, "width"

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->width:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 77
    const-string v2, "height"

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->height:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 78
    const-string v2, "customClosePosition"

    iget-object v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->customClosePosition:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 79
    const-string v2, "offsetX"

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->offsetX:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 80
    const-string v2, "offsetY"

    iget v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->offsetY:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 81
    const-string v2, "allowOffscreen"

    iget-boolean v3, p0, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDResizeProperties;->allowOffscreen:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 83
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 85
    :goto_0
    return-object v2

    .line 84
    :catch_0
    move-exception v0

    .line 85
    .local v0, "e":Lorg/json/JSONException;
    const-string v2, ""

    goto :goto_0
.end method
