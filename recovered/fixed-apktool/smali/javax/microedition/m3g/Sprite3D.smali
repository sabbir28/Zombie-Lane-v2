.class public Ljavax/microedition/m3g/Sprite3D;
.super Ljavax/microedition/m3g/Node;


# direct methods
.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Node;-><init>()V

    return-void
.end method

.method public constructor <init>(ZLjavax/microedition/m3g/Image2D;Ljavax/microedition/m3g/Appearance;)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Node;-><init>()V

    return-void
.end method

.method private static native create(ZLjavax/microedition/m3g/Image2D;Ljavax/microedition/m3g/Appearance;)I
.end method

.method private native getAppearanceImpl()I
.end method

.method private native getImageImpl()I
.end method

.method private native setAppearanceImpl(Ljavax/microedition/m3g/Appearance;)V
.end method

.method private native setImageImpl(Ljavax/microedition/m3g/Image2D;)V
.end method


# virtual methods
.method public getAppearance()Ljavax/microedition/m3g/Appearance;
    .locals 1

    const/4 v0, 0x0

    return-object v0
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

.method public native isScaled()Z
.end method

.method public setAppearance(Ljavax/microedition/m3g/Appearance;)V
    .locals 0

    return-void
.end method

.method public native setCrop(IIII)V
.end method

.method public setImage(Ljavax/microedition/m3g/Image2D;)V
    .locals 0

    return-void
.end method
