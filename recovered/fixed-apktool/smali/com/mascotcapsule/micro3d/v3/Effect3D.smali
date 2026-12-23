.class public Lcom/mascotcapsule/micro3d/v3/Effect3D;
.super Ljava/lang/Object;


# static fields
.field public static final NORMAL_SHADING:I = 0x0

.field public static final TOON_SHADING:I = 0x1


# instance fields
.field private myEnable:Z

.field private myLight:Lcom/mascotcapsule/micro3d/v3/Light;

.field private myShading:I

.field private myTex:Lcom/mascotcapsule/micro3d/v3/Texture;

.field private myToonH:I

.field private myToonL:I

.field private myToonT:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mascotcapsule/micro3d/v3/Light;IZLcom/mascotcapsule/micro3d/v3/Texture;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLight()Lcom/mascotcapsule/micro3d/v3/Light;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getShading()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getShadingType()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getSphereMap()Lcom/mascotcapsule/micro3d/v3/Texture;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getSphereTexture()Lcom/mascotcapsule/micro3d/v3/Texture;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getThreshold()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getThresholdHigh()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getThresholdLow()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getToonHigh()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getToonLow()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getToonThreshold()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final isSemiTransparentEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final isTransparency()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final setLight(Lcom/mascotcapsule/micro3d/v3/Light;)V
    .locals 0

    return-void
.end method

.method public final setSemiTransparentEnabled(Z)V
    .locals 0

    return-void
.end method

.method public final setShading(I)V
    .locals 0

    return-void
.end method

.method public final setShadingType(I)V
    .locals 0

    return-void
.end method

.method public final setSphereMap(Lcom/mascotcapsule/micro3d/v3/Texture;)V
    .locals 0

    return-void
.end method

.method public final setSphereTexture(Lcom/mascotcapsule/micro3d/v3/Texture;)V
    .locals 0

    return-void
.end method

.method public final setThreshold(III)V
    .locals 0

    return-void
.end method

.method public final setToonParams(III)V
    .locals 0

    return-void
.end method

.method public final setTransparency(Z)V
    .locals 0

    return-void
.end method
