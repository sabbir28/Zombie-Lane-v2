.class public Ljavax/microedition/m3g/Background;
.super Ljavax/microedition/m3g/Object3D;


# static fields
.field public static final BORDER:I = 0x20

.field public static final REPEAT:I = 0x21


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method private static native create()I
.end method

.method private native getImageImpl()I
.end method

.method private native setImageImpl(Ljavax/microedition/m3g/Image2D;)V
.end method


# virtual methods
.method public native getColor()I
.end method

.method public native getCropHeight()I
.end method

.method public native getCropWidth()I
.end method

.method public native getCropX()I
.end method

.method public native getCropY()I
.end method

.method public getImage()Ljavax/microedition/m3g/Image2D;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getImageModeX()I
.end method

.method public native getImageModeY()I
.end method

.method public native isColorClearEnabled()Z
.end method

.method public native isDepthClearEnabled()Z
.end method

.method public native setColor(I)V
.end method

.method public native setColorClearEnable(Z)V
.end method

.method public native setCrop(IIII)V
.end method

.method public native setDepthClearEnable(Z)V
.end method

.method public setImage(Ljavax/microedition/m3g/Image2D;)V
    .locals 0

    return-void
.end method

.method public native setImageMode(II)V
.end method
