.class public Lcom/smartadserver/android/library/offline/SASAdCacheManager;
.super Ljava/lang/Object;
.source "SASAdCacheManager.java"


# static fields
.field public static READY_FOLDER_EXTENSION:Ljava/lang/String; = null

.field private static final SAS_AD_ELEMENT_FILENAME:Ljava/lang/String; = "SasAdElement.bin"

.field private static final SAS_INSERTION_TO_PLACEMENTS_TABLE_NAME:Ljava/lang/String; = "insertionIdToPlacements.bin"

.field private static final SAS_PLACEMENT_TO_INSERTION_TABLE_NAME:Ljava/lang/String; = "placementToCurrentInsertionID.bin"

.field public static TEMP_FOLDER_EXTENSION:Ljava/lang/String;

.field private static sCacheManagerInstance:Lcom/smartadserver/android/library/offline/SASAdCacheManager;


# instance fields
.field private insertionIdToPlacements:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private mContextWeakRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private mInsertionsInDownload:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private placementToCurrentInsertionID:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 35
    const-string v0, ".ready"

    sput-object v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->READY_FOLDER_EXTENSION:Ljava/lang/String;

    .line 36
    const-string v0, ".temp"

    sput-object v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->TEMP_FOLDER_EXTENSION:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mInsertionsInDownload:Ljava/util/HashSet;

    .line 74
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mContextWeakRef:Ljava/lang/ref/WeakReference;

    .line 76
    invoke-direct {p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "SmartAdServerCache"

    const-string v2, "placementToCurrentInsertionID.bin"

    invoke-static {v0, v1, v2}, Lcom/smartadserver/android/library/util/SASFileUtil;->readObjectFromCache(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Hashtable;

    iput-object v0, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->placementToCurrentInsertionID:Ljava/util/Hashtable;

    .line 78
    iget-object v0, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->placementToCurrentInsertionID:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    .line 79
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->placementToCurrentInsertionID:Ljava/util/Hashtable;

    .line 82
    :cond_0
    invoke-direct {p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "SmartAdServerCache"

    const-string v2, "insertionIdToPlacements.bin"

    invoke-static {v0, v1, v2}, Lcom/smartadserver/android/library/util/SASFileUtil;->readObjectFromCache(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Hashtable;

    iput-object v0, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->insertionIdToPlacements:Ljava/util/Hashtable;

    .line 84
    iget-object v0, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->insertionIdToPlacements:Ljava/util/Hashtable;

    if-nez v0, :cond_1

    .line 85
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->insertionIdToPlacements:Ljava/util/Hashtable;

    .line 88
    :cond_1
    return-void
.end method

.method private downloadFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4
    .param p1, "sourceURL"    # Ljava/lang/String;
    .param p2, "relativeFilePath"    # Ljava/lang/String;

    .prologue
    .line 352
    const/4 v1, 0x0

    .line 356
    .local v1, "success":Z
    :try_start_0
    invoke-direct {p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "SmartAdServerCache"

    invoke-static {v2, p1, v3, p2}, Lcom/smartadserver/android/library/util/SASFileUtil;->downloadFileToPath(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 357
    const/4 v1, 0x1

    .line 363
    :goto_0
    return v1

    .line 359
    :catch_0
    move-exception v0

    .line 360
    .local v0, "e":Ljava/io/IOException;
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private generatePlacementKey(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "target"    # Ljava/lang/String;

    .prologue
    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getContext()Landroid/content/Context;
    .locals 1

    .prologue
    .line 91
    iget-object v0, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mContextWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/smartadserver/android/library/offline/SASAdCacheManager;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/smartadserver/android/library/exception/SASAdCachingException;
        }
    .end annotation

    .prologue
    .line 44
    sget-object v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->sCacheManagerInstance:Lcom/smartadserver/android/library/offline/SASAdCacheManager;

    if-nez v0, :cond_2

    .line 45
    if-nez p0, :cond_0

    .line 46
    new-instance v0, Lcom/smartadserver/android/library/exception/SASAdCachingException;

    const-string v1, "Can not get cache manager instance: associated context is null"

    invoke-direct {v0, v1}, Lcom/smartadserver/android/library/exception/SASAdCachingException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 49
    :cond_0
    new-instance v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;

    invoke-direct {v0, p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->sCacheManagerInstance:Lcom/smartadserver/android/library/offline/SASAdCacheManager;

    .line 54
    :cond_1
    :goto_0
    sget-object v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->sCacheManagerInstance:Lcom/smartadserver/android/library/offline/SASAdCacheManager;

    return-object v0

    .line 50
    :cond_2
    sget-object v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->sCacheManagerInstance:Lcom/smartadserver/android/library/offline/SASAdCacheManager;

    invoke-direct {v0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    .line 51
    sget-object v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->sCacheManagerInstance:Lcom/smartadserver/android/library/offline/SASAdCacheManager;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mContextWeakRef:Ljava/lang/ref/WeakReference;

    goto :goto_0
.end method

.method private needToUpdateCacheForPlacement(Lcom/smartadserver/android/library/model/SASAdElement;Lcom/smartadserver/android/library/model/SASAdElement;)Z
    .locals 8
    .param p1, "storedAd"    # Lcom/smartadserver/android/library/model/SASAdElement;
    .param p2, "adToStore"    # Lcom/smartadserver/android/library/model/SASAdElement;

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 324
    const/4 v0, 0x1

    .line 326
    .local v0, "needUpdate":Z
    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 327
    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getInsertionId()I

    move-result v6

    invoke-virtual {p2}, Lcom/smartadserver/android/library/model/SASAdElement;->getInsertionId()I

    move-result v7

    if-ne v6, v7, :cond_2

    move v2, v4

    .line 328
    .local v2, "sameInsertionId":Z
    :goto_0
    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getScriptUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2}, Lcom/smartadserver/android/library/model/SASAdElement;->getScriptUrl()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 329
    .local v3, "sameScriptUrl":Z
    invoke-virtual {p1}, Lcom/smartadserver/android/library/model/SASAdElement;->getExpirationDate()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {p2}, Lcom/smartadserver/android/library/model/SASAdElement;->getExpirationDate()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Date;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 332
    .local v1, "sameExpirationDate":Z
    if-eqz v2, :cond_0

    if-eqz v3, :cond_0

    if-nez v1, :cond_3

    :cond_0
    move v0, v4

    .line 335
    .end local v1    # "sameExpirationDate":Z
    .end local v2    # "sameInsertionId":Z
    .end local v3    # "sameScriptUrl":Z
    :cond_1
    :goto_1
    return v0

    :cond_2
    move v2, v5

    .line 327
    goto :goto_0

    .restart local v1    # "sameExpirationDate":Z
    .restart local v2    # "sameInsertionId":Z
    .restart local v3    # "sameScriptUrl":Z
    :cond_3
    move v0, v5

    .line 332
    goto :goto_1
.end method

.method private readAdElement(Ljava/lang/String;)Lcom/smartadserver/android/library/model/SASAdElement;
    .locals 4
    .param p1, "insertionId"    # Ljava/lang/String;

    .prologue
    .line 275
    invoke-direct {p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "SmartAdServerCache"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "SasAdElement.bin"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/smartadserver/android/library/util/SASFileUtil;->readObjectFromCache(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/smartadserver/android/library/model/SASAdElement;

    return-object v0
.end method

.method private updateAndSaveTables(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 8
    .param p1, "placementKey"    # Ljava/lang/String;
    .param p2, "insertionId"    # Ljava/lang/String;
    .param p3, "newInsertionId"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 280
    const/4 v1, 0x1

    .line 282
    .local v1, "success":Z
    if-eqz p2, :cond_0

    if-ne p2, p3, :cond_0

    .line 287
    :cond_0
    if-ne p2, p3, :cond_1

    if-nez p3, :cond_6

    .line 290
    :cond_1
    const/4 v0, 0x0

    .line 291
    .local v0, "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz p2, :cond_2

    .line 292
    iget-object v4, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->insertionIdToPlacements:Ljava/util/Hashtable;

    invoke-virtual {v4, p2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    check-cast v0, Ljava/util/ArrayList;

    .line 294
    .restart local v0    # "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_2
    if-eqz v0, :cond_3

    .line 295
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 299
    :cond_3
    if-eqz p3, :cond_7

    .line 300
    iget-object v4, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->insertionIdToPlacements:Ljava/util/Hashtable;

    invoke-virtual {v4, p3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    check-cast v0, Ljava/util/ArrayList;

    .line 301
    .restart local v0    # "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-nez v0, :cond_4

    .line 302
    new-instance v0, Ljava/util/ArrayList;

    .end local v0    # "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 303
    .restart local v0    # "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v4, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->insertionIdToPlacements:Ljava/util/Hashtable;

    invoke-virtual {v4, p3, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    :cond_4
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 306
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 308
    :cond_5
    iget-object v4, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->placementToCurrentInsertionID:Ljava/util/Hashtable;

    invoke-virtual {v4, p1, p3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    :goto_0
    if-eqz v1, :cond_8

    invoke-direct {p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->insertionIdToPlacements:Ljava/util/Hashtable;

    const-string v6, "SmartAdServerCache"

    const-string v7, "insertionIdToPlacements.bin"

    invoke-static {v4, v5, v6, v7}, Lcom/smartadserver/android/library/util/SASFileUtil;->writeObjectToCache(Landroid/content/Context;Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    move v1, v2

    .line 316
    :goto_1
    if-eqz v1, :cond_9

    invoke-direct {p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->placementToCurrentInsertionID:Ljava/util/Hashtable;

    const-string v6, "SmartAdServerCache"

    const-string v7, "placementToCurrentInsertionID.bin"

    invoke-static {v4, v5, v6, v7}, Lcom/smartadserver/android/library/util/SASFileUtil;->writeObjectToCache(Landroid/content/Context;Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    move v1, v2

    .line 320
    .end local v0    # "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_6
    :goto_2
    return v1

    .line 310
    .restart local v0    # "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_7
    iget-object v4, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->placementToCurrentInsertionID:Ljava/util/Hashtable;

    invoke-virtual {v4, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_8
    move v1, v3

    .line 315
    goto :goto_1

    :cond_9
    move v1, v3

    .line 316
    goto :goto_2
.end method


# virtual methods
.method public declared-synchronized cleanUpCache(Z)V
    .locals 10
    .param p1, "forceDeleteAll"    # Z

    .prologue
    .line 448
    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "SmartAdServerCache"

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    .line 451
    .local v0, "baseCacheFolder":Ljava/io/File;
    new-instance v2, Lcom/smartadserver/android/library/offline/SASAdCacheManager$1;

    invoke-direct {v2, p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager$1;-><init>(Lcom/smartadserver/android/library/offline/SASAdCacheManager;)V

    .line 456
    .local v2, "folderFilter":Ljava/io/FileFilter;
    invoke-virtual {v0, v2}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v5

    .line 457
    .local v5, "insertionFolders":[Ljava/io/File;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v7, v5

    if-ge v4, v7, :cond_5

    .line 458
    aget-object v7, v5, v4

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 459
    .local v3, "folderName":Ljava/lang/String;
    move v1, p1

    .line 460
    .local v1, "delete":Z
    sget-object v7, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->READY_FOLDER_EXTENSION:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    if-eqz p1, :cond_3

    .line 463
    :cond_0
    iget-object v7, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->insertionIdToPlacements:Ljava/util/Hashtable;

    invoke-virtual {v7, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    .line 464
    .local v6, "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-eqz v7, :cond_1

    if-eqz p1, :cond_2

    .line 466
    :cond_1
    const/4 v1, 0x1

    .line 468
    iget-object v7, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->insertionIdToPlacements:Ljava/util/Hashtable;

    invoke-virtual {v7, v3}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 471
    :cond_2
    if-eqz v1, :cond_3

    .line 472
    aget-object v7, v5, v4

    invoke-static {v7}, Lcom/smartadserver/android/library/util/SASFileUtil;->deleteRecursive(Ljava/io/File;)V

    .line 476
    .end local v6    # "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_3
    if-eqz p1, :cond_4

    .line 477
    iget-object v7, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->placementToCurrentInsertionID:Ljava/util/Hashtable;

    invoke-virtual {v7}, Ljava/util/Hashtable;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 457
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 480
    .end local v1    # "delete":Z
    .end local v3    # "folderName":Ljava/lang/String;
    :cond_5
    monitor-exit p0

    return-void

    .line 448
    .end local v0    # "baseCacheFolder":Ljava/io/File;
    .end local v2    # "folderFilter":Ljava/io/FileFilter;
    .end local v4    # "i":I
    .end local v5    # "insertionFolders":[Ljava/io/File;
    :catchall_0
    move-exception v7

    monitor-exit p0

    throw v7
.end method

.method public getOfflineAd(ILjava/lang/String;ILjava/lang/String;)Lcom/smartadserver/android/library/model/SASAdElement;
    .locals 15
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "target"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/smartadserver/android/library/exception/SASAdCachingException;
        }
    .end annotation

    .prologue
    .line 385
    const/4 v1, 0x0

    .line 386
    .local v1, "cachedAd":Lcom/smartadserver/android/library/model/SASAdElement;
    iget-object v11, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->placementToCurrentInsertionID:Ljava/util/Hashtable;

    invoke-direct/range {p0 .. p4}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->generatePlacementKey(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 387
    .local v5, "insertionId":Ljava/lang/String;
    if-eqz v5, :cond_5

    .line 389
    iget-object v12, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mInsertionsInDownload:Ljava/util/HashSet;

    monitor-enter v12

    .line 392
    :try_start_0
    invoke-direct {p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v11

    const-string v13, "SmartAdServerCache"

    const/4 v14, 0x0

    invoke-virtual {v11, v13, v14}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    .line 394
    .local v0, "baseCacheFolder":Ljava/io/File;
    new-instance v9, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    sget-object v13, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->READY_FOLDER_EXTENSION:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v0, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 395
    .local v9, "readyBaseFolder":Ljava/io/File;
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 399
    .local v3, "finalBaseFolder":Ljava/io/File;
    iget-object v11, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mInsertionsInDownload:Ljava/util/HashSet;

    invoke-virtual {v11, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 400
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_1

    .line 404
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 405
    invoke-static {v3}, Lcom/smartadserver/android/library/util/SASFileUtil;->deleteRecursive(Ljava/io/File;)V

    .line 408
    :cond_0
    invoke-virtual {v9, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v10

    .line 409
    .local v10, "success":Z
    if-nez v10, :cond_1

    .line 410
    new-instance v11, Lcom/smartadserver/android/library/exception/SASAdCachingException;

    const-string v13, "could not rename a folder in cache"

    invoke-direct {v11, v13}, Lcom/smartadserver/android/library/exception/SASAdCachingException;-><init>(Ljava/lang/String;)V

    throw v11

    .line 438
    .end local v0    # "baseCacheFolder":Ljava/io/File;
    .end local v3    # "finalBaseFolder":Ljava/io/File;
    .end local v9    # "readyBaseFolder":Ljava/io/File;
    .end local v10    # "success":Z
    :catchall_0
    move-exception v11

    monitor-exit v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v11

    .line 418
    .restart local v0    # "baseCacheFolder":Ljava/io/File;
    .restart local v3    # "finalBaseFolder":Ljava/io/File;
    .restart local v9    # "readyBaseFolder":Ljava/io/File;
    :cond_1
    :try_start_1
    invoke-direct {p0, v5}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->readAdElement(Ljava/lang/String;)Lcom/smartadserver/android/library/model/SASAdElement;

    move-result-object v1

    .line 419
    if-nez v1, :cond_2

    .line 420
    new-instance v11, Lcom/smartadserver/android/library/exception/SASAdCachingException;

    const-string v13, "could not read SASAdElement from cache"

    invoke-direct {v11, v13}, Lcom/smartadserver/android/library/exception/SASAdCachingException;-><init>(Ljava/lang/String;)V

    throw v11

    .line 425
    :cond_2
    invoke-virtual {v1}, Lcom/smartadserver/android/library/model/SASAdElement;->getExpirationDate()Ljava/util/Date;

    move-result-object v2

    .line 426
    .local v2, "expirationDate":Ljava/util/Date;
    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    .line 427
    .local v6, "now":Ljava/util/Date;
    invoke-virtual {v2, v6}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result v11

    if-gtz v11, :cond_4

    .line 429
    invoke-static {v3}, Lcom/smartadserver/android/library/util/SASFileUtil;->deleteRecursive(Ljava/io/File;)V

    .line 430
    iget-object v11, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->insertionIdToPlacements:Ljava/util/Hashtable;

    invoke-virtual {v11, v5}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    .line 431
    .local v8, "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz v8, :cond_3

    .line 432
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .local v4, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 433
    .local v7, "placement":Ljava/lang/String;
    iget-object v11, p0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->placementToCurrentInsertionID:Ljava/util/Hashtable;

    invoke-virtual {v11, v7}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 436
    .end local v4    # "i$":Ljava/util/Iterator;
    .end local v7    # "placement":Ljava/lang/String;
    :cond_3
    const/4 v1, 0x0

    .line 438
    .end local v8    # "placements":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_4
    monitor-exit v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 441
    .end local v0    # "baseCacheFolder":Ljava/io/File;
    .end local v2    # "expirationDate":Ljava/util/Date;
    .end local v3    # "finalBaseFolder":Ljava/io/File;
    .end local v6    # "now":Ljava/util/Date;
    .end local v9    # "readyBaseFolder":Ljava/io/File;
    :cond_5
    return-object v1
.end method

.method public removeOfflineAd(ILjava/lang/String;ILjava/lang/String;)V
    .locals 6
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "target"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/smartadserver/android/library/exception/SASAdCachingException;
        }
    .end annotation

    .prologue
    .line 104
    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->storeOfflineAd(ILjava/lang/String;ILjava/lang/String;Lcom/smartadserver/android/library/model/SASAdElement;)V

    .line 105
    return-void
.end method

.method public declared-synchronized storeOfflineAd(ILjava/lang/String;ILjava/lang/String;Lcom/smartadserver/android/library/model/SASAdElement;)V
    .locals 30
    .param p1, "siteId"    # I
    .param p2, "pageId"    # Ljava/lang/String;
    .param p3, "formatId"    # I
    .param p4, "target"    # Ljava/lang/String;
    .param p5, "adToStore"    # Lcom/smartadserver/android/library/model/SASAdElement;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/smartadserver/android/library/exception/SASAdCachingException;
        }
    .end annotation

    .prologue
    .line 119
    monitor-enter p0

    const/4 v13, 0x0

    .line 120
    .local v13, "newInsertionId":Ljava/lang/String;
    if-eqz p5, :cond_0

    .line 121
    :try_start_0
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    const-string v27, ""

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {p5 .. p5}, Lcom/smartadserver/android/library/model/SASAdElement;->getInsertionId()I

    move-result v27

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 122
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mInsertionsInDownload:Ljava/util/HashSet;

    move-object/from16 v27, v0

    monitor-enter v27
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 123
    :try_start_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mInsertionsInDownload:Ljava/util/HashSet;

    move-object/from16 v26, v0

    invoke-virtual/range {p5 .. p5}, Lcom/smartadserver/android/library/model/SASAdElement;->getInsertionId()I

    move-result v28

    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    move-object/from16 v0, v26

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 124
    monitor-exit v27
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 127
    :cond_0
    const/16 v26, 0x0

    :try_start_2
    move-object/from16 v0, p0

    move/from16 v1, v26

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->cleanUpCache(Z)V

    .line 129
    const/16 v25, 0x0

    .line 131
    .local v25, "updateTables":Z
    invoke-direct/range {p0 .. p4}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->generatePlacementKey(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 134
    .local v15, "placementKey":Ljava/lang/String;
    const/16 v18, 0x0

    .line 135
    .local v18, "storedAd":Lcom/smartadserver/android/library/model/SASAdElement;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->placementToCurrentInsertionID:Ljava/util/Hashtable;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    invoke-virtual {v0, v15}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 138
    .local v10, "insertionId":Ljava/lang/String;
    if-eqz v10, :cond_4

    .line 139
    move-object/from16 v0, p0

    invoke-direct {v0, v10}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->readAdElement(Ljava/lang/String;)Lcom/smartadserver/android/library/model/SASAdElement;

    move-result-object v18

    .line 140
    if-nez v18, :cond_1

    .line 142
    const-string v26, ".ready"

    move-object/from16 v0, v26

    invoke-virtual {v10, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, p0

    move-object/from16 v1, v26

    invoke-direct {v0, v1}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->readAdElement(Ljava/lang/String;)Lcom/smartadserver/android/library/model/SASAdElement;

    move-result-object v18

    .line 150
    :cond_1
    :goto_0
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p5

    invoke-direct {v0, v1, v2}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->needToUpdateCacheForPlacement(Lcom/smartadserver/android/library/model/SASAdElement;Lcom/smartadserver/android/library/model/SASAdElement;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-result v24

    .line 151
    .local v24, "updateNeeded":Z
    const/16 v21, 0x0

    .line 155
    .local v21, "tempBaseFolder":Ljava/io/File;
    if-eqz v24, :cond_d

    .line 156
    const/16 v25, 0x1

    .line 160
    if-eqz p5, :cond_d

    .line 166
    :try_start_3
    invoke-direct/range {p0 .. p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v26

    const-string v27, "SmartAdServerCache"

    const/16 v28, 0x0

    invoke-virtual/range {v26 .. v28}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v4

    .line 169
    .local v4, "baseCacheFolder":Ljava/io/File;
    invoke-virtual/range {p5 .. p5}, Lcom/smartadserver/android/library/model/SASAdElement;->getBaseUrl()Ljava/lang/String;

    move-result-object v14

    .line 174
    .local v14, "originalCreativeBaseUrl":Ljava/lang/String;
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    const-string v27, "file:"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "/"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    move-object/from16 v0, v26

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "/"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 175
    .local v11, "localBaseUrl":Ljava/lang/String;
    move-object/from16 v0, p5

    invoke-virtual {v0, v11}, Lcom/smartadserver/android/library/model/SASAdElement;->setBaseUrl(Ljava/lang/String;)V

    .line 179
    invoke-virtual/range {p5 .. p5}, Lcom/smartadserver/android/library/model/SASAdElement;->getHtmlContents()Ljava/lang/String;

    move-result-object v8

    .line 180
    .local v8, "htmlContents":Ljava/lang/String;
    if-nez v8, :cond_5

    .line 181
    new-instance v26, Lcom/smartadserver/android/library/exception/SASAdCachingException;

    new-instance v27, Ljava/lang/StringBuilder;

    invoke-direct/range {v27 .. v27}, Ljava/lang/StringBuilder;-><init>()V

    const-string v28, "Can not get html contents from script URL: "

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {p5 .. p5}, Lcom/smartadserver/android/library/model/SASAdElement;->getScriptUrl()Ljava/lang/String;

    move-result-object v28

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Lcom/smartadserver/android/library/exception/SASAdCachingException;-><init>(Ljava/lang/String;)V

    throw v26
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 259
    .end local v4    # "baseCacheFolder":Ljava/io/File;
    .end local v8    # "htmlContents":Ljava/lang/String;
    .end local v11    # "localBaseUrl":Ljava/lang/String;
    .end local v14    # "originalCreativeBaseUrl":Ljava/lang/String;
    :catchall_0
    move-exception v26

    :goto_1
    if-eqz v21, :cond_2

    :try_start_4
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->exists()Z

    move-result v27

    if-eqz v27, :cond_2

    .line 260
    invoke-static/range {v21 .. v21}, Lcom/smartadserver/android/library/util/SASFileUtil;->deleteRecursive(Ljava/io/File;)V

    .line 263
    :cond_2
    if-eqz p5, :cond_3

    .line 264
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mInsertionsInDownload:Ljava/util/HashSet;

    move-object/from16 v27, v0

    monitor-enter v27
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 265
    :try_start_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mInsertionsInDownload:Ljava/util/HashSet;

    move-object/from16 v28, v0

    invoke-virtual/range {p5 .. p5}, Lcom/smartadserver/android/library/model/SASAdElement;->getInsertionId()I

    move-result v29

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    invoke-virtual/range {v28 .. v29}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 266
    monitor-exit v27
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :cond_3
    :try_start_6
    throw v26
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 119
    .end local v10    # "insertionId":Ljava/lang/String;
    .end local v15    # "placementKey":Ljava/lang/String;
    .end local v18    # "storedAd":Lcom/smartadserver/android/library/model/SASAdElement;
    .end local v21    # "tempBaseFolder":Ljava/io/File;
    .end local v24    # "updateNeeded":Z
    .end local v25    # "updateTables":Z
    :catchall_1
    move-exception v26

    monitor-exit p0

    throw v26

    .line 124
    :catchall_2
    move-exception v26

    :try_start_7
    monitor-exit v27
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    throw v26

    .line 144
    .restart local v10    # "insertionId":Ljava/lang/String;
    .restart local v15    # "placementKey":Ljava/lang/String;
    .restart local v18    # "storedAd":Lcom/smartadserver/android/library/model/SASAdElement;
    .restart local v25    # "updateTables":Z
    :cond_4
    if-eqz p5, :cond_1

    .line 146
    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->readAdElement(Ljava/lang/String;)Lcom/smartadserver/android/library/model/SASAdElement;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    move-result-object v18

    .line 147
    const/16 v25, 0x1

    goto/16 :goto_0

    .line 184
    .restart local v4    # "baseCacheFolder":Ljava/io/File;
    .restart local v8    # "htmlContents":Ljava/lang/String;
    .restart local v11    # "localBaseUrl":Ljava/lang/String;
    .restart local v14    # "originalCreativeBaseUrl":Ljava/lang/String;
    .restart local v21    # "tempBaseFolder":Ljava/io/File;
    .restart local v24    # "updateNeeded":Z
    :cond_5
    :try_start_9
    invoke-static {v8}, Lcom/smartadserver/android/library/offline/SASCacheManifestUtil;->getCacheManifestRelativeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 185
    .local v12, "manifestRelativeUrl":Ljava/lang/String;
    if-nez v12, :cond_6

    .line 186
    new-instance v26, Lcom/smartadserver/android/library/exception/SASAdCachingException;

    new-instance v27, Ljava/lang/StringBuilder;

    invoke-direct/range {v27 .. v27}, Ljava/lang/StringBuilder;-><init>()V

    const-string v28, "Can not determine cache manifest filename from html contents from script URL: "

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {p5 .. p5}, Lcom/smartadserver/android/library/model/SASAdElement;->getScriptUrl()Ljava/lang/String;

    move-result-object v28

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Lcom/smartadserver/android/library/exception/SASAdCachingException;-><init>(Ljava/lang/String;)V

    throw v26

    .line 191
    :cond_6
    invoke-static {v8}, Lcom/smartadserver/android/library/offline/SASCacheManifestUtil;->removeCacheManifestReference(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 192
    .local v19, "strippedHtml":Ljava/lang/String;
    move-object/from16 v0, p5

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/smartadserver/android/library/model/SASAdElement;->setHtmlContents(Ljava/lang/String;)V

    .line 195
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v26

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    move-object/from16 v0, v26

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    invoke-static/range {v26 .. v26}, Lcom/smartadserver/android/library/offline/SASCacheManifestUtil;->getResourceRelativeUrlsFromManifest(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v17

    .line 199
    .local v17, "relativeFileUrls":[Ljava/lang/String;
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v26

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    sget-object v27, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->TEMP_FOLDER_EXTENSION:Ljava/lang/String;

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "/"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 200
    .local v23, "tempFolderPath":Ljava/lang/String;
    new-instance v22, Ljava/io/File;

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 201
    .end local v21    # "tempBaseFolder":Ljava/io/File;
    .local v22, "tempBaseFolder":Ljava/io/File;
    const/16 v20, 0x1

    .line 202
    .local v20, "success":Z
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_2
    :try_start_a
    move-object/from16 v0, v17

    array-length v0, v0

    move/from16 v26, v0

    move/from16 v0, v26

    if-ge v9, v0, :cond_8

    .line 203
    const/4 v7, 0x0

    .line 205
    .local v7, "encodedFilename":Ljava/lang/String;
    aget-object v26, v17, v9

    const-string v27, " "

    const-string v28, "%20F"

    invoke-virtual/range {v26 .. v28}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 206
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v26

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    move-object/from16 v0, v26

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    new-instance v27, Ljava/lang/StringBuilder;

    invoke-direct/range {v27 .. v27}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v27

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    aget-object v28, v17, v9

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    move-object/from16 v0, p0

    move-object/from16 v1, v26

    move-object/from16 v2, v27

    invoke-direct {v0, v1, v2}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->downloadFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v20

    .line 210
    if-nez v20, :cond_7

    .line 211
    new-instance v26, Lcom/smartadserver/android/library/exception/SASAdCachingException;

    new-instance v27, Ljava/lang/StringBuilder;

    invoke-direct/range {v27 .. v27}, Ljava/lang/StringBuilder;-><init>()V

    const-string v28, "Can not download file: "

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    move-object/from16 v0, v27

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    aget-object v28, v17, v9

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Lcom/smartadserver/android/library/exception/SASAdCachingException;-><init>(Ljava/lang/String;)V

    throw v26

    .line 259
    .end local v7    # "encodedFilename":Ljava/lang/String;
    :catchall_3
    move-exception v26

    move-object/from16 v21, v22

    .end local v22    # "tempBaseFolder":Ljava/io/File;
    .restart local v21    # "tempBaseFolder":Ljava/io/File;
    goto/16 :goto_1

    .line 202
    .end local v21    # "tempBaseFolder":Ljava/io/File;
    .restart local v7    # "encodedFilename":Ljava/lang/String;
    .restart local v22    # "tempBaseFolder":Ljava/io/File;
    :cond_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 216
    .end local v7    # "encodedFilename":Ljava/lang/String;
    :cond_8
    const-string v26, "\"mraid.js\""

    move-object/from16 v0, v19

    move-object/from16 v1, v26

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v26

    if-eqz v26, :cond_9

    .line 217
    sget-object v6, Lcom/smartadserver/android/library/controller/mraid/SASMRAIDController;->MRAID_BRIDGE_URL:Ljava/lang/String;

    .line 218
    .local v6, "bridgeURLString":Ljava/lang/String;
    const-string v26, "/"

    move-object/from16 v0, v26

    invoke-virtual {v6, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v26

    add-int/lit8 v26, v26, 0x1

    move/from16 v0, v26

    invoke-virtual {v6, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 220
    .local v5, "bridgeFilename":Ljava/lang/String;
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v26

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    move-object/from16 v0, v26

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, p0

    move-object/from16 v1, v26

    invoke-direct {v0, v6, v1}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->downloadFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v20

    .line 221
    if-nez v20, :cond_9

    .line 222
    new-instance v26, Lcom/smartadserver/android/library/exception/SASAdCachingException;

    new-instance v27, Ljava/lang/StringBuilder;

    invoke-direct/range {v27 .. v27}, Ljava/lang/StringBuilder;-><init>()V

    const-string v28, "Can not download mraid bridge at: "

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    move-object/from16 v0, v27

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Lcom/smartadserver/android/library/exception/SASAdCachingException;-><init>(Ljava/lang/String;)V

    throw v26

    .line 228
    .end local v5    # "bridgeFilename":Ljava/lang/String;
    .end local v6    # "bridgeURLString":Ljava/lang/String;
    :cond_9
    invoke-direct/range {p0 .. p0}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->getContext()Landroid/content/Context;

    move-result-object v26

    const-string v27, "SmartAdServerCache"

    new-instance v28, Ljava/lang/StringBuilder;

    invoke-direct/range {v28 .. v28}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v28

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v28

    const-string v29, "SasAdElement.bin"

    invoke-virtual/range {v28 .. v29}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v28

    invoke-virtual/range {v28 .. v28}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v28

    move-object/from16 v0, v26

    move-object/from16 v1, p5

    move-object/from16 v2, v27

    move-object/from16 v3, v28

    invoke-static {v0, v1, v2, v3}, Lcom/smartadserver/android/library/util/SASFileUtil;->writeObjectToCache(Landroid/content/Context;Ljava/io/Serializable;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v20

    .line 229
    if-nez v20, :cond_a

    .line 230
    new-instance v26, Lcom/smartadserver/android/library/exception/SASAdCachingException;

    const-string v27, "Can not write ad element in cache"

    invoke-direct/range {v26 .. v27}, Lcom/smartadserver/android/library/exception/SASAdCachingException;-><init>(Ljava/lang/String;)V

    throw v26

    .line 234
    :cond_a
    new-instance v16, Ljava/io/File;

    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v26

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    sget-object v27, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->READY_FOLDER_EXTENSION:Ljava/lang/String;

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, v16

    move-object/from16 v1, v26

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 237
    .local v16, "readyBaseFolder":Ljava/io/File;
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->exists()Z

    move-result v26

    if-eqz v26, :cond_b

    .line 238
    invoke-static/range {v16 .. v16}, Lcom/smartadserver/android/library/util/SASFileUtil;->deleteRecursive(Ljava/io/File;)V

    .line 241
    :cond_b
    move-object/from16 v0, v22

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v20

    .line 242
    if-nez v20, :cond_c

    .line 243
    new-instance v26, Lcom/smartadserver/android/library/exception/SASAdCachingException;

    const-string v27, "Can not rename temporary insertion folder in cache"

    invoke-direct/range {v26 .. v27}, Lcom/smartadserver/android/library/exception/SASAdCachingException;-><init>(Ljava/lang/String;)V

    throw v26
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :cond_c
    move-object/from16 v21, v22

    .line 249
    .end local v4    # "baseCacheFolder":Ljava/io/File;
    .end local v8    # "htmlContents":Ljava/lang/String;
    .end local v9    # "i":I
    .end local v11    # "localBaseUrl":Ljava/lang/String;
    .end local v12    # "manifestRelativeUrl":Ljava/lang/String;
    .end local v14    # "originalCreativeBaseUrl":Ljava/lang/String;
    .end local v16    # "readyBaseFolder":Ljava/io/File;
    .end local v17    # "relativeFileUrls":[Ljava/lang/String;
    .end local v19    # "strippedHtml":Ljava/lang/String;
    .end local v20    # "success":Z
    .end local v22    # "tempBaseFolder":Ljava/io/File;
    .end local v23    # "tempFolderPath":Ljava/lang/String;
    .restart local v21    # "tempBaseFolder":Ljava/io/File;
    :cond_d
    if-eqz v25, :cond_e

    .line 251
    :try_start_b
    move-object/from16 v0, p0

    invoke-direct {v0, v15, v10, v13}, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->updateAndSaveTables(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v20

    .line 252
    .restart local v20    # "success":Z
    if-nez v20, :cond_e

    .line 253
    new-instance v26, Lcom/smartadserver/android/library/exception/SASAdCachingException;

    const-string v27, "Can not save insertion tables in cache"

    invoke-direct/range {v26 .. v27}, Lcom/smartadserver/android/library/exception/SASAdCachingException;-><init>(Ljava/lang/String;)V

    throw v26
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 259
    .end local v20    # "success":Z
    :cond_e
    if-eqz v21, :cond_f

    :try_start_c
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->exists()Z

    move-result v26

    if-eqz v26, :cond_f

    .line 260
    invoke-static/range {v21 .. v21}, Lcom/smartadserver/android/library/util/SASFileUtil;->deleteRecursive(Ljava/io/File;)V

    .line 263
    :cond_f
    if-eqz p5, :cond_10

    .line 264
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mInsertionsInDownload:Ljava/util/HashSet;

    move-object/from16 v27, v0

    monitor-enter v27
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 265
    :try_start_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/smartadserver/android/library/offline/SASAdCacheManager;->mInsertionsInDownload:Ljava/util/HashSet;

    move-object/from16 v26, v0

    invoke-virtual/range {p5 .. p5}, Lcom/smartadserver/android/library/model/SASAdElement;->getInsertionId()I

    move-result v28

    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    move-object/from16 v0, v26

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 266
    monitor-exit v27
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 271
    :cond_10
    monitor-exit p0

    return-void

    .line 266
    :catchall_4
    move-exception v26

    :try_start_e
    monitor-exit v27
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :try_start_f
    throw v26
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    :catchall_5
    move-exception v26

    :try_start_10
    monitor-exit v27
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    :try_start_11
    throw v26
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_1
.end method
