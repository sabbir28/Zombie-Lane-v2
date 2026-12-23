.class public Ljavax/microedition/m3g/Image2D;
.super Ljavax/microedition/m3g/Object3D;


# static fields
.field public static final ALPHA:I = 0x60

.field public static final LUMINANCE:I = 0x61

.field public static final LUMINANCE_ALPHA:I = 0x62

.field public static final RGB:I = 0x63

.field public static final RGBA:I = 0x64


# direct methods
.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method private constructor <init>(IIIZ)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method public constructor <init>(III[B)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method public constructor <init>(III[B[B)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method private static native create(III[B)I
.end method

.method private static createImage(ILjava/lang/Object;)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method private static native createMutable(III)I
.end method

.method private static native createPalettized(III[B[B)I
.end method

.method private static native createUninitialized(IIIZ)I
.end method

.method private native setRGB([IIIIIZ)V
.end method


# virtual methods
.method public native getFormat()I
.end method

.method public native getHeight()I
.end method

.method public native getWidth()I
.end method

.method public native isMutable()Z
.end method

.method public native set(IIII[B)V
.end method
