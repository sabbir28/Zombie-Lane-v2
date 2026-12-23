.class public Ljavax/microedition/m3g/Appearance;
.super Ljavax/microedition/m3g/Object3D;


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

.method private native getCompositingModeImpl()I
.end method

.method private native getFogImpl()I
.end method

.method private native getMaterialImpl()I
.end method

.method private native getPolygonModeImpl()I
.end method

.method private native getTextureImpl(I)I
.end method

.method private native setCompositingModeImpl(Ljavax/microedition/m3g/CompositingMode;)V
.end method

.method private native setFogImpl(Ljavax/microedition/m3g/Fog;)V
.end method

.method private native setMaterialImpl(Ljavax/microedition/m3g/Material;)V
.end method

.method private native setPolygonModeImpl(Ljavax/microedition/m3g/PolygonMode;)V
.end method

.method private native setTextureImpl(ILjavax/microedition/m3g/Texture2D;)V
.end method


# virtual methods
.method public getCompositingMode()Ljavax/microedition/m3g/CompositingMode;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getFog()Ljavax/microedition/m3g/Fog;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getLayer()I
.end method

.method public getMaterial()Ljavax/microedition/m3g/Material;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPolygonMode()Ljavax/microedition/m3g/PolygonMode;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getTexture(I)Ljavax/microedition/m3g/Texture2D;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public setCompositingMode(Ljavax/microedition/m3g/CompositingMode;)V
    .locals 0

    return-void
.end method

.method public setFog(Ljavax/microedition/m3g/Fog;)V
    .locals 0

    return-void
.end method

.method public native setLayer(I)V
.end method

.method public setMaterial(Ljavax/microedition/m3g/Material;)V
    .locals 0

    return-void
.end method

.method public setPolygonMode(Ljavax/microedition/m3g/PolygonMode;)V
    .locals 0

    return-void
.end method

.method public setTexture(ILjavax/microedition/m3g/Texture2D;)V
    .locals 0

    return-void
.end method
