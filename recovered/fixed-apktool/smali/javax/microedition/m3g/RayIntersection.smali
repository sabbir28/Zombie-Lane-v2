.class public Ljavax/microedition/m3g/RayIntersection;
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

.method private static native create()I
.end method

.method private native getIntersectedImpl()I
.end method


# virtual methods
.method public native getDistance()F
.end method

.method public getIntersected()Ljavax/microedition/m3g/Node;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getNormalX()F
.end method

.method public native getNormalY()F
.end method

.method public native getNormalZ()F
.end method

.method public native getRay([F)V
.end method

.method public native getSubmeshIndex()I
.end method

.method public native getTextureS(I)F
.end method

.method public native getTextureT(I)F
.end method
