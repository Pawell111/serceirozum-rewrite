.class public Lengine/tools/DataStatic;
.super Ljava/lang/Object;
.source "DataStatic.java"


# static fields
.field public static final AUDIO_VIEW:I = 0xf

.field public static final BUTTON_VIEW:I = 0x10

.field public static final CAMERA_PIC_REQUEST:I = 0xc8

.field public static final DIALOG_LIST:I = 0xc

.field public static final EMAIL_VIEW:I = 0x16

.field public static final GALLERY_PIC_REQUEST:I = 0xc9

.field public static final ID_IMAGE_NOT_FOUND:I = 0x7f020000

.field public static final IMAGE_IN_LIST:I = 0x4

.field public static final IMAGE_VIEW:I = 0x1

.field public static final LINK_VIEW:I = 0x15

.field public static final LIST_VIEW:I = 0x2

.field public static final LOGIN_ACTIVITY:I = 0x9

.field public static final METRONOME_VIEW:I = 0x14

.field public static final NEW_ACTIVITY:I = 0x8

.field public static final NEXT_VIEW:I = 0x11

.field public static final NOTHING_EVENT:I = 0xa

.field public static final NUMBER_VIEW:I = 0x12

.field public static final SIZE_MEDIUM:Ljava/lang/String; = "medium"

.field public static final SIZE_MEDIUM_VAL:I = 0x2b

.field public static final SIZE_SMALL:Ljava/lang/String; = "small"

.field public static final SIZE_SMALL_VAL:I = 0x1d

.field public static SIZE_VIEW:Ljava/lang/String; = null

.field public static SIZE_VIEW_VAL:I = 0x0

.field public static final SIZE_VSMALL:Ljava/lang/String; = "vsmall"

.field public static final SIZE_VSMALL_VAL:I = 0x16

.field public static final SOMETHING_EVENT:I = 0xb

.field public static final SOMETHING_EVENT_2:I = 0x13

.field public static final SPRITE_POSITION_AFTER_PLAYERS:I = 0x3

.field public static final STRING_TAB:I = 0xd

.field public static final TEXT_VIEW:I = 0x0

.field public static final VIDEO_VIEW:I = 0xe

.field public static final VIEWS:I = 0x7

.field public static dialog:Z = false

.field public static distance:Ljava/lang/Integer; = null

.field public static image:Landroid/graphics/Bitmap; = null

.field public static lat:Ljava/lang/Double; = null

.field public static final licensjajson:Ljava/lang/String; = "licencjajca"

.field public static lng:Ljava/lang/Double; = null

.field public static musicId:I = 0x0

.field public static sesionKey:Ljava/lang/String; = null

.field public static final videokatalog:Ljava/lang/String; = "ppdata"

.field public static zoom:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 51
    sput-object v1, Lengine/tools/DataStatic;->sesionKey:Ljava/lang/String;

    .line 52
    const/16 v0, 0x14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/tools/DataStatic;->distance:Ljava/lang/Integer;

    .line 53
    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lengine/tools/DataStatic;->zoom:Ljava/lang/Integer;

    .line 54
    sput-object v1, Lengine/tools/DataStatic;->lng:Ljava/lang/Double;

    sput-object v1, Lengine/tools/DataStatic;->lat:Ljava/lang/Double;

    .line 55
    sput-object v1, Lengine/tools/DataStatic;->image:Landroid/graphics/Bitmap;

    .line 57
    const v0, 0x7f040001

    sput v0, Lengine/tools/DataStatic;->musicId:I

    .line 59
    const/16 v0, 0x1d

    sput v0, Lengine/tools/DataStatic;->SIZE_VIEW_VAL:I

    .line 60
    sput-object v1, Lengine/tools/DataStatic;->SIZE_VIEW:Ljava/lang/String;

    .line 69
    const/4 v0, 0x1

    sput-boolean v0, Lengine/tools/DataStatic;->dialog:Z

    .line 71
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static LoadFile(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .locals 11
    .param p0, "fileName"    # Ljava/lang/String;
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 102
    const/4 v4, 0x0

    .line 103
    .local v4, "is":Ljava/io/InputStream;
    const/4 v0, 0x0

    .line 106
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v9

    invoke-virtual {v9, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 108
    const/4 v8, 0x1

    .line 109
    .local v8, "start":Z
    const/4 v6, 0x0

    .line 110
    .local v6, "offset":I
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .local v1, "baos":Ljava/io/ByteArrayOutputStream;
    const/16 v9, 0x400

    :try_start_1
    new-array v2, v9, [B

    .line 113
    .local v2, "buffer":[B
    :goto_0
    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    .local v5, "n":I
    const/4 v9, -0x1

    if-ne v5, v9, :cond_0

    .line 121
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 132
    const/4 v7, 0x0

    .line 133
    .local v7, "result":Ljava/lang/String;
    const-string v9, "UTF8"

    invoke-virtual {v1, v9}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 134
    return-object v7

    .line 115
    .end local v7    # "result":Ljava/lang/String;
    :cond_0
    if-eqz v8, :cond_1

    const/4 v9, 0x0

    :try_start_2
    aget-byte v9, v2, v9

    const/16 v10, -0x11

    if-ne v9, v10, :cond_1

    const/4 v9, 0x1

    aget-byte v9, v2, v9

    const/16 v10, -0x45

    if-ne v9, v10, :cond_1

    const/4 v9, 0x2

    aget-byte v9, v2, v9

    const/16 v10, -0x41

    if-ne v9, v10, :cond_1

    .line 116
    const/4 v6, 0x3

    .line 117
    :cond_1
    sub-int v9, v5, v6

    invoke-virtual {v1, v2, v6, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 118
    const/4 v8, 0x0

    .line 119
    const/4 v6, 0x0

    goto :goto_0

    .line 124
    .end local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "buffer":[B
    .end local v5    # "n":I
    .end local v6    # "offset":I
    .end local v8    # "start":Z
    .restart local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    :catch_0
    move-exception v3

    .line 126
    .local v3, "e":Ljava/io/IOException;
    :goto_1
    if-eqz v0, :cond_2

    .line 127
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 128
    :cond_2
    if-eqz v4, :cond_3

    .line 129
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 130
    :cond_3
    throw v3

    .line 124
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "e":Ljava/io/IOException;
    .restart local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v6    # "offset":I
    .restart local v8    # "start":Z
    :catch_1
    move-exception v3

    move-object v0, v1

    .end local v1    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    goto :goto_1
.end method

.method public static MD5(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "md5"    # Ljava/lang/String;

    .prologue
    .line 223
    :try_start_0
    const-string v4, "MD5"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 224
    .local v2, "md":Ljava/security/MessageDigest;
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 225
    .local v0, "array":[B
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    .line 226
    .local v3, "sb":Ljava/lang/StringBuffer;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v4, v0

    if-lt v1, v4, :cond_0

    .line 229
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    .line 232
    .end local v0    # "array":[B
    .end local v1    # "i":I
    .end local v2    # "md":Ljava/security/MessageDigest;
    .end local v3    # "sb":Ljava/lang/StringBuffer;
    :goto_1
    return-object v4

    .line 227
    .restart local v0    # "array":[B
    .restart local v1    # "i":I
    .restart local v2    # "md":Ljava/security/MessageDigest;
    .restart local v3    # "sb":Ljava/lang/StringBuffer;
    :cond_0
    aget-byte v4, v0, v1

    and-int/lit16 v4, v4, 0xff

    or-int/lit16 v4, v4, 0x100

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x3

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 226
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 230
    .end local v0    # "array":[B
    .end local v1    # "i":I
    .end local v2    # "md":Ljava/security/MessageDigest;
    .end local v3    # "sb":Ljava/lang/StringBuffer;
    :catch_0
    move-exception v4

    .line 232
    const/4 v4, 0x0

    goto :goto_1
.end method

.method public static ifFileExists(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z
    .locals 5
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "extension"    # Ljava/lang/String;
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x1

    .line 190
    :try_start_0
    const-class v2, Lengine/game/R$drawable;

    invoke-virtual {v2, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 218
    :goto_0
    return v1

    .line 193
    :catch_0
    move-exception v2

    .line 199
    :try_start_1
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 200
    .local v0, "i":Ljava/io/InputStream;
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 203
    .end local v0    # "i":Ljava/io/InputStream;
    :catch_1
    move-exception v2

    .line 209
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v0

    .line 210
    .restart local v0    # "i":Ljava/io/InputStream;
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_0

    .line 212
    .end local v0    # "i":Ljava/io/InputStream;
    :catch_2
    move-exception v1

    .line 218
    :goto_1
    const/4 v1, 0x0

    goto :goto_0

    .line 214
    :catch_3
    move-exception v1

    goto :goto_1
.end method

.method public static loadFileB(Ljava/lang/String;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 5
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 237
    const/4 v0, 0x0

    .line 238
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    .line 240
    .local v2, "fis":Ljava/io/FileInputStream;
    :try_start_0
    invoke-virtual {p1, p0}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v2

    .line 242
    const/4 v3, 0x0

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v4

    invoke-virtual {v4}, Lengine/cache/ImageConfig;->getNonScaledOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 251
    if-eqz v2, :cond_0

    .line 252
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 255
    :cond_0
    :goto_0
    return-object v0

    .line 243
    :catch_0
    move-exception v1

    .line 244
    .local v1, "e":Ljava/lang/NumberFormatException;
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/NumberFormatException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 251
    if-eqz v2, :cond_0

    .line 252
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    goto :goto_0

    .line 245
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :catch_1
    move-exception v1

    .line 246
    .local v1, "e":Ljava/io/FileNotFoundException;
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 251
    if-eqz v2, :cond_0

    .line 252
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    goto :goto_0

    .line 247
    .end local v1    # "e":Ljava/io/FileNotFoundException;
    :catch_2
    move-exception v1

    .line 248
    .local v1, "e":Ljava/lang/OutOfMemoryError;
    :try_start_3
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 249
    const/4 v3, 0x0

    invoke-static {}, Lengine/cache/ImageConfig;->getInstance()Lengine/cache/ImageConfig;

    move-result-object v4

    invoke-virtual {v4}, Lengine/cache/ImageConfig;->getNonScaledOptions()Landroid/graphics/BitmapFactory$Options;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-result-object v0

    .line 251
    if-eqz v2, :cond_0

    .line 252
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    goto :goto_0

    .line 250
    .end local v1    # "e":Ljava/lang/OutOfMemoryError;
    :catchall_0
    move-exception v3

    .line 251
    if-eqz v2, :cond_1

    .line 252
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 253
    :cond_1
    throw v3
.end method

.method public static loadJSON(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .locals 6
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 76
    const/4 v4, 0x0

    .line 77
    .local v4, "result":Ljava/lang/String;
    const/4 v3, 0x0

    .line 78
    .local v3, "fis":Ljava/io/FileInputStream;
    const/4 v0, 0x0

    .line 81
    .local v0, "dis":Ljava/io/DataInputStream;
    :try_start_0
    invoke-virtual {p1, p0}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v3

    .line 82
    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .local v1, "dis":Ljava/io/DataInputStream;
    :try_start_1
    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v4

    .line 90
    if-eqz v1, :cond_0

    .line 91
    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V

    .line 92
    :cond_0
    if-eqz v3, :cond_1

    .line 93
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    :cond_1
    move-object v0, v1

    .line 96
    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    :cond_2
    :goto_0
    return-object v4

    .line 84
    :catch_0
    move-exception v2

    .line 85
    .local v2, "e":Ljava/lang/NumberFormatException;
    :goto_1
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 90
    if-eqz v0, :cond_3

    .line 91
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 92
    :cond_3
    if-eqz v3, :cond_2

    .line 93
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    goto :goto_0

    .line 87
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :catch_1
    move-exception v2

    .line 88
    .local v2, "e":Ljava/io/FileNotFoundException;
    :goto_2
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 90
    if-eqz v0, :cond_4

    .line 91
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 92
    :cond_4
    if-eqz v3, :cond_2

    .line 93
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    goto :goto_0

    .line 89
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    :catchall_0
    move-exception v5

    .line 90
    :goto_3
    if-eqz v0, :cond_5

    .line 91
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 92
    :cond_5
    if-eqz v3, :cond_6

    .line 93
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 94
    :cond_6
    throw v5

    .line 89
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catchall_1
    move-exception v5

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_3

    .line 87
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catch_2
    move-exception v2

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_2

    .line 84
    .end local v0    # "dis":Ljava/io/DataInputStream;
    .restart local v1    # "dis":Ljava/io/DataInputStream;
    :catch_3
    move-exception v2

    move-object v0, v1

    .end local v1    # "dis":Ljava/io/DataInputStream;
    .restart local v0    # "dis":Ljava/io/DataInputStream;
    goto :goto_1
.end method

.method public static saveBytes(Ljava/lang/String;[BLandroid/content/Context;)Z
    .locals 6
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "json"    # [B
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    const/4 v4, 0x0

    .line 166
    const/4 v5, 0x0

    :try_start_0
    invoke-virtual {p2, p0, v5}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v3

    .line 167
    .local v3, "fos":Ljava/io/FileOutputStream;
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-direct {v0, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 169
    .local v0, "dos":Ljava/io/DataOutputStream;
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->write([B)V

    .line 170
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    .line 171
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 173
    const/4 v4, 0x1

    .line 182
    .end local v0    # "dos":Ljava/io/DataOutputStream;
    .end local v3    # "fos":Ljava/io/FileOutputStream;
    :goto_0
    return v4

    .line 174
    .restart local v0    # "dos":Ljava/io/DataOutputStream;
    .restart local v3    # "fos":Ljava/io/FileOutputStream;
    :catch_0
    move-exception v2

    .line 176
    .local v2, "e1":Ljava/io/IOException;
    :try_start_2
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    .line 180
    .end local v0    # "dos":Ljava/io/DataOutputStream;
    .end local v2    # "e1":Ljava/io/IOException;
    .end local v3    # "fos":Ljava/io/FileOutputStream;
    :catch_1
    move-exception v1

    .line 181
    .local v1, "e":Ljava/io/FileNotFoundException;
    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_0
.end method

.method public static saveJSON(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Z
    .locals 6
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "json"    # Ljava/lang/String;
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    const/4 v4, 0x0

    .line 141
    const/4 v5, 0x0

    :try_start_0
    invoke-virtual {p2, p0, v5}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v3

    .line 142
    .local v3, "fos":Ljava/io/FileOutputStream;
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-direct {v0, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 144
    .local v0, "dos":Ljava/io/DataOutputStream;
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 146
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    .line 147
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 148
    const/4 v4, 0x1

    .line 157
    .end local v0    # "dos":Ljava/io/DataOutputStream;
    .end local v3    # "fos":Ljava/io/FileOutputStream;
    :goto_0
    return v4

    .line 149
    .restart local v0    # "dos":Ljava/io/DataOutputStream;
    .restart local v3    # "fos":Ljava/io/FileOutputStream;
    :catch_0
    move-exception v2

    .line 151
    .local v2, "e1":Ljava/io/IOException;
    :try_start_2
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    .line 155
    .end local v0    # "dos":Ljava/io/DataOutputStream;
    .end local v2    # "e1":Ljava/io/IOException;
    .end local v3    # "fos":Ljava/io/FileOutputStream;
    :catch_1
    move-exception v1

    .line 156
    .local v1, "e":Ljava/io/FileNotFoundException;
    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_0
.end method
