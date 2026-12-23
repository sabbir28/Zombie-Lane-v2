.class public Ljavax/microedition/m3g/Mesh;
.super Ljavax/microedition/m3g/Node;


# direct methods
.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Node;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljavax/microedition/m3g/VertexBuffer;Ljavax/microedition/m3g/IndexBuffer;Ljavax/microedition/m3g/Appearance;)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Node;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljavax/microedition/m3g/VertexBuffer;[Ljavax/microedition/m3g/IndexBuffer;[Ljavax/microedition/m3g/Appearance;)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Node;-><init>()V

    return-void
.end method

.method private static native createMultiSubmesh(Ljavax/microedition/m3g/VertexBuffer;[I[I)I
.end method

.method private static native createSingleSubmesh(Ljavax/microedition/m3g/VertexBuffer;Ljavax/microedition/m3g/IndexBuffer;Ljavax/microedition/m3g/Appearance;)I
.end method

.method private native getAppearanceImpl(I)I
.end method

.method private native getIndexBufferImpl(I)I
.end method

.method private native getVertexBufferImpl()I
.end method

.method private native setAppearanceImpl(ILjavax/microedition/m3g/Appearance;)V
.end method


# virtual methods
.method public getAppearance(I)Ljavax/microedition/m3g/Appearance;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getIndexBuffer(I)Ljavax/microedition/m3g/IndexBuffer;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getSubmeshCount()I
.end method

.method public getVertexBuffer()Ljavax/microedition/m3g/VertexBuffer;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public setAppearance(ILjavax/microedition/m3g/Appearance;)V
    .locals 0

    return-void
.end method
