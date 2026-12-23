.class public Ljavax/microedition/m3g/Camera;
.super Ljavax/microedition/m3g/Node;


# static fields
.field public static final GENERIC:I = 0x30

.field public static final PARALLEL:I = 0x31

.field public static final PERSPECTIVE:I = 0x32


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

.method private static native create()I
.end method

.method private native getProjectionParams([F)I
.end method

.method private native getProjectionTransform(Ljavax/microedition/m3g/Transform;)I
.end method


# virtual methods
.method public getProjection(Ljavax/microedition/m3g/Transform;)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public getProjection([F)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public native setGeneric(Ljavax/microedition/m3g/Transform;)V
.end method

.method public native setParallel(FFFF)V
.end method

.method public native setPerspective(FFFF)V
.end method
