.class public Lcom/smartadserver/android/library/model/SASAdElement;
.super Ljava/lang/Object;
.source "SASAdElement.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final BUTTON_BOTTOM_CENTER:I = 0x5

.field public static final BUTTON_BOTTOM_LEFT:I = 0x2

.field public static final BUTTON_BOTTOM_RIGHT:I = 0x3

.field public static final BUTTON_CENTER:I = 0x6

.field public static final BUTTON_TOP_CENTER:I = 0x4

.field public static final BUTTON_TOP_LEFT:I = 0x0

.field public static final BUTTON_TOP_RIGHT:I = 0x1

.field public static final DEFAULT_BASE_URL:Ljava/lang/String; = "SASHtmlContents"


# instance fields
.field private mAdDuration:I

.field private mBaseUrl:Ljava/lang/String;

.field private mClickPixelUrl:Ljava/lang/String;

.field private mClickUrl:Ljava/lang/String;

.field private mCloseButtonPosition:I

.field private mExpirationDate:Ljava/util/Date;

.field private mHtml:Ljava/lang/String;

.field private mImpressionUrls:Ljava/lang/String;

.field private mInsertionId:I

.field private mIsPrefetchable:Z

.field private mNeedsDataConnection:Z

.field private mOpenClickInApp:Z

.field private mScriptUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    const-string v0, ""

    iput-object v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mImpressionUrls:Ljava/lang/String;

    .line 87
    const-string v0, ""

    iput-object v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mClickPixelUrl:Ljava/lang/String;

    .line 94
    iput-boolean v1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mOpenClickInApp:Z

    .line 99
    const/4 v0, 0x1

    iput v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mCloseButtonPosition:I

    .line 104
    const/4 v0, -0x1

    iput v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mAdDuration:I

    .line 120
    iput-boolean v1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mIsPrefetchable:Z

    .line 126
    iput-boolean v1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mNeedsDataConnection:Z

    .line 131
    const-string v0, ""

    iput-object v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mClickUrl:Ljava/lang/String;

    .line 137
    return-void
.end method


# virtual methods
.method public getAdDuration()I
    .locals 1

    .prologue
    .line 287
    iget v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mAdDuration:I

    return v0
.end method

.method public getBaseUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 181
    iget-object v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mBaseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getClickPixelUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 228
    iget-object v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mClickPixelUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getClickUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 367
    iget-object v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mClickUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getCloseButtonPosition()I
    .locals 1

    .prologue
    .line 266
    iget v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mCloseButtonPosition:I

    return v0
.end method

.method public getExpirationDate()Ljava/util/Date;
    .locals 1

    .prologue
    .line 319
    iget-object v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mExpirationDate:Ljava/util/Date;

    return-object v0
.end method

.method public getHtmlContents()Ljava/lang/String;
    .locals 1

    .prologue
    .line 165
    iget-object v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mHtml:Ljava/lang/String;

    return-object v0
.end method

.method public getImpUrls()[Ljava/lang/String;
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 144
    const/4 v1, 0x0

    .line 145
    .local v1, "impUrls":[Ljava/lang/String;
    iget-object v3, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mImpressionUrls:Ljava/lang/String;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mImpressionUrls:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    iget-object v3, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mImpressionUrls:Ljava/lang/String;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 146
    iget-object v3, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mImpressionUrls:Ljava/lang/String;

    const-string v4, ",http"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 147
    .local v2, "splitUrls":[Ljava/lang/String;
    const/4 v0, 0x1

    .local v0, "i":I
    :goto_0
    array-length v3, v2

    if-ge v0, v3, :cond_0

    .line 148
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "http"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, v2, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    .line 147
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 150
    :cond_0
    array-length v3, v2

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    aget-object v3, v2, v5

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 151
    aget-object v3, v2, v5

    aget-object v4, v2, v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    .line 153
    :cond_1
    move-object v1, v2

    .line 157
    .end local v0    # "i":I
    .end local v2    # "splitUrls":[Ljava/lang/String;
    :goto_1
    return-object v1

    .line 155
    :cond_2
    new-array v1, v5, [Ljava/lang/String;

    goto :goto_1
.end method

.method public getImpressionUrlString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 212
    iget-object v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mImpressionUrls:Ljava/lang/String;

    return-object v0
.end method

.method public getInsertionId()I
    .locals 1

    .prologue
    .line 303
    iget v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mInsertionId:I

    return v0
.end method

.method public getScriptUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 196
    iget-object v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mScriptUrl:Ljava/lang/String;

    return-object v0
.end method

.method public isNeedsDataConnection()Z
    .locals 1

    .prologue
    .line 351
    iget-boolean v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mNeedsDataConnection:Z

    return v0
.end method

.method public isOpenClickInApplication()Z
    .locals 1

    .prologue
    .line 245
    iget-boolean v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mOpenClickInApp:Z

    return v0
.end method

.method public isPrefetchable()Z
    .locals 1

    .prologue
    .line 335
    iget-boolean v0, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mIsPrefetchable:Z

    return v0
.end method

.method public setAdDuration(I)V
    .locals 0
    .param p1, "adDuration"    # I

    .prologue
    .line 295
    iput p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mAdDuration:I

    .line 296
    return-void
.end method

.method public setBaseUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "baseUrl"    # Ljava/lang/String;

    .prologue
    .line 189
    iput-object p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mBaseUrl:Ljava/lang/String;

    .line 190
    return-void
.end method

.method public setClickPixelUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "clickPixelUrl"    # Ljava/lang/String;

    .prologue
    .line 236
    iput-object p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mClickPixelUrl:Ljava/lang/String;

    .line 237
    return-void
.end method

.method public setClickUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "clickUrl"    # Ljava/lang/String;

    .prologue
    .line 375
    iput-object p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mClickUrl:Ljava/lang/String;

    .line 376
    return-void
.end method

.method public setCloseButtonPosition(I)V
    .locals 0
    .param p1, "mCloseButtonPosition"    # I

    .prologue
    .line 279
    iput p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mCloseButtonPosition:I

    .line 280
    return-void
.end method

.method public setExpirationDate(Ljava/util/Date;)V
    .locals 0
    .param p1, "expirationDate"    # Ljava/util/Date;

    .prologue
    .line 327
    iput-object p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mExpirationDate:Ljava/util/Date;

    .line 328
    return-void
.end method

.method public setHtmlContents(Ljava/lang/String;)V
    .locals 0
    .param p1, "mHtml"    # Ljava/lang/String;

    .prologue
    .line 173
    iput-object p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mHtml:Ljava/lang/String;

    .line 174
    return-void
.end method

.method public setImpressionUrlString(Ljava/lang/String;)V
    .locals 0
    .param p1, "impressionUrlString"    # Ljava/lang/String;

    .prologue
    .line 220
    iput-object p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mImpressionUrls:Ljava/lang/String;

    .line 221
    return-void
.end method

.method public setInsertionId(I)V
    .locals 0
    .param p1, "insertionId"    # I

    .prologue
    .line 311
    iput p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mInsertionId:I

    .line 312
    return-void
.end method

.method public setNeedsDataConnection(Z)V
    .locals 0
    .param p1, "needsDataConnection"    # Z

    .prologue
    .line 359
    iput-boolean p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mNeedsDataConnection:Z

    .line 360
    return-void
.end method

.method public setOpenClickInApplication(Z)V
    .locals 0
    .param p1, "openClickInApp"    # Z

    .prologue
    .line 254
    iput-boolean p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mOpenClickInApp:Z

    .line 255
    return-void
.end method

.method public setPrefetchable(Z)V
    .locals 0
    .param p1, "isPrefetchable"    # Z

    .prologue
    .line 343
    iput-boolean p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mIsPrefetchable:Z

    .line 344
    return-void
.end method

.method public setScriptUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "scriptUrl"    # Ljava/lang/String;

    .prologue
    .line 203
    iput-object p1, p0, Lcom/smartadserver/android/library/model/SASAdElement;->mScriptUrl:Ljava/lang/String;

    .line 204
    return-void
.end method
