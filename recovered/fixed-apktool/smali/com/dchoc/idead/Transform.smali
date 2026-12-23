.class public Lcom/dchoc/idead/Transform;
.super Ljava/lang/Object;


# static fields
.field private static smTemplate:Lcom/dchoc/math/Vec2;

.field private static smToScreen:Lcom/dchoc/idead/TransformMatrix;

.field private static smToWorld:Lcom/dchoc/idead/TransformMatrix;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init()V
    .locals 8

    const/high16 v2, 0x41d00000    # 26.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    new-instance v0, Lcom/dchoc/idead/TransformMatrix;

    const/high16 v1, 0x42200000    # 40.0f

    const/high16 v3, -0x3ee00000    # -10.0f

    move v4, v2

    move v6, v5

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/idead/TransformMatrix;-><init>(FFFFFF)V

    sput-object v0, Lcom/dchoc/idead/Transform;->smToScreen:Lcom/dchoc/idead/TransformMatrix;

    sget-object v0, Lcom/dchoc/idead/Transform;->smToScreen:Lcom/dchoc/idead/TransformMatrix;

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileScale()F

    move-result v1

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileScale()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/TransformMatrix;->scale(FF)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smToScreen:Lcom/dchoc/idead/TransformMatrix;

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v1

    div-float v1, v7, v1

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v2

    div-float v2, v7, v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/TransformMatrix;->scale(FF)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smToScreen:Lcom/dchoc/idead/TransformMatrix;

    invoke-virtual {v0}, Lcom/dchoc/idead/TransformMatrix;->clone()Lcom/dchoc/idead/TransformMatrix;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/Transform;->smToWorld:Lcom/dchoc/idead/TransformMatrix;

    sget-object v0, Lcom/dchoc/idead/Transform;->smToWorld:Lcom/dchoc/idead/TransformMatrix;

    invoke-virtual {v0}, Lcom/dchoc/idead/TransformMatrix;->invert()V

    new-instance v0, Lcom/dchoc/math/Vec2;

    invoke-direct {v0}, Lcom/dchoc/math/Vec2;-><init>()V

    sput-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    return-void
.end method

.method public static toScreen(FF)Lcom/dchoc/math/Vec2;
    .locals 2

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/math/Vec2;->set(FF)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smToScreen:Lcom/dchoc/idead/TransformMatrix;

    sget-object v1, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/TransformMatrix;->transform(Lcom/dchoc/math/Vec2;)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    return-object v0
.end method

.method public static toScreen(Lcom/dchoc/math/Vec2;)V
    .locals 1

    sget-object v0, Lcom/dchoc/idead/Transform;->smToScreen:Lcom/dchoc/idead/TransformMatrix;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/TransformMatrix;->transform(Lcom/dchoc/math/Vec2;)V

    return-void
.end method

.method public static toScreenX(FF)F
    .locals 2

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/math/Vec2;->set(FF)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smToScreen:Lcom/dchoc/idead/TransformMatrix;

    sget-object v1, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/TransformMatrix;->transform(Lcom/dchoc/math/Vec2;)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    return v0
.end method

.method public static toScreenY(FF)F
    .locals 2

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/math/Vec2;->set(FF)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smToScreen:Lcom/dchoc/idead/TransformMatrix;

    sget-object v1, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/TransformMatrix;->transform(Lcom/dchoc/math/Vec2;)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    return v0
.end method

.method public static toWorld(FF)Lcom/dchoc/math/Vec2;
    .locals 2

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/math/Vec2;->set(FF)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smToWorld:Lcom/dchoc/idead/TransformMatrix;

    sget-object v1, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/TransformMatrix;->transform(Lcom/dchoc/math/Vec2;)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    return-object v0
.end method

.method public static toWorld(Lcom/dchoc/math/Vec2;)V
    .locals 1

    sget-object v0, Lcom/dchoc/idead/Transform;->smToWorld:Lcom/dchoc/idead/TransformMatrix;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/TransformMatrix;->transform(Lcom/dchoc/math/Vec2;)V

    return-void
.end method

.method public static toWorldX(FF)F
    .locals 2

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/math/Vec2;->set(FF)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smToWorld:Lcom/dchoc/idead/TransformMatrix;

    sget-object v1, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/TransformMatrix;->transform(Lcom/dchoc/math/Vec2;)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    return v0
.end method

.method public static toWorldY(FF)F
    .locals 2

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/math/Vec2;->set(FF)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smToWorld:Lcom/dchoc/idead/TransformMatrix;

    sget-object v1, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/TransformMatrix;->transform(Lcom/dchoc/math/Vec2;)V

    sget-object v0, Lcom/dchoc/idead/Transform;->smTemplate:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    return v0
.end method
