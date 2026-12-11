.class public Lengine/tools/MyViewId;
.super Ljava/lang/Object;
.source "MyViewId.java"


# instance fields
.field private globalJsonKey:Ljava/lang/String;

.field private id:Ljava/lang/Integer;

.field private idErrorImage:Ljava/lang/Integer;

.field private idImage:Ljava/lang/Integer;

.field private imagename:Ljava/lang/String;

.field private myAdapterId:Lengine/tools/MyAdapterId;

.field private sizeImage:Ljava/lang/Integer;

.field private typ:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .locals 1
    .param p1, "typ"    # Ljava/lang/Integer;
    .param p2, "id"    # Ljava/lang/Integer;
    .param p3, "globalJsonKey"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object v0, p0, Lengine/tools/MyViewId;->typ:Ljava/lang/Integer;

    .line 5
    iput-object v0, p0, Lengine/tools/MyViewId;->id:Ljava/lang/Integer;

    .line 6
    iput-object v0, p0, Lengine/tools/MyViewId;->myAdapterId:Lengine/tools/MyAdapterId;

    .line 7
    iput-object v0, p0, Lengine/tools/MyViewId;->globalJsonKey:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lengine/tools/MyViewId;->sizeImage:Ljava/lang/Integer;

    .line 9
    iput-object v0, p0, Lengine/tools/MyViewId;->idImage:Ljava/lang/Integer;

    .line 10
    iput-object v0, p0, Lengine/tools/MyViewId;->idErrorImage:Ljava/lang/Integer;

    .line 11
    iput-object v0, p0, Lengine/tools/MyViewId;->imagename:Ljava/lang/String;

    .line 23
    invoke-virtual {p0, p1}, Lengine/tools/MyViewId;->setTyp(Ljava/lang/Integer;)V

    .line 24
    invoke-virtual {p0, p2}, Lengine/tools/MyViewId;->setId(Ljava/lang/Integer;)V

    .line 25
    invoke-virtual {p0, p3}, Lengine/tools/MyViewId;->setGlobalJsonKey(Ljava/lang/String;)V

    .line 26
    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lengine/tools/MyAdapterId;)V
    .locals 1
    .param p1, "typ"    # Ljava/lang/Integer;
    .param p2, "id"    # Ljava/lang/Integer;
    .param p3, "globalJsonKey"    # Ljava/lang/String;
    .param p4, "myAdapterId"    # Lengine/tools/MyAdapterId;

    .prologue
    const/4 v0, 0x0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object v0, p0, Lengine/tools/MyViewId;->typ:Ljava/lang/Integer;

    .line 5
    iput-object v0, p0, Lengine/tools/MyViewId;->id:Ljava/lang/Integer;

    .line 6
    iput-object v0, p0, Lengine/tools/MyViewId;->myAdapterId:Lengine/tools/MyAdapterId;

    .line 7
    iput-object v0, p0, Lengine/tools/MyViewId;->globalJsonKey:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lengine/tools/MyViewId;->sizeImage:Ljava/lang/Integer;

    .line 9
    iput-object v0, p0, Lengine/tools/MyViewId;->idImage:Ljava/lang/Integer;

    .line 10
    iput-object v0, p0, Lengine/tools/MyViewId;->idErrorImage:Ljava/lang/Integer;

    .line 11
    iput-object v0, p0, Lengine/tools/MyViewId;->imagename:Ljava/lang/String;

    .line 29
    invoke-virtual {p0, p1}, Lengine/tools/MyViewId;->setTyp(Ljava/lang/Integer;)V

    .line 30
    invoke-virtual {p0, p2}, Lengine/tools/MyViewId;->setId(Ljava/lang/Integer;)V

    .line 31
    invoke-virtual {p0, p4}, Lengine/tools/MyViewId;->setMyAdapterId(Lengine/tools/MyAdapterId;)V

    .line 32
    invoke-virtual {p0, p3}, Lengine/tools/MyViewId;->setGlobalJsonKey(Ljava/lang/String;)V

    .line 33
    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lengine/tools/MyAdapterId;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 1
    .param p1, "typ"    # Ljava/lang/Integer;
    .param p2, "id"    # Ljava/lang/Integer;
    .param p3, "globalJsonKey"    # Ljava/lang/String;
    .param p4, "myAdapterId"    # Lengine/tools/MyAdapterId;
    .param p5, "sizeImage"    # Ljava/lang/Integer;
    .param p6, "idImage"    # Ljava/lang/Integer;
    .param p7, "idErrorImage"    # Ljava/lang/Integer;

    .prologue
    const/4 v0, 0x0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object v0, p0, Lengine/tools/MyViewId;->typ:Ljava/lang/Integer;

    .line 5
    iput-object v0, p0, Lengine/tools/MyViewId;->id:Ljava/lang/Integer;

    .line 6
    iput-object v0, p0, Lengine/tools/MyViewId;->myAdapterId:Lengine/tools/MyAdapterId;

    .line 7
    iput-object v0, p0, Lengine/tools/MyViewId;->globalJsonKey:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lengine/tools/MyViewId;->sizeImage:Ljava/lang/Integer;

    .line 9
    iput-object v0, p0, Lengine/tools/MyViewId;->idImage:Ljava/lang/Integer;

    .line 10
    iput-object v0, p0, Lengine/tools/MyViewId;->idErrorImage:Ljava/lang/Integer;

    .line 11
    iput-object v0, p0, Lengine/tools/MyViewId;->imagename:Ljava/lang/String;

    .line 36
    invoke-virtual {p0, p1}, Lengine/tools/MyViewId;->setTyp(Ljava/lang/Integer;)V

    .line 37
    invoke-virtual {p0, p2}, Lengine/tools/MyViewId;->setId(Ljava/lang/Integer;)V

    .line 38
    invoke-virtual {p0, p4}, Lengine/tools/MyViewId;->setMyAdapterId(Lengine/tools/MyAdapterId;)V

    .line 39
    invoke-virtual {p0, p3}, Lengine/tools/MyViewId;->setGlobalJsonKey(Ljava/lang/String;)V

    .line 40
    invoke-virtual {p0, p5}, Lengine/tools/MyViewId;->setSizeImage(Ljava/lang/Integer;)V

    .line 41
    invoke-virtual {p0, p6}, Lengine/tools/MyViewId;->setIdImage(Ljava/lang/Integer;)V

    .line 42
    invoke-virtual {p0, p7}, Lengine/tools/MyViewId;->setIdErrorImage(Ljava/lang/Integer;)V

    .line 43
    return-void
.end method


# virtual methods
.method public getGlobalJsonKey()Ljava/lang/String;
    .locals 1

    .prologue
    .line 74
    iget-object v0, p0, Lengine/tools/MyViewId;->globalJsonKey:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lengine/tools/MyViewId;->id:Ljava/lang/Integer;

    return-object v0
.end method

.method public getIdErrorImage()Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 98
    iget-object v0, p0, Lengine/tools/MyViewId;->idErrorImage:Ljava/lang/Integer;

    return-object v0
.end method

.method public getIdImage()Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 90
    iget-object v0, p0, Lengine/tools/MyViewId;->idImage:Ljava/lang/Integer;

    return-object v0
.end method

.method public getImagename()Ljava/lang/String;
    .locals 1

    .prologue
    .line 15
    iget-object v0, p0, Lengine/tools/MyViewId;->imagename:Ljava/lang/String;

    return-object v0
.end method

.method public getMyAdapterId()Lengine/tools/MyAdapterId;
    .locals 1

    .prologue
    .line 66
    iget-object v0, p0, Lengine/tools/MyViewId;->myAdapterId:Lengine/tools/MyAdapterId;

    return-object v0
.end method

.method public getSizeImage()Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 82
    iget-object v0, p0, Lengine/tools/MyViewId;->sizeImage:Ljava/lang/Integer;

    return-object v0
.end method

.method public getTyp()Ljava/lang/Integer;
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lengine/tools/MyViewId;->typ:Ljava/lang/Integer;

    return-object v0
.end method

.method public setGlobalJsonKey(Ljava/lang/String;)V
    .locals 0
    .param p1, "globalJsonKey"    # Ljava/lang/String;

    .prologue
    .line 70
    iput-object p1, p0, Lengine/tools/MyViewId;->globalJsonKey:Ljava/lang/String;

    .line 71
    return-void
.end method

.method public setId(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "id"    # Ljava/lang/Integer;

    .prologue
    .line 54
    iput-object p1, p0, Lengine/tools/MyViewId;->id:Ljava/lang/Integer;

    .line 55
    return-void
.end method

.method public setIdErrorImage(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "idErrorImage"    # Ljava/lang/Integer;

    .prologue
    .line 94
    iput-object p1, p0, Lengine/tools/MyViewId;->idErrorImage:Ljava/lang/Integer;

    .line 95
    return-void
.end method

.method public setIdImage(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "idImage"    # Ljava/lang/Integer;

    .prologue
    .line 86
    iput-object p1, p0, Lengine/tools/MyViewId;->idImage:Ljava/lang/Integer;

    .line 87
    return-void
.end method

.method public setImagename(Ljava/lang/String;)V
    .locals 0
    .param p1, "imagename"    # Ljava/lang/String;

    .prologue
    .line 19
    iput-object p1, p0, Lengine/tools/MyViewId;->imagename:Ljava/lang/String;

    .line 20
    return-void
.end method

.method public setMyAdapterId(Lengine/tools/MyAdapterId;)V
    .locals 0
    .param p1, "myAdapterId"    # Lengine/tools/MyAdapterId;

    .prologue
    .line 62
    iput-object p1, p0, Lengine/tools/MyViewId;->myAdapterId:Lengine/tools/MyAdapterId;

    .line 63
    return-void
.end method

.method public setSizeImage(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "sizeImage"    # Ljava/lang/Integer;

    .prologue
    .line 78
    iput-object p1, p0, Lengine/tools/MyViewId;->sizeImage:Ljava/lang/Integer;

    .line 79
    return-void
.end method

.method public setTyp(Ljava/lang/Integer;)V
    .locals 0
    .param p1, "typ"    # Ljava/lang/Integer;

    .prologue
    .line 46
    iput-object p1, p0, Lengine/tools/MyViewId;->typ:Ljava/lang/Integer;

    .line 47
    return-void
.end method
