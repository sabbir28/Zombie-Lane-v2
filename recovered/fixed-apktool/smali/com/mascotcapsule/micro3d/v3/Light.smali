.class public Lcom/mascotcapsule/micro3d/v3/Light;
.super Ljava/lang/Object;


# instance fields
.field private myAmbIntensity:I

.field private myDirIntensity:I

.field private myDirVector:Lcom/mascotcapsule/micro3d/v3/Vector3D;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mascotcapsule/micro3d/v3/Vector3D;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAmbIntensity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getAmbientIntensity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getDirIntensity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getDirection()Lcom/mascotcapsule/micro3d/v3/Vector3D;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getParallelLightDirection()Lcom/mascotcapsule/micro3d/v3/Vector3D;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getParallelLightIntensity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final setAmbIntensity(I)V
    .locals 0

    return-void
.end method

.method public final setAmbientIntensity(I)V
    .locals 0

    return-void
.end method

.method public final setDirIntensity(I)V
    .locals 0

    return-void
.end method

.method public final setDirection(Lcom/mascotcapsule/micro3d/v3/Vector3D;)V
    .locals 0

    return-void
.end method

.method public final setParallelLightDirection(Lcom/mascotcapsule/micro3d/v3/Vector3D;)V
    .locals 0

    return-void
.end method

.method public final setParallelLightIntensity(I)V
    .locals 0

    return-void
.end method
