.class public Ljavax/microedition/m3g/World;
.super Ljavax/microedition/m3g/Group;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Group;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Group;-><init>()V

    return-void
.end method

.method private static native create()I
.end method

.method private native getActiveCameraImpl()I
.end method

.method private native getBackgroundImpl()I
.end method

.method private native setActiveCameraImpl(Ljavax/microedition/m3g/Camera;)V
.end method

.method private native setBackgroundImpl(Ljavax/microedition/m3g/Background;)V
.end method


# virtual methods
.method public getActiveCamera()Ljavax/microedition/m3g/Camera;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getBackground()Ljavax/microedition/m3g/Background;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public setActiveCamera(Ljavax/microedition/m3g/Camera;)V
    .locals 0

    return-void
.end method

.method public setBackground(Ljavax/microedition/m3g/Background;)V
    .locals 0

    return-void
.end method
