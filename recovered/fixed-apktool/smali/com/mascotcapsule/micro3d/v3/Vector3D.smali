.class public Lcom/mascotcapsule/micro3d/v3/Vector3D;
.super Ljava/lang/Object;


# instance fields
.field public x:I

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mascotcapsule/micro3d/v3/Vector3D;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native iPr(Lcom/mascotcapsule/micro3d/v3/Vector3D;)I
.end method

.method private static native iPr2(Lcom/mascotcapsule/micro3d/v3/Vector3D;Lcom/mascotcapsule/micro3d/v3/Vector3D;)I
.end method

.method public static final innerProduct(Lcom/mascotcapsule/micro3d/v3/Vector3D;Lcom/mascotcapsule/micro3d/v3/Vector3D;)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method private native oPr(Lcom/mascotcapsule/micro3d/v3/Vector3D;)V
.end method

.method private static native oPr2(Lcom/mascotcapsule/micro3d/v3/Vector3D;Lcom/mascotcapsule/micro3d/v3/Vector3D;Lcom/mascotcapsule/micro3d/v3/Vector3D;)V
.end method

.method public static final outerProduct(Lcom/mascotcapsule/micro3d/v3/Vector3D;Lcom/mascotcapsule/micro3d/v3/Vector3D;)Lcom/mascotcapsule/micro3d/v3/Vector3D;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public final getX()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getY()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getZ()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final innerProduct(Lcom/mascotcapsule/micro3d/v3/Vector3D;)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final outerProduct(Lcom/mascotcapsule/micro3d/v3/Vector3D;)V
    .locals 0

    return-void
.end method

.method public final set(III)V
    .locals 0

    return-void
.end method

.method public final set(Lcom/mascotcapsule/micro3d/v3/Vector3D;)V
    .locals 0

    return-void
.end method

.method public final setX(I)V
    .locals 0

    return-void
.end method

.method public final setY(I)V
    .locals 0

    return-void
.end method

.method public final setZ(I)V
    .locals 0

    return-void
.end method

.method public final native unit()V
.end method
