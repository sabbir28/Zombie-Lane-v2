.class public Ljavax/microedition/m3g/VertexBuffer;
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

.method private native getColorsImpl()I
.end method

.method private native getNormalsImpl()I
.end method

.method private native getPositionsImpl([F)I
.end method

.method private native getTexCoordsImpl(I[F)I
.end method

.method private native setColorsImpl(Ljavax/microedition/m3g/VertexArray;)V
.end method

.method private native setNormalsImpl(Ljavax/microedition/m3g/VertexArray;)V
.end method

.method private native setPositionsImpl(Ljavax/microedition/m3g/VertexArray;F[F)V
.end method

.method private native setTexCoordsImpl(ILjavax/microedition/m3g/VertexArray;F[F)V
.end method


# virtual methods
.method public getColors()Ljavax/microedition/m3g/VertexArray;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getDefaultColor()I
.end method

.method public getNormals()Ljavax/microedition/m3g/VertexArray;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPositions([F)Ljavax/microedition/m3g/VertexArray;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getTexCoords(I[F)Ljavax/microedition/m3g/VertexArray;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getVertexCount()I
.end method

.method public setColors(Ljavax/microedition/m3g/VertexArray;)V
    .locals 0

    return-void
.end method

.method public native setDefaultColor(I)V
.end method

.method public setNormals(Ljavax/microedition/m3g/VertexArray;)V
    .locals 0

    return-void
.end method

.method public setPositions(Ljavax/microedition/m3g/VertexArray;F[F)V
    .locals 0

    return-void
.end method

.method public setTexCoords(ILjavax/microedition/m3g/VertexArray;F[F)V
    .locals 0

    return-void
.end method
