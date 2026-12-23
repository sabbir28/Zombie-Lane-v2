.class public Ljavax/microedition/m3g/Transform;
.super Ljava/lang/Object;


# instance fields
.field swerveHandle:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljavax/microedition/m3g/Transform;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native create()I
.end method

.method private static native createCopy(Ljavax/microedition/m3g/Transform;)I
.end method

.method private native setMatrix([F)V
.end method

.method private native setTransform(Ljavax/microedition/m3g/Transform;)V
.end method

.method private native transformPoints([F)V
.end method


# virtual methods
.method public native get([F)V
.end method

.method public native invert()V
.end method

.method public native postMultiply(Ljavax/microedition/m3g/Transform;)V
.end method

.method public native postRotate(FFFF)V
.end method

.method public native postRotateQuat(FFFF)V
.end method

.method public native postScale(FFF)V
.end method

.method public native postTranslate(FFF)V
.end method

.method public set(Ljavax/microedition/m3g/Transform;)V
    .locals 0

    return-void
.end method

.method public set([F)V
    .locals 0

    return-void
.end method

.method public native setIdentity()V
.end method

.method public native transform(Ljavax/microedition/m3g/VertexArray;[FZ)V
.end method

.method public transform([F)V
    .locals 0

    return-void
.end method

.method public native transpose()V
.end method
