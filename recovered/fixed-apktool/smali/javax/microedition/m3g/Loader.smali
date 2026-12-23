.class public Ljavax/microedition/m3g/Loader;
.super Ljava/lang/Object;


# static fields
.field static BLOCK_SIZE:I = 0x0

.field static final ERROR_ABORT:I = -0x2

.field static final ERROR_DATAPASTEOF:I = -0xb

.field static final ERROR_INVALIDBODY:I = -0x8

.field static final ERROR_INVALIDCHECKSUM:I = -0x9

.field static final ERROR_INVALIDHEADER:I = -0x7

.field static final ERROR_NONE:I = -0x1

.field static final ERROR_NOTFOUND:I = -0x3

.field static final ERROR_READ:I = -0x4

.field static final ERROR_UNABLETOCREATE:I = -0x5

.field static final ERROR_UNABLETOFREE:I = -0x6

.field static final ERROR_UNKNOWN:I = -0xa

.field static m3gIdentifierLength:I


# instance fields
.field swerveHandle:I


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static createImage(Ljava/lang/String;)Ljavax/microedition/lcdui/Image;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method static createImage([BII)Ljavax/microedition/lcdui/Image;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method private static native createImpl()I
.end method

.method private createRoots()[Ljavax/microedition/m3g/Object3D;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method static getImageHeight(Ljavax/microedition/lcdui/Image;)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method static getImageRGB(Ljavax/microedition/lcdui/Image;[IIIIIII)V
    .locals 0

    return-void
.end method

.method static getImageWidth(Ljavax/microedition/lcdui/Image;)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method private native getRootImpl(I)I
.end method

.method static isOpaque(Ljavax/microedition/lcdui/Image;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private static isRelative(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static load(Ljava/lang/String;)[Ljavax/microedition/m3g/Object3D;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public static load([BI)[Ljavax/microedition/m3g/Object3D;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method private static loadHelper(Ljava/lang/String;Z)[Ljavax/microedition/m3g/Object3D;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method private static loadHelper([BIZ)[Ljavax/microedition/m3g/Object3D;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method static openInputStream(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method private processXREFs(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method private static resolveURI(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method native getRootCount()I
.end method

.method native getXREFName([B)I
.end method

.method native getbContainsExtensions()Z
.end method

.method native onData([BII)I
.end method

.method native onDataEnd()I
.end method

.method native onDataStart(Z)I
.end method

.method native onError(I)V
.end method

.method native resolveXREF(Ljavax/microedition/m3g/Object3D;)V
.end method
