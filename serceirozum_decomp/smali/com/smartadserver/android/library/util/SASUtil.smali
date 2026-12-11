.class public Lcom/smartadserver/android/library/util/SASUtil;
.super Ljava/lang/Object;
.source "SASUtil.java"


# static fields
.field private static final LOGGING_TAG:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String;

.field public static UNKNOWN_APP:Ljava/lang/String;

.field private static UNKNOWN_USER_AGENT:Ljava/lang/String;

.field public static debugModeEnabled:Z

.field private static loggingEnabled:Ljava/lang/Boolean;

.field private static mConnectivityUtil:Lcom/smartadserver/android/library/util/SASConnectivityUtil;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 49
    const-class v0, Lcom/smartadserver/android/library/util/SASUtil;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/util/SASUtil;->TAG:Ljava/lang/String;

    .line 50
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/util/SASUtil;->loggingEnabled:Ljava/lang/Boolean;

    .line 51
    const-class v0, Lcom/smartadserver/android/library/util/SASUtil;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/util/SASUtil;->LOGGING_TAG:Ljava/lang/String;

    .line 57
    sput-boolean v1, Lcom/smartadserver/android/library/util/SASUtil;->debugModeEnabled:Z

    .line 58
    const-string v0, "unkownUserAgent"

    sput-object v0, Lcom/smartadserver/android/library/util/SASUtil;->UNKNOWN_USER_AGENT:Ljava/lang/String;

    .line 124
    const-string v0, "unknown app"

    sput-object v0, Lcom/smartadserver/android/library/util/SASUtil;->UNKNOWN_APP:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static URLEncode(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "parameter"    # Ljava/lang/String;

    .prologue
    .line 358
    if-eqz p0, :cond_0

    .line 359
    invoke-static {p0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "+"

    const-string v2, "%20"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 361
    .end local p0    # "parameter":Ljava/lang/String;
    :cond_0
    return-object p0
.end method

.method public static enableLogging()V
    .locals 1

    .prologue
    .line 76
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/smartadserver/android/library/util/SASUtil;->loggingEnabled:Ljava/lang/Boolean;

    .line 77
    return-void
.end method

.method public static getAppName(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 133
    sget-object v0, Lcom/smartadserver/android/library/util/SASUtil;->UNKNOWN_APP:Ljava/lang/String;

    .line 135
    .local v0, "appName":Ljava/lang/String;
    if-eqz p0, :cond_0

    .line 136
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 139
    :cond_0
    return-object v0
.end method

.method public static getBaseURL(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "url"    # Ljava/lang/String;

    .prologue
    .line 365
    if-eqz p0, :cond_0

    .line 366
    const/4 v0, 0x0

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 368
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getBitmapFromURL(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 6
    .param p0, "urlString"    # Ljava/lang/String;

    .prologue
    .line 319
    :try_start_0
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 320
    .local v4, "url":Ljava/net/URL;
    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 321
    .local v0, "connection":Ljava/net/HttpURLConnection;
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 322
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    .line 323
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 324
    .local v2, "input":Ljava/io/InputStream;
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    .line 328
    .end local v0    # "connection":Ljava/net/HttpURLConnection;
    .end local v2    # "input":Ljava/io/InputStream;
    .end local v4    # "url":Ljava/net/URL;
    :goto_0
    return-object v3

    .line 326
    :catch_0
    move-exception v1

    .line 327
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 328
    const/4 v3, 0x0

    goto :goto_0
.end method

.method public static getCalendarEventRecurrenceString(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 36
    .param p0, "recurrence"    # Lorg/json/JSONObject;

    .prologue
    .line 372
    const-string v32, "frequency"

    const-string v33, ""

    move-object/from16 v0, p0

    move-object/from16 v1, v32

    move-object/from16 v2, v33

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 373
    .local v19, "frequency":Ljava/lang/String;
    const-string v32, "interval"

    const/16 v33, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v32

    move/from16 v2, v33

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v24

    .line 374
    .local v24, "interval":I
    const-string v32, "expires"

    const-wide/16 v34, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v32

    move-wide/from16 v2, v34

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v20

    .line 375
    .local v20, "expiresTimestamp":J
    const-string v32, "daysInWeek"

    move-object/from16 v0, p0

    move-object/from16 v1, v32

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    .line 376
    .local v15, "daysInWeek":Lorg/json/JSONArray;
    const-string v32, "daysInMonth"

    move-object/from16 v0, p0

    move-object/from16 v1, v32

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    .line 377
    .local v14, "daysInMonth":Lorg/json/JSONArray;
    const-string v32, "daysInYear"

    move-object/from16 v0, p0

    move-object/from16 v1, v32

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v16

    .line 378
    .local v16, "daysInYear":Lorg/json/JSONArray;
    const-string v32, "weeksInMonth"

    move-object/from16 v0, p0

    move-object/from16 v1, v32

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v31

    .line 379
    .local v31, "weeksInMonth":Lorg/json/JSONArray;
    const-string v32, "monthsInYear"

    move-object/from16 v0, p0

    move-object/from16 v1, v32

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v28

    .line 381
    .local v28, "monthsInYear":Lorg/json/JSONArray;
    const-string v22, ""

    .line 382
    .local v22, "frequencyString":Ljava/lang/String;
    if-eqz v19, :cond_0

    .line 383
    const-string v32, "daily"

    move-object/from16 v0, v32

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v32

    if-eqz v32, :cond_8

    .line 384
    const-string v22, "FREQ=DAILY"

    .line 522
    :cond_0
    :goto_0
    const-string v25, ""

    .line 523
    .local v25, "intervalString":Ljava/lang/String;
    if-ltz v24, :cond_1

    .line 524
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    const-string v33, "INTERVAL="

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    .line 527
    :cond_1
    const-string v18, ""

    .line 528
    .local v18, "expiresString":Ljava/lang/String;
    const-wide/16 v32, 0x0

    cmp-long v32, v20, v32

    if-lez v32, :cond_2

    .line 529
    new-instance v17, Ljava/text/SimpleDateFormat;

    const-string v32, "yyyyMMdd"

    move-object/from16 v0, v17

    move-object/from16 v1, v32

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 530
    .local v17, "df":Ljava/text/SimpleDateFormat;
    new-instance v32, Ljava/util/Date;

    move-object/from16 v0, v32

    move-wide/from16 v1, v20

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    move-object/from16 v0, v17

    move-object/from16 v1, v32

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    .line 531
    .local v11, "dateString":Ljava/lang/String;
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    const-string v33, "UNTIL="

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 534
    .end local v11    # "dateString":Ljava/lang/String;
    .end local v17    # "df":Ljava/text/SimpleDateFormat;
    :cond_2
    const-string v29, ""

    .line 535
    .local v29, "recurrenceString":Ljava/lang/String;
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_3

    .line 536
    move-object/from16 v29, v22

    .line 538
    :cond_3
    invoke-virtual/range {v25 .. v25}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_5

    .line 539
    invoke-virtual/range {v29 .. v29}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_4

    .line 540
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ";"

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v29

    .line 542
    :cond_4
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v29

    .line 544
    :cond_5
    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_7

    .line 545
    invoke-virtual/range {v29 .. v29}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_6

    .line 546
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ";"

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v29

    .line 548
    :cond_6
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    move-object/from16 v1, v29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v29

    .line 550
    :cond_7
    return-object v29

    .line 385
    .end local v18    # "expiresString":Ljava/lang/String;
    .end local v25    # "intervalString":Ljava/lang/String;
    .end local v29    # "recurrenceString":Ljava/lang/String;
    :cond_8
    const-string v32, "weekly"

    move-object/from16 v0, v32

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v32

    if-eqz v32, :cond_c

    .line 386
    const-string v22, "FREQ=WEEKLY"

    .line 387
    if-eqz v15, :cond_0

    .line 388
    invoke-static {v15}, Lcom/smartadserver/android/library/util/SASUtil;->intArrayFromJsonArray(Lorg/json/JSONArray;)[I

    move-result-object v13

    .line 389
    .local v13, "days":[I
    const-string v4, ""

    .line 390
    .local v4, "byDayString":Ljava/lang/String;
    const/16 v32, 0x7

    move/from16 v0, v32

    new-array v12, v0, [Ljava/lang/String;

    const/16 v32, 0x0

    const-string v33, "SU"

    aput-object v33, v12, v32

    const/16 v32, 0x1

    const-string v33, "MO"

    aput-object v33, v12, v32

    const/16 v32, 0x2

    const-string v33, "TU"

    aput-object v33, v12, v32

    const/16 v32, 0x3

    const-string v33, "WE"

    aput-object v33, v12, v32

    const/16 v32, 0x4

    const-string v33, "TH"

    aput-object v33, v12, v32

    const/16 v32, 0x5

    const-string v33, "FR"

    aput-object v33, v12, v32

    const/16 v32, 0x6

    const-string v33, "SA"

    aput-object v33, v12, v32

    .line 391
    .local v12, "dayNames":[Ljava/lang/String;
    const/16 v23, 0x0

    .local v23, "i":I
    :goto_1
    array-length v0, v13

    move/from16 v32, v0

    move/from16 v0, v23

    move/from16 v1, v32

    if-ge v0, v1, :cond_a

    .line 392
    aget v8, v13, v23

    .line 393
    .local v8, "currentDay":I
    if-ltz v8, :cond_9

    const/16 v32, 0x6

    move/from16 v0, v32

    if-gt v8, v0, :cond_9

    .line 394
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    aget-object v33, v12, v8

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ","

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 391
    :cond_9
    add-int/lit8 v23, v23, 0x1

    goto :goto_1

    .line 398
    .end local v8    # "currentDay":I
    :cond_a
    const-string v32, ","

    move-object/from16 v0, v32

    invoke-virtual {v4, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v32

    if-eqz v32, :cond_b

    .line 399
    const/16 v32, 0x0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v33

    add-int/lit8 v33, v33, -0x1

    move/from16 v0, v32

    move/from16 v1, v33

    invoke-virtual {v4, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 402
    :cond_b
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_0

    .line 403
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ";BYDAY="

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    goto/16 :goto_0

    .line 407
    .end local v4    # "byDayString":Ljava/lang/String;
    .end local v12    # "dayNames":[Ljava/lang/String;
    .end local v13    # "days":[I
    .end local v23    # "i":I
    :cond_c
    const-string v32, "monthly"

    move-object/from16 v0, v32

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v32

    if-eqz v32, :cond_16

    .line 408
    const-string v22, "FREQ=MONTHLY"

    .line 409
    if-eqz v14, :cond_10

    .line 410
    invoke-static {v14}, Lcom/smartadserver/android/library/util/SASUtil;->intArrayFromJsonArray(Lorg/json/JSONArray;)[I

    move-result-object v13

    .line 411
    .restart local v13    # "days":[I
    const-string v5, ""

    .line 412
    .local v5, "byMonthDayString":Ljava/lang/String;
    const/16 v23, 0x0

    .restart local v23    # "i":I
    :goto_2
    array-length v0, v13

    move/from16 v32, v0

    move/from16 v0, v23

    move/from16 v1, v32

    if-ge v0, v1, :cond_e

    .line 413
    aget v8, v13, v23

    .line 414
    .restart local v8    # "currentDay":I
    const/16 v32, -0x1e

    move/from16 v0, v32

    if-lt v8, v0, :cond_d

    const/16 v32, 0x1f

    move/from16 v0, v32

    if-gt v8, v0, :cond_d

    if-eqz v8, :cond_d

    .line 415
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ","

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 412
    :cond_d
    add-int/lit8 v23, v23, 0x1

    goto :goto_2

    .line 419
    .end local v8    # "currentDay":I
    :cond_e
    const-string v32, ","

    move-object/from16 v0, v32

    invoke-virtual {v5, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v32

    if-eqz v32, :cond_f

    .line 420
    const/16 v32, 0x0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v33

    add-int/lit8 v33, v33, -0x1

    move/from16 v0, v32

    move/from16 v1, v33

    invoke-virtual {v5, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 423
    :cond_f
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_0

    .line 424
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ";BYMONTHDAY="

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    goto/16 :goto_0

    .line 427
    .end local v5    # "byMonthDayString":Ljava/lang/String;
    .end local v13    # "days":[I
    .end local v23    # "i":I
    :cond_10
    if-eqz v31, :cond_0

    .line 428
    invoke-static/range {v31 .. v31}, Lcom/smartadserver/android/library/util/SASUtil;->intArrayFromJsonArray(Lorg/json/JSONArray;)[I

    move-result-object v30

    .line 429
    .local v30, "weeks":[I
    const-string v5, ""

    .line 430
    .restart local v5    # "byMonthDayString":Ljava/lang/String;
    const/16 v23, 0x0

    .restart local v23    # "i":I
    :goto_3
    move-object/from16 v0, v30

    array-length v0, v0

    move/from16 v32, v0

    move/from16 v0, v23

    move/from16 v1, v32

    if-ge v0, v1, :cond_14

    .line 431
    aget v10, v30, v23

    .line 433
    .local v10, "currentWeek":I
    const/16 v32, -0x5

    move/from16 v0, v32

    if-lt v10, v0, :cond_11

    const/16 v32, 0x5

    move/from16 v0, v32

    if-gt v10, v0, :cond_11

    if-eqz v10, :cond_11

    .line 434
    if-lez v10, :cond_13

    .line 435
    const/16 v26, 0x1

    .local v26, "j":I
    :goto_4
    const/16 v32, 0x8

    move/from16 v0, v26

    move/from16 v1, v32

    if-ge v0, v1, :cond_11

    .line 436
    add-int/lit8 v32, v10, -0x1

    mul-int/lit8 v32, v32, 0x7

    add-int v8, v32, v26

    .line 437
    .restart local v8    # "currentDay":I
    const/16 v32, 0x1f

    move/from16 v0, v32

    if-le v8, v0, :cond_12

    .line 430
    .end local v8    # "currentDay":I
    .end local v26    # "j":I
    :cond_11
    add-int/lit8 v23, v23, 0x1

    goto :goto_3

    .line 440
    .restart local v8    # "currentDay":I
    .restart local v26    # "j":I
    :cond_12
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ","

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 435
    add-int/lit8 v26, v26, 0x1

    goto :goto_4

    .line 443
    .end local v8    # "currentDay":I
    .end local v26    # "j":I
    :cond_13
    const/16 v26, 0x1

    .restart local v26    # "j":I
    :goto_5
    const/16 v32, 0x8

    move/from16 v0, v26

    move/from16 v1, v32

    if-ge v0, v1, :cond_11

    .line 444
    add-int/lit8 v32, v10, 0x1

    mul-int/lit8 v32, v32, 0x7

    sub-int v8, v32, v26

    .line 445
    .restart local v8    # "currentDay":I
    const/16 v32, -0x1f

    move/from16 v0, v32

    if-lt v8, v0, :cond_11

    .line 448
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ","

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 443
    add-int/lit8 v26, v26, 0x1

    goto :goto_5

    .line 454
    .end local v8    # "currentDay":I
    .end local v10    # "currentWeek":I
    .end local v26    # "j":I
    :cond_14
    const-string v32, ","

    move-object/from16 v0, v32

    invoke-virtual {v5, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v32

    if-eqz v32, :cond_15

    .line 455
    const/16 v32, 0x0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v33

    add-int/lit8 v33, v33, -0x1

    move/from16 v0, v32

    move/from16 v1, v33

    invoke-virtual {v5, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 458
    :cond_15
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_0

    .line 459
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ";BYMONTHDAY="

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    goto/16 :goto_0

    .line 462
    .end local v5    # "byMonthDayString":Ljava/lang/String;
    .end local v23    # "i":I
    .end local v30    # "weeks":[I
    :cond_16
    const-string v32, "yearly"

    move-object/from16 v0, v32

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v32

    if-eqz v32, :cond_0

    .line 463
    const-string v22, "FREQ=YEARLY"

    .line 465
    if-eqz v28, :cond_1e

    .line 466
    invoke-static/range {v28 .. v28}, Lcom/smartadserver/android/library/util/SASUtil;->intArrayFromJsonArray(Lorg/json/JSONArray;)[I

    move-result-object v27

    .line 467
    .local v27, "months":[I
    const-string v6, ""

    .line 468
    .local v6, "byMonthString":Ljava/lang/String;
    const/16 v23, 0x0

    .restart local v23    # "i":I
    :goto_6
    move-object/from16 v0, v27

    array-length v0, v0

    move/from16 v32, v0

    move/from16 v0, v23

    move/from16 v1, v32

    if-ge v0, v1, :cond_18

    .line 469
    aget v9, v27, v23

    .line 470
    .local v9, "currentMonth":I
    if-ltz v9, :cond_17

    const/16 v32, 0xc

    move/from16 v0, v32

    if-gt v9, v0, :cond_17

    .line 471
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ","

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 468
    :cond_17
    add-int/lit8 v23, v23, 0x1

    goto :goto_6

    .line 475
    .end local v9    # "currentMonth":I
    :cond_18
    const-string v32, ","

    move-object/from16 v0, v32

    invoke-virtual {v6, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v32

    if-eqz v32, :cond_19

    .line 476
    const/16 v32, 0x0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v33

    add-int/lit8 v33, v33, -0x1

    move/from16 v0, v32

    move/from16 v1, v33

    invoke-virtual {v6, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 479
    :cond_19
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_1a

    .line 480
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ";BYMONTH="

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    .line 483
    :cond_1a
    if-eqz v14, :cond_0

    .line 484
    invoke-static {v14}, Lcom/smartadserver/android/library/util/SASUtil;->intArrayFromJsonArray(Lorg/json/JSONArray;)[I

    move-result-object v13

    .line 485
    .restart local v13    # "days":[I
    const-string v5, ""

    .line 486
    .restart local v5    # "byMonthDayString":Ljava/lang/String;
    const/16 v23, 0x0

    :goto_7
    array-length v0, v13

    move/from16 v32, v0

    move/from16 v0, v23

    move/from16 v1, v32

    if-ge v0, v1, :cond_1c

    .line 487
    aget v8, v13, v23

    .line 488
    .restart local v8    # "currentDay":I
    const/16 v32, -0x1e

    move/from16 v0, v32

    if-lt v8, v0, :cond_1b

    const/16 v32, 0x1f

    move/from16 v0, v32

    if-gt v8, v0, :cond_1b

    if-eqz v8, :cond_1b

    .line 489
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ","

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 486
    :cond_1b
    add-int/lit8 v23, v23, 0x1

    goto :goto_7

    .line 493
    .end local v8    # "currentDay":I
    :cond_1c
    const-string v32, ","

    move-object/from16 v0, v32

    invoke-virtual {v5, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v32

    if-eqz v32, :cond_1d

    .line 494
    const/16 v32, 0x0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v33

    add-int/lit8 v33, v33, -0x1

    move/from16 v0, v32

    move/from16 v1, v33

    invoke-virtual {v5, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 497
    :cond_1d
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_0

    .line 498
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ";BYMONTHDAY="

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    goto/16 :goto_0

    .line 501
    .end local v5    # "byMonthDayString":Ljava/lang/String;
    .end local v6    # "byMonthString":Ljava/lang/String;
    .end local v13    # "days":[I
    .end local v23    # "i":I
    .end local v27    # "months":[I
    :cond_1e
    if-eqz v16, :cond_0

    .line 502
    invoke-static/range {v16 .. v16}, Lcom/smartadserver/android/library/util/SASUtil;->intArrayFromJsonArray(Lorg/json/JSONArray;)[I

    move-result-object v13

    .line 503
    .restart local v13    # "days":[I
    const-string v7, ""

    .line 504
    .local v7, "byYearDayString":Ljava/lang/String;
    const/16 v23, 0x0

    .restart local v23    # "i":I
    :goto_8
    array-length v0, v13

    move/from16 v32, v0

    move/from16 v0, v23

    move/from16 v1, v32

    if-ge v0, v1, :cond_20

    .line 505
    aget v8, v13, v23

    .line 506
    .restart local v8    # "currentDay":I
    const/16 v32, -0x16d

    move/from16 v0, v32

    if-lt v8, v0, :cond_1f

    const/16 v32, 0x16e

    move/from16 v0, v32

    if-gt v8, v0, :cond_1f

    if-eqz v8, :cond_1f

    .line 507
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ","

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 504
    :cond_1f
    add-int/lit8 v23, v23, 0x1

    goto :goto_8

    .line 511
    .end local v8    # "currentDay":I
    :cond_20
    const-string v32, ","

    move-object/from16 v0, v32

    invoke-virtual {v7, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v32

    if-eqz v32, :cond_21

    .line 512
    const/16 v32, 0x0

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v33

    add-int/lit8 v33, v33, -0x1

    move/from16 v0, v32

    move/from16 v1, v33

    invoke-virtual {v7, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 515
    :cond_21
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v32

    if-lez v32, :cond_0

    .line 516
    new-instance v32, Ljava/lang/StringBuilder;

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v32

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    const-string v33, ";BYYEARDAY="

    invoke-virtual/range {v32 .. v33}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    move-object/from16 v0, v32

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    goto/16 :goto_0
.end method

.method public static getConnectivityManager(Landroid/content/Context;)Landroid/net/ConnectivityManager;
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 205
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    return-object v0
.end method

.method public static getDimensionInPixels(ILandroid/content/res/Resources;)I
    .locals 3
    .param p0, "dpSize"    # I
    .param p1, "resources"    # Landroid/content/res/Resources;

    .prologue
    .line 266
    const/4 v0, 0x1

    int-to-float v1, p0

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public static getLocalIpAddress()Ljava/lang/String;
    .locals 5

    .prologue
    .line 341
    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/NetworkInterface;>;"
    :cond_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 342
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/NetworkInterface;

    .line 343
    .local v3, "intf":Ljava/net/NetworkInterface;
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "enumIpAddr":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/InetAddress;>;"
    :cond_1
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 344
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InetAddress;

    .line 345
    .local v2, "inetAddress":Ljava/net/InetAddress;
    invoke-virtual {v2}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v4

    if-nez v4, :cond_1

    .line 346
    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    .line 353
    .end local v1    # "enumIpAddr":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/InetAddress;>;"
    .end local v2    # "inetAddress":Ljava/net/InetAddress;
    .end local v3    # "intf":Ljava/net/NetworkInterface;
    :goto_0
    return-object v4

    .line 350
    :catch_0
    move-exception v4

    .line 353
    :cond_2
    const-string v4, "unknown"

    goto :goto_0
.end method

.method public static getMD5Hash(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "input"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .prologue
    .line 187
    const-string v5, "MD5"

    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    .line 188
    .local v3, "msgDigest":Ljava/security/MessageDigest;
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/security/MessageDigest;->update([B)V

    .line 189
    invoke-virtual {v3}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v2

    .line 192
    .local v2, "messageDigest":[B
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 193
    .local v0, "hexString":Ljava/lang/StringBuffer;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v5, v2

    if-ge v1, v5, :cond_1

    .line 194
    aget-byte v5, v2, v1

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    .line 195
    .local v4, "value":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x2

    if-ge v5, v6, :cond_0

    .line 196
    const-string v5, "0"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 198
    :cond_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 193
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 200
    .end local v4    # "value":Ljava/lang/String;
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5
.end method

.method public static getRotation(Landroid/content/Context;)I
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 235
    const-string v3, "window"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    .line 237
    .local v2, "windowManager":Landroid/view/WindowManager;
    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 238
    .local v0, "orientation":I
    const/4 v1, -0x1

    .line 240
    .local v1, "ret":I
    packed-switch v0, :pswitch_data_0

    .line 258
    :goto_0
    return v1

    .line 242
    :pswitch_0
    const/4 v1, 0x0

    .line 243
    goto :goto_0

    .line 246
    :pswitch_1
    const/16 v1, 0x5a

    .line 247
    goto :goto_0

    .line 250
    :pswitch_2
    const/16 v1, 0xb4

    .line 251
    goto :goto_0

    .line 254
    :pswitch_3
    const/16 v1, 0x10e

    goto :goto_0

    .line 240
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public static getScreenOrientation(Landroid/content/Context;)I
    .locals 5
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 289
    invoke-static {p0}, Lcom/smartadserver/android/library/util/SASUtil;->isLandscapeDevice(Landroid/content/Context;)Z

    move-result v0

    .line 290
    .local v0, "isLandscapeDevice":Z
    invoke-static {p0}, Lcom/smartadserver/android/library/util/SASUtil;->getRotation(Landroid/content/Context;)I

    move-result v1

    .line 291
    .local v1, "rotation":I
    if-nez v0, :cond_2

    .line 292
    const/16 v4, 0x5a

    if-eq v1, v4, :cond_0

    const/16 v4, 0x10e

    if-ne v1, v4, :cond_1

    :cond_0
    move v2, v3

    .line 301
    :cond_1
    :goto_0
    return v2

    .line 298
    :cond_2
    if-eqz v1, :cond_3

    const/16 v4, 0xb4

    if-ne v1, v4, :cond_1

    :cond_3
    move v2, v3

    .line 299
    goto :goto_0
.end method

.method public static getTimestamp()Ljava/lang/String;
    .locals 3

    .prologue
    .line 333
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "ddMMyyyyhhmmss"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 334
    .local v1, "s":Ljava/text/SimpleDateFormat;
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 335
    .local v0, "format":Ljava/lang/String;
    return-object v0
.end method

.method public static getUID(Landroid/content/Context;)Ljava/lang/String;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 154
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "android_id"

    invoke-static {v2, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 156
    .local v0, "androidId":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 157
    const-string v0, "0000000000000000"

    .line 172
    :cond_0
    invoke-static {}, Lcom/smartadserver/android/library/ui/SASAdView;->isUseHashedAndroidId()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 176
    :try_start_0
    invoke-static {v0}, Lcom/smartadserver/android/library/util/SASUtil;->getMD5Hash(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 183
    :cond_1
    :goto_0
    return-object v0

    .line 178
    :catch_0
    move-exception v1

    .line 179
    .local v1, "e":Ljava/security/NoSuchAlgorithmException;
    invoke-virtual {v1}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    goto :goto_0
.end method

.method public static getUserAgent(Landroid/content/Context;)Ljava/lang/String;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 221
    sget-object v1, Lcom/smartadserver/android/library/util/SASUtil;->UNKNOWN_USER_AGENT:Ljava/lang/String;

    .line 224
    .local v1, "userAgent":Ljava/lang/String;
    :try_start_0
    new-instance v0, Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 225
    .local v0, "mWebView":Landroid/webkit/WebView;
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    invoke-virtual {v2}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v1

    .line 226
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 230
    .end local v0    # "mWebView":Landroid/webkit/WebView;
    :goto_0
    return-object v1

    .line 227
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method public static getViewIndexInParent(Landroid/view/View;)I
    .locals 2
    .param p0, "view"    # Landroid/view/View;

    .prologue
    .line 309
    const/4 v0, -0x1

    .line 310
    .local v0, "index":I
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 311
    .local v1, "parentView":Landroid/view/ViewGroup;
    if-eqz v1, :cond_0

    .line 312
    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 314
    :cond_0
    return v0
.end method

.method private static intArrayFromJsonArray(Lorg/json/JSONArray;)[I
    .locals 4
    .param p0, "jsonArray"    # Lorg/json/JSONArray;

    .prologue
    .line 554
    const/4 v2, 0x0

    .line 556
    .local v2, "result":[I
    if-eqz p0, :cond_0

    .line 557
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    .line 558
    .local v1, "length":I
    new-array v2, v1, [I

    .line 559
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v3, v2

    if-ge v0, v3, :cond_0

    .line 561
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v2, v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 559
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 566
    .end local v0    # "i":I
    .end local v1    # "length":I
    :cond_0
    return-object v2

    .line 562
    .restart local v0    # "i":I
    .restart local v1    # "length":I
    :catch_0
    move-exception v3

    goto :goto_1
.end method

.method public static isConnected(Landroid/content/Context;)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 209
    sget-object v1, Lcom/smartadserver/android/library/util/SASUtil;->mConnectivityUtil:Lcom/smartadserver/android/library/util/SASConnectivityUtil;

    if-nez v1, :cond_0

    .line 210
    invoke-static {p0}, Lcom/smartadserver/android/library/util/SASUtil;->getConnectivityManager(Landroid/content/Context;)Landroid/net/ConnectivityManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 211
    .local v0, "networkInfo":Landroid/net/NetworkInfo;
    if-eqz v0, :cond_1

    .line 212
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    .line 218
    .end local v0    # "networkInfo":Landroid/net/NetworkInfo;
    :goto_0
    return v1

    .line 216
    :cond_0
    sget-object v1, Lcom/smartadserver/android/library/util/SASUtil;->mConnectivityUtil:Lcom/smartadserver/android/library/util/SASConnectivityUtil;

    invoke-interface {v1, p0}, Lcom/smartadserver/android/library/util/SASConnectivityUtil;->isConnected(Landroid/content/Context;)Z

    move-result v1

    goto :goto_0

    .line 218
    .restart local v0    # "networkInfo":Landroid/net/NetworkInfo;
    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static isLandscapeDevice(Landroid/content/Context;)Z
    .locals 7
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 272
    const/4 v1, 0x0

    .line 274
    .local v1, "isLandscapeDevice":Z
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 275
    .local v0, "dm":Landroid/util/DisplayMetrics;
    invoke-static {p0}, Lcom/smartadserver/android/library/util/SASUtil;->getRotation(Landroid/content/Context;)I

    move-result v2

    .line 276
    .local v2, "rotation":I
    if-eqz v2, :cond_0

    const/16 v5, 0xb4

    if-ne v2, v5, :cond_2

    .line 277
    :cond_0
    iget v5, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v6, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v5, v6, :cond_1

    move v1, v3

    .line 281
    :goto_0
    return v1

    :cond_1
    move v1, v4

    .line 277
    goto :goto_0

    .line 279
    :cond_2
    iget v5, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v6, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-ge v5, v6, :cond_3

    move v1, v3

    :goto_1
    goto :goto_0

    :cond_3
    move v1, v4

    goto :goto_1
.end method

.method public static isUIThread()Z
    .locals 2

    .prologue
    .line 262
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static logDebug(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 119
    sget-boolean v0, Lcom/smartadserver/android/library/util/SASUtil;->debugModeEnabled:Z

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 120
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    :cond_0
    return-void
.end method

.method public static logError(Ljava/lang/String;)V
    .locals 1
    .param p0, "message"    # Ljava/lang/String;

    .prologue
    .line 108
    if-eqz p0, :cond_0

    .line 109
    sget-object v0, Lcom/smartadserver/android/library/util/SASUtil;->LOGGING_TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    :cond_0
    return-void
.end method

.method public static logInfo(Ljava/lang/String;)V
    .locals 1
    .param p0, "message"    # Ljava/lang/String;

    .prologue
    .line 86
    sget-object v0, Lcom/smartadserver/android/library/util/SASUtil;->loggingEnabled:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    .line 87
    sget-object v0, Lcom/smartadserver/android/library/util/SASUtil;->LOGGING_TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    :cond_0
    return-void
.end method

.method public static logWarning(Ljava/lang/String;)V
    .locals 1
    .param p0, "message"    # Ljava/lang/String;

    .prologue
    .line 97
    sget-object v0, Lcom/smartadserver/android/library/util/SASUtil;->loggingEnabled:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    .line 98
    sget-object v0, Lcom/smartadserver/android/library/util/SASUtil;->LOGGING_TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    :cond_0
    return-void
.end method

.method public static setConnectivityUtil(Lcom/smartadserver/android/library/util/SASConnectivityUtil;)V
    .locals 0
    .param p0, "connectivityUtil"    # Lcom/smartadserver/android/library/util/SASConnectivityUtil;

    .prologue
    .line 65
    sput-object p0, Lcom/smartadserver/android/library/util/SASUtil;->mConnectivityUtil:Lcom/smartadserver/android/library/util/SASConnectivityUtil;

    .line 66
    return-void
.end method
