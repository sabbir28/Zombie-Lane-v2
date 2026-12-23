.class public Ljavax/microedition/m3g/Group;
.super Ljavax/microedition/m3g/Node;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Node;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Node;-><init>()V

    return-void
.end method

.method private native addChildImpl(Ljavax/microedition/m3g/Node;)V
.end method

.method private static native create()I
.end method

.method private native getChildImpl(I)I
.end method

.method private native pickCamera(IFFLjavax/microedition/m3g/Camera;Ljavax/microedition/m3g/RayIntersection;)Z
.end method

.method private native pickNode(IFFFFFFLjavax/microedition/m3g/RayIntersection;)Z
.end method


# virtual methods
.method public addChild(Ljavax/microedition/m3g/Node;)V
    .locals 0

    return-void
.end method

.method public getChild(I)Ljavax/microedition/m3g/Node;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getChildCount()I
.end method

.method public pick(IFFFFFFLjavax/microedition/m3g/RayIntersection;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public pick(IFFLjavax/microedition/m3g/Camera;Ljavax/microedition/m3g/RayIntersection;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public native removeChild(Ljavax/microedition/m3g/Node;)V
.end method
