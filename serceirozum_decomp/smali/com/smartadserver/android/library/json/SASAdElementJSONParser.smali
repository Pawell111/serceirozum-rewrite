.class public Lcom/smartadserver/android/library/json/SASAdElementJSONParser;
.super Ljava/lang/Object;
.source "SASAdElementJSONParser.java"


# static fields
.field public static CLICK_COUNT_URL:Ljava/lang/String;

.field public static CLICK_URL:Ljava/lang/String;

.field public static CLOSE_BUTTON_POSITION:Ljava/lang/String;

.field public static CREATIVE_HTML:Ljava/lang/String;

.field public static CREATIVE_SCRIPT_URL:Ljava/lang/String;

.field public static EXPIRATION_DATE:Ljava/lang/String;

.field public static IMP_COUNT_URLS:Ljava/lang/String;

.field public static INSERTION_ID:Ljava/lang/String;

.field public static INTERSTITIAL_DURATION:Ljava/lang/String;

.field public static IS_PREFETCHABLE:Ljava/lang/String;

.field public static OPEN_CLICK_IN_APP:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const-string v0, "impUrls"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->IMP_COUNT_URLS:Ljava/lang/String;

    .line 22
    const-string v0, "countClickUrl"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CLICK_COUNT_URL:Ljava/lang/String;

    .line 23
    const-string v0, "openInApp"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->OPEN_CLICK_IN_APP:Ljava/lang/String;

    .line 24
    const-string v0, "closePosition"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CLOSE_BUTTON_POSITION:Ljava/lang/String;

    .line 25
    const-string v0, "duration"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->INTERSTITIAL_DURATION:Ljava/lang/String;

    .line 26
    const-string v0, "insertionId"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->INSERTION_ID:Ljava/lang/String;

    .line 27
    const-string v0, "expirationDate"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->EXPIRATION_DATE:Ljava/lang/String;

    .line 28
    const-string v0, "isOffline"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->IS_PREFETCHABLE:Ljava/lang/String;

    .line 29
    const-string v0, "html"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CREATIVE_HTML:Ljava/lang/String;

    .line 30
    const-string v0, "scriptUrl"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CREATIVE_SCRIPT_URL:Ljava/lang/String;

    .line 31
    const-string v0, "clickUrl"

    sput-object v0, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CLICK_URL:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adFromJsonString(Ljava/lang/String;)Lcom/smartadserver/android/library/model/SASAdElement;
    .locals 24
    .param p0, "jsonString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    .line 40
    const/4 v15, 0x0

    .line 44
    .local v15, "object":Lorg/json/JSONObject;
    new-instance v15, Lorg/json/JSONObject;

    .end local v15    # "object":Lorg/json/JSONObject;
    move-object/from16 v0, p0

    invoke-direct {v15, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 45
    .restart local v15    # "object":Lorg/json/JSONObject;
    const-string v18, "ad"

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15

    .line 47
    if-nez v15, :cond_0

    new-instance v18, Lorg/json/JSONException;

    const-string v19, "Missing root ad element"

    invoke-direct/range {v18 .. v19}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v18

    .line 49
    :cond_0
    const/4 v4, 0x0

    .line 50
    .local v4, "adElement":Lcom/smartadserver/android/library/model/SASAdElement;
    const-string v18, "html"

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 51
    .local v14, "html":Ljava/lang/String;
    sget-object v18, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CREATIVE_SCRIPT_URL:Ljava/lang/String;

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 53
    .local v16, "scriptUrl":Ljava/lang/String;
    const-string v18, ""

    move-object/from16 v0, v18

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_1

    const-string v18, ""

    move-object/from16 v0, v18

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_1

    new-instance v18, Lorg/json/JSONException;

    new-instance v19, Ljava/lang/StringBuilder;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuilder;-><init>()V

    const-string v20, "Missing required "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    sget-object v20, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CREATIVE_HTML:Ljava/lang/String;

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v20, " or "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    sget-object v20, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CREATIVE_SCRIPT_URL:Ljava/lang/String;

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v20, " element"

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-direct/range {v18 .. v19}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v18

    .line 57
    :cond_1
    new-instance v4, Lcom/smartadserver/android/library/model/SASAdElement;

    .end local v4    # "adElement":Lcom/smartadserver/android/library/model/SASAdElement;
    invoke-direct {v4}, Lcom/smartadserver/android/library/model/SASAdElement;-><init>()V

    .line 59
    .restart local v4    # "adElement":Lcom/smartadserver/android/library/model/SASAdElement;
    const-string v18, ""

    move-object/from16 v0, v18

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_4

    .line 60
    const-string v18, "SASHtmlContents"

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setBaseUrl(Ljava/lang/String;)V

    .line 61
    invoke-virtual {v4, v14}, Lcom/smartadserver/android/library/model/SASAdElement;->setHtmlContents(Ljava/lang/String;)V

    .line 93
    :goto_0
    sget-object v18, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->IMP_COUNT_URLS:Ljava/lang/String;

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setImpressionUrlString(Ljava/lang/String;)V

    .line 94
    sget-object v18, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CLICK_COUNT_URL:Ljava/lang/String;

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setClickPixelUrl(Ljava/lang/String;)V

    .line 95
    sget-object v18, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->OPEN_CLICK_IN_APP:Ljava/lang/String;

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v19, "1"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    move/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setOpenClickInApplication(Z)V

    .line 98
    sget-object v18, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CLOSE_BUTTON_POSITION:Ljava/lang/String;

    const/16 v19, 0x1

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-virtual {v15, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 99
    .local v6, "closeButtonPosition":I
    invoke-virtual {v4, v6}, Lcom/smartadserver/android/library/model/SASAdElement;->setCloseButtonPosition(I)V

    .line 102
    sget-object v18, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->INTERSTITIAL_DURATION:Ljava/lang/String;

    const-wide/high16 v20, -0x4010000000000000L    # -1.0

    move-object/from16 v0, v18

    move-wide/from16 v1, v20

    invoke-virtual {v15, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 103
    .local v8, "duration":D
    const-wide/16 v18, 0x0

    cmpl-double v18, v8, v18

    if-ltz v18, :cond_2

    .line 104
    const-wide v18, 0x408f400000000000L    # 1000.0

    mul-double v18, v18, v8

    move-wide/from16 v0, v18

    double-to-int v0, v0

    move/from16 v18, v0

    move/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setAdDuration(I)V

    .line 108
    :cond_2
    sget-object v18, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->INSERTION_ID:Ljava/lang/String;

    const/16 v19, 0x0

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-virtual {v15, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v18

    move/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setInsertionId(I)V

    .line 111
    sget-object v18, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->IS_PREFETCHABLE:Ljava/lang/String;

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v19, "0"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_8

    const/16 v18, 0x1

    :goto_1
    move/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setPrefetchable(Z)V

    .line 114
    sget-object v18, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->IS_PREFETCHABLE:Ljava/lang/String;

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v19, "2"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    move/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setNeedsDataConnection(Z)V

    .line 117
    const-wide/16 v18, 0x3e8

    sget-object v20, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->EXPIRATION_DATE:Ljava/lang/String;

    const-wide/16 v22, 0x0

    move-object/from16 v0, v20

    move-wide/from16 v1, v22

    invoke-virtual {v15, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v20

    mul-long v10, v18, v20

    .line 118
    .local v10, "expirationDateInMilliseconds":J
    const-wide/16 v18, 0x0

    cmp-long v18, v10, v18

    if-lez v18, :cond_3

    .line 119
    const-string v18, "GMT"

    invoke-static/range {v18 .. v18}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v13

    .line 120
    .local v13, "gmtCal":Ljava/util/Calendar;
    invoke-virtual {v13, v10, v11}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 121
    invoke-virtual {v13}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setExpirationDate(Ljava/util/Date;)V

    .line 125
    .end local v13    # "gmtCal":Ljava/util/Calendar;
    :cond_3
    sget-object v18, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CLICK_URL:Ljava/lang/String;

    move-object/from16 v0, v18

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setClickUrl(Ljava/lang/String;)V

    .line 127
    return-object v4

    .line 64
    .end local v6    # "closeButtonPosition":I
    .end local v8    # "duration":D
    .end local v10    # "expirationDateInMilliseconds":J
    :cond_4
    :try_start_0
    new-instance v17, Ljava/net/URL;

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 65
    .local v17, "url":Ljava/net/URL;
    move-object/from16 v0, v16

    invoke-virtual {v4, v0}, Lcom/smartadserver/android/library/model/SASAdElement;->setScriptUrl(Ljava/lang/String;)V

    .line 68
    const/16 v18, 0x1

    move/from16 v0, v18

    new-array v12, v0, [Ljava/lang/String;

    .line 69
    .local v12, "finalUrl":[Ljava/lang/String;
    move-object/from16 v0, v17

    invoke-static {v0, v12}, Lcom/smartadserver/android/library/util/SASFileUtil;->getFileContentsFromURL(Ljava/net/URL;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 71
    const/4 v5, 0x0

    .line 72
    .local v5, "baseURL":Ljava/lang/String;
    const/16 v18, 0x0

    aget-object v18, v12, v18

    if-eqz v18, :cond_5

    .line 73
    const/16 v18, 0x0

    aget-object v18, v12, v18

    invoke-static/range {v18 .. v18}, Lcom/smartadserver/android/library/util/SASUtil;->getBaseURL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 78
    :goto_2
    if-nez v5, :cond_6

    .line 79
    new-instance v18, Lorg/json/JSONException;

    new-instance v19, Ljava/lang/StringBuilder;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuilder;-><init>()V

    const-string v20, "Cannot get base URL for "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    sget-object v20, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CREATIVE_SCRIPT_URL:Ljava/lang/String;

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v20, ": "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-direct/range {v18 .. v19}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v18
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    .end local v5    # "baseURL":Ljava/lang/String;
    .end local v12    # "finalUrl":[Ljava/lang/String;
    .end local v17    # "url":Ljava/net/URL;
    :catch_0
    move-exception v7

    .line 88
    .local v7, "e":Ljava/net/MalformedURLException;
    new-instance v18, Lorg/json/JSONException;

    new-instance v19, Ljava/lang/StringBuilder;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuilder;-><init>()V

    const-string v20, "Invalid URL for "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    sget-object v20, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CREATIVE_SCRIPT_URL:Ljava/lang/String;

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v20, ": "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-direct/range {v18 .. v19}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v18

    .line 75
    .end local v7    # "e":Ljava/net/MalformedURLException;
    .restart local v5    # "baseURL":Ljava/lang/String;
    .restart local v12    # "finalUrl":[Ljava/lang/String;
    .restart local v17    # "url":Ljava/net/URL;
    :cond_5
    :try_start_1
    invoke-static/range {v16 .. v16}, Lcom/smartadserver/android/library/util/SASUtil;->getBaseURL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    .line 81
    :cond_6
    if-nez v14, :cond_7

    .line 82
    new-instance v18, Lorg/json/JSONException;

    new-instance v19, Ljava/lang/StringBuilder;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuilder;-><init>()V

    const-string v20, "Cannot get HTML contents for "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    sget-object v20, Lcom/smartadserver/android/library/json/SASAdElementJSONParser;->CREATIVE_SCRIPT_URL:Ljava/lang/String;

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v20, ": "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-direct/range {v18 .. v19}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v18

    .line 84
    :cond_7
    invoke-virtual {v4, v5}, Lcom/smartadserver/android/library/model/SASAdElement;->setBaseUrl(Ljava/lang/String;)V

    .line 85
    invoke-virtual {v4, v14}, Lcom/smartadserver/android/library/model/SASAdElement;->setHtmlContents(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    .line 111
    .end local v5    # "baseURL":Ljava/lang/String;
    .end local v12    # "finalUrl":[Ljava/lang/String;
    .end local v17    # "url":Ljava/net/URL;
    .restart local v6    # "closeButtonPosition":I
    .restart local v8    # "duration":D
    :cond_8
    const/16 v18, 0x0

    goto/16 :goto_1
.end method
