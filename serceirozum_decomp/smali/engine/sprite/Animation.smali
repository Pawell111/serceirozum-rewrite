.class public Lengine/sprite/Animation;
.super Ljava/lang/Object;
.source "Animation.java"


# instance fields
.field private actualFrame:I

.field private arrayAnim:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private freq:I

.field private time:J


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;I)V
    .locals 2
    .param p2, "freq"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 11
    .local p1, "arrayAnim":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lengine/sprite/Animation;->time:J

    .line 12
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/Animation;->actualFrame:I

    .line 13
    iput-object p1, p0, Lengine/sprite/Animation;->arrayAnim:Ljava/util/ArrayList;

    .line 14
    iput p2, p0, Lengine/sprite/Animation;->freq:I

    .line 15
    return-void
.end method


# virtual methods
.method public getActulaFrame()I
    .locals 1

    .prologue
    .line 99
    iget v0, p0, Lengine/sprite/Animation;->actualFrame:I

    return v0
.end method

.method public getArraAnim()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .prologue
    .line 95
    iget-object v0, p0, Lengine/sprite/Animation;->arrayAnim:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getBackId(IZ)I
    .locals 6
    .param p1, "elapsedTime"    # I
    .param p2, "end"    # Z

    .prologue
    .line 60
    iget-wide v2, p0, Lengine/sprite/Animation;->time:J

    int-to-long v4, p1

    add-long/2addr v2, v4

    iget v1, p0, Lengine/sprite/Animation;->freq:I

    int-to-long v4, v1

    cmp-long v1, v2, v4

    if-ltz v1, :cond_2

    .line 61
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lengine/sprite/Animation;->time:J

    .line 62
    iget v1, p0, Lengine/sprite/Animation;->actualFrame:I

    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_1

    .line 63
    iget v1, p0, Lengine/sprite/Animation;->actualFrame:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lengine/sprite/Animation;->actualFrame:I

    .line 72
    :cond_0
    :goto_0
    iget-object v1, p0, Lengine/sprite/Animation;->arrayAnim:Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/Animation;->actualFrame:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 75
    .local v0, "result":I
    return v0

    .line 64
    .end local v0    # "result":I
    :cond_1
    if-nez p2, :cond_0

    .line 67
    iget-object v1, p0, Lengine/sprite/Animation;->arrayAnim:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lengine/sprite/Animation;->actualFrame:I

    goto :goto_0

    .line 70
    :cond_2
    iget-wide v2, p0, Lengine/sprite/Animation;->time:J

    int-to-long v4, p1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lengine/sprite/Animation;->time:J

    goto :goto_0
.end method

.method public getFrame(I)I
    .locals 1
    .param p1, "id"    # I

    .prologue
    .line 79
    iget-object v0, p0, Lengine/sprite/Animation;->arrayAnim:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getNextId(IZ)I
    .locals 6
    .param p1, "elapsedTime"    # I
    .param p2, "end"    # Z

    .prologue
    .line 19
    iget-wide v2, p0, Lengine/sprite/Animation;->time:J

    int-to-long v4, p1

    add-long/2addr v2, v4

    iget v1, p0, Lengine/sprite/Animation;->freq:I

    int-to-long v4, v1

    cmp-long v1, v2, v4

    if-ltz v1, :cond_2

    .line 20
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lengine/sprite/Animation;->time:J

    .line 21
    iget v1, p0, Lengine/sprite/Animation;->actualFrame:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lengine/sprite/Animation;->arrayAnim:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 22
    iget v1, p0, Lengine/sprite/Animation;->actualFrame:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lengine/sprite/Animation;->actualFrame:I

    .line 31
    :cond_0
    :goto_0
    iget-object v1, p0, Lengine/sprite/Animation;->arrayAnim:Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/Animation;->actualFrame:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 34
    .local v0, "result":I
    return v0

    .line 23
    .end local v0    # "result":I
    :cond_1
    if-nez p2, :cond_0

    .line 26
    const/4 v1, 0x0

    iput v1, p0, Lengine/sprite/Animation;->actualFrame:I

    goto :goto_0

    .line 29
    :cond_2
    iget-wide v2, p0, Lengine/sprite/Animation;->time:J

    int-to-long v4, p1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lengine/sprite/Animation;->time:J

    goto :goto_0
.end method

.method public getNextId(IZII)I
    .locals 6
    .param p1, "elapsedTime"    # I
    .param p2, "end"    # Z
    .param p3, "od"    # I
    .param p4, "doo"    # I

    .prologue
    .line 39
    iget-wide v2, p0, Lengine/sprite/Animation;->time:J

    int-to-long v4, p1

    add-long/2addr v2, v4

    iget v1, p0, Lengine/sprite/Animation;->freq:I

    int-to-long v4, v1

    cmp-long v1, v2, v4

    if-ltz v1, :cond_2

    .line 40
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lengine/sprite/Animation;->time:J

    .line 41
    iget v1, p0, Lengine/sprite/Animation;->actualFrame:I

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v1, p3

    if-ge v1, p4, :cond_1

    .line 42
    iget v1, p0, Lengine/sprite/Animation;->actualFrame:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lengine/sprite/Animation;->actualFrame:I

    .line 52
    :cond_0
    :goto_0
    iget-object v1, p0, Lengine/sprite/Animation;->arrayAnim:Ljava/util/ArrayList;

    iget v2, p0, Lengine/sprite/Animation;->actualFrame:I

    add-int/2addr v2, p3

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 55
    .local v0, "result":I
    return v0

    .line 43
    .end local v0    # "result":I
    :cond_1
    if-nez p2, :cond_0

    .line 46
    const/4 v1, 0x0

    iput v1, p0, Lengine/sprite/Animation;->actualFrame:I

    goto :goto_0

    .line 50
    :cond_2
    iget-wide v2, p0, Lengine/sprite/Animation;->time:J

    int-to-long v4, p1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lengine/sprite/Animation;->time:J

    goto :goto_0
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 83
    const/4 v0, 0x0

    iput v0, p0, Lengine/sprite/Animation;->actualFrame:I

    .line 84
    return-void
.end method

.method public resetBack()V
    .locals 1

    .prologue
    .line 87
    iget-object v0, p0, Lengine/sprite/Animation;->arrayAnim:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p0, Lengine/sprite/Animation;->actualFrame:I

    .line 88
    return-void
.end method

.method public resetBackMinus()V
    .locals 1

    .prologue
    .line 91
    iget-object v0, p0, Lengine/sprite/Animation;->arrayAnim:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lengine/sprite/Animation;->actualFrame:I

    .line 92
    return-void
.end method

.method public setFreq(I)V
    .locals 0
    .param p1, "i"    # I

    .prologue
    .line 103
    iput p1, p0, Lengine/sprite/Animation;->freq:I

    .line 104
    return-void
.end method
