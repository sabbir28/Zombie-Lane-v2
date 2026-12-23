.class public Lcom/dchoc/idead/isometric/IsometricUtils;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_VECTOR_CAPACITY:I = 0x80

.field public static final POSITION_BOTTOM:I = 0x1

.field public static final POSITION_LEFT:I = 0x2

.field public static final POSITION_NONE:I = -0x1

.field public static final POSITION_RIGHT:I = 0x3

.field public static final POSITION_TOP:I

.field private static smBottomBorder:I

.field private static smPositionTypeXY:[I

.field private static smScene:Lcom/dchoc/idead/isometric/IsometricScene;

.field private static smTopBorder:I

.field private static smVector:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calculateDistance(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricObject;)I
    .locals 9

    const v0, 0x7fffffff

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    if-eqz v2, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    if-nez v2, :cond_2

    :cond_0
    move v2, v0

    :cond_1
    return v2

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v5

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v6

    move v2, v0

    move v0, v1

    :goto_0
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v3

    if-ge v0, v3, :cond_1

    move v3, v1

    :goto_1
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v4

    if-ge v3, v4, :cond_3

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v4

    add-int/2addr v4, v0

    invoke-virtual {v5}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v7

    sub-int/2addr v4, v7

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v7

    sub-int/2addr v7, v3

    invoke-virtual {v5}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v8

    sub-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/lit8 v2, v3, 0x1

    move v3, v2

    move v2, v4

    goto :goto_1

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static checkPositionTypeXY(IIIIIIIIIIIIIIIIZ)Z
    .locals 4

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_3

    :cond_0
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x0

    aput p10, v0, v1

    :cond_1
    :goto_0
    packed-switch p0, :pswitch_data_0

    :cond_2
    const/4 v0, 0x0

    :goto_1
    return v0

    :cond_3
    const/4 v0, 0x2

    if-eq p0, v0, :cond_4

    const/4 v0, 0x3

    if-ne p0, v0, :cond_1

    :cond_4
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x1

    aput p11, v0, v1

    goto :goto_0

    :pswitch_0
    if-nez p1, :cond_6

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x1

    sub-int v2, p11, p13

    sub-int v2, v2, p15

    sub-int/2addr v2, p9

    add-int/lit8 v2, v2, -0x5

    sub-int/2addr v2, p7

    div-int/lit8 v3, p5, 0x2

    sub-int/2addr v2, v3

    aput v2, v0, v1

    :goto_2
    if-nez p16, :cond_5

    if-nez p16, :cond_2

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    div-int/lit8 v1, p5, 0x2

    sub-int/2addr v0, v1

    sget v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smTopBorder:I

    if-lt v0, v1, :cond_2

    :cond_5
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x2

    const/4 v2, 0x0

    aput v2, v0, v1

    const/4 v0, 0x1

    goto :goto_1

    :cond_6
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x1

    sub-int v2, p11, p13

    sub-int v2, v2, p15

    sub-int/2addr v2, p7

    div-int/lit8 v3, p5, 0x2

    sub-int/2addr v2, v3

    aput v2, v0, v1

    goto :goto_2

    :pswitch_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_8

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x1

    add-int v2, p11, p13

    add-int v2, v2, p15

    add-int/2addr v2, p9

    add-int/lit8 v2, v2, 0x5

    add-int/2addr v2, p7

    div-int/lit8 v3, p5, 0x2

    add-int/2addr v2, v3

    aput v2, v0, v1

    :goto_3
    if-nez p16, :cond_7

    if-nez p16, :cond_2

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    div-int/lit8 v1, p5, 0x2

    add-int/2addr v0, v1

    sget v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smBottomBorder:I

    if-gt v0, v1, :cond_2

    :cond_7
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x2

    const/4 v2, 0x1

    aput v2, v0, v1

    const/4 v0, 0x1

    goto :goto_1

    :cond_8
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x1

    add-int v2, p11, p13

    add-int v2, v2, p15

    add-int/2addr v2, p7

    div-int/lit8 v3, p5, 0x2

    add-int/2addr v2, v3

    aput v2, v0, v1

    goto :goto_3

    :pswitch_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_a

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x0

    sub-int v2, p10, p12

    sub-int v2, v2, p14

    sub-int/2addr v2, p8

    add-int/lit8 v2, v2, -0x5

    sub-int/2addr v2, p6

    div-int/lit8 v3, p4, 0x2

    sub-int/2addr v2, v3

    aput v2, v0, v1

    :goto_4
    if-nez p16, :cond_9

    if-nez p16, :cond_2

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    div-int/lit8 v1, p4, 0x2

    sub-int/2addr v0, v1

    if-ltz v0, :cond_2

    :cond_9
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x2

    const/4 v2, 0x2

    aput v2, v0, v1

    const/4 v0, 0x1

    goto/16 :goto_1

    :cond_a
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x0

    sub-int v2, p10, p12

    sub-int v2, v2, p14

    sub-int/2addr v2, p6

    div-int/lit8 v3, p4, 0x2

    sub-int/2addr v2, v3

    aput v2, v0, v1

    goto :goto_4

    :pswitch_3
    const/4 v0, 0x3

    if-ne p1, v0, :cond_c

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x0

    add-int v2, p10, p12

    add-int v2, v2, p14

    add-int/2addr v2, p8

    add-int/lit8 v2, v2, 0x5

    add-int/2addr v2, p6

    div-int/lit8 v3, p4, 0x2

    add-int/2addr v2, v3

    aput v2, v0, v1

    :goto_5
    if-nez p16, :cond_b

    if-nez p16, :cond_2

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    div-int/lit8 v1, p4, 0x2

    add-int/2addr v0, v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    if-gt v0, v1, :cond_2

    :cond_b
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x2

    const/4 v2, 0x3

    aput v2, v0, v1

    const/4 v0, 0x1

    goto/16 :goto_1

    :cond_c
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const/4 v1, 0x0

    add-int v2, p10, p12

    add-int v2, v2, p14

    add-int/2addr v2, p6

    div-int/lit8 v3, p4, 0x2

    add-int/2addr v2, v3

    aput v2, v0, v1

    goto :goto_5

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public static fastRemove(ILjava/util/Vector;)V
    .locals 2

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-eq p0, v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1, p0}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    :cond_0
    invoke-virtual {p1, v0}, Ljava/util/Vector;->removeElementAt(I)V

    return-void
.end method

.method public static fastRemove(Ljava/lang/Object;Ljava/util/Vector;)V
    .locals 2

    invoke-virtual {p1, p0}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-static {v0, p1}, Lcom/dchoc/idead/isometric/IsometricUtils;->fastRemove(ILjava/util/Vector;)V

    :cond_0
    return-void
.end method

.method public static findClosestTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricObject;IZZ)Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 21

    if-eqz p0, :cond_0

    if-nez p1, :cond_1

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v5

    if-eqz v2, :cond_2

    if-nez v5, :cond_3

    :cond_2
    const/4 v2, 0x0

    goto :goto_0

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v4

    invoke-virtual {v5}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v16

    invoke-virtual {v5}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v20

    const v6, 0x7fffffff

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move/from16 v17, v2

    move v9, v5

    move v10, v6

    :goto_1
    const/4 v2, 0x4

    move/from16 v0, v17

    if-ge v0, v2, :cond_a

    if-nez v17, :cond_4

    add-int/lit8 v7, v16, -0x1

    add-int/lit8 v6, v16, -0x1

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v2

    sub-int v5, v20, v2

    add-int/lit8 v2, v20, 0x1

    move v13, v2

    move v14, v5

    move v15, v6

    move v2, v7

    :goto_2
    move/from16 v18, v2

    move v5, v9

    move v6, v10

    :goto_3
    move/from16 v0, v18

    if-gt v0, v15, :cond_9

    move/from16 v19, v14

    move v9, v5

    move-object v11, v8

    move v12, v6

    :goto_4
    move/from16 v0, v19

    if-gt v0, v13, :cond_8

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v10

    if-eqz v10, :cond_10

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getPathfinder()Lcom/dchoc/idead/pathfinding/Pathfinder;

    move-result-object v2

    invoke-virtual {v10}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v5

    invoke-virtual {v10}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v6

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-virtual/range {v2 .. v8}, Lcom/dchoc/idead/pathfinding/Pathfinder;->findPath(FFFFZZ)Ljava/util/Vector;

    move-result-object v5

    if-eqz v5, :cond_10

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v2, v12, :cond_10

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->removeAllElements()V

    const/4 v2, 0x0

    :goto_5
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v6

    if-ge v2, v6, :cond_7

    sget-object v6, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v5, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_4
    const/4 v2, 0x1

    move/from16 v0, v17

    if-ne v0, v2, :cond_5

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v2

    add-int v7, v16, v2

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v2

    add-int v6, v16, v2

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v2

    sub-int v5, v20, v2

    add-int/lit8 v2, v20, 0x1

    move v13, v2

    move v14, v5

    move v15, v6

    move v2, v7

    goto :goto_2

    :cond_5
    const/4 v2, 0x2

    move/from16 v0, v17

    if-ne v0, v2, :cond_6

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v2

    add-int v2, v2, v16

    add-int/lit8 v6, v2, -0x1

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v2

    sub-int v5, v20, v2

    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v2

    sub-int v2, v20, v2

    move v13, v2

    move v14, v5

    move v15, v6

    move/from16 v2, v16

    goto/16 :goto_2

    :cond_6
    invoke-virtual/range {p1 .. p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v2

    add-int v2, v2, v16

    add-int/lit8 v6, v2, -0x1

    add-int/lit8 v5, v20, 0x1

    add-int/lit8 v2, v20, 0x1

    move v13, v2

    move v14, v5

    move v15, v6

    move/from16 v2, v16

    goto/16 :goto_2

    :cond_7
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v5

    const/4 v2, 0x1

    move v6, v5

    move-object v5, v10

    :goto_6
    add-int/lit8 v7, v19, 0x1

    move/from16 v19, v7

    move v9, v2

    move-object v11, v5

    move v12, v6

    goto/16 :goto_4

    :cond_8
    add-int/lit8 v2, v18, 0x1

    move/from16 v18, v2

    move v5, v9

    move-object v8, v11

    move v6, v12

    goto/16 :goto_3

    :cond_9
    add-int/lit8 v2, v17, 0x1

    move/from16 v17, v2

    move v9, v5

    move v10, v6

    goto/16 :goto_1

    :cond_a
    if-eqz v8, :cond_b

    if-nez v9, :cond_c

    :cond_b
    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_c
    const/4 v2, 0x1

    move/from16 v0, p2

    if-eq v0, v2, :cond_d

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    :cond_d
    move-object v2, v8

    goto/16 :goto_0

    :cond_e
    add-int/lit8 v2, p2, -0x2

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v2, v3, :cond_f

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    add-int/lit8 v3, p2, -0x2

    invoke-virtual {v2, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/dchoc/idead/isometric/IsometricTile;

    goto/16 :goto_0

    :cond_f
    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/dchoc/idead/isometric/IsometricTile;

    goto/16 :goto_0

    :cond_10
    move v2, v9

    move-object v5, v11

    move v6, v12

    goto :goto_6
.end method

.method public static getInteractableObjectByItem(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-object v3

    :cond_1
    invoke-static {p1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getObjectType(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v4

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    move v1, v2

    :goto_1
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {v4, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v5

    if-ne v5, p1, :cond_2

    check-cast v0, Lcom/dchoc/idead/objects/InteractiveObject;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/objects/InteractiveObject;->canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z

    move-result v5

    if-eqz v5, :cond_2

    sget-object v5, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v5, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v2, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    :goto_2
    move-object v3, v0

    goto :goto_0

    :cond_4
    move-object v0, v3

    goto :goto_2
.end method

.method public static getNeighborTile(Lcom/dchoc/idead/items/Item;II)Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 12

    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v1

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v1

    if-eq v1, v2, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->removeAllElements()V

    add-int/lit8 v1, p1, -0x1

    move v10, v1

    :goto_1
    add-int/lit8 v1, p1, 0x1

    if-gt v10, v1, :cond_5

    add-int/lit8 v1, p2, -0x1

    move v9, v1

    :goto_2
    add-int/lit8 v1, p2, 0x1

    if-gt v9, v1, :cond_4

    if-ne v10, p1, :cond_2

    if-eq v9, p2, :cond_3

    :cond_2
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1, v10, v9}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v11

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1, v10, v9}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    move v4, v2

    move v5, v2

    move v6, v2

    move v7, v3

    move v8, v3

    invoke-static/range {v0 .. v8}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;ZZZZZZZ)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v1, v11}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_3
    add-int/lit8 v1, v9, 0x1

    move v9, v1

    goto :goto_2

    :cond_4
    add-int/lit8 v1, v10, 0x1

    move v10, v1

    goto :goto_1

    :cond_5
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v3, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricTile;

    goto :goto_0
.end method

.method public static getObjectType(Lcom/dchoc/idead/items/Item;)I
    .locals 2

    const/4 v0, -0x1

    if-nez p0, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    check-cast p0, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-virtual {p0}, Lcom/dchoc/idead/items/DestructibleItem;->isZombie()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    goto :goto_0

    :sswitch_1
    const/4 v0, 0x4

    goto :goto_0

    :sswitch_2
    const/4 v0, 0x1

    goto :goto_0

    :sswitch_3
    const/4 v0, 0x5

    goto :goto_0

    :sswitch_4
    const/4 v0, 0x6

    goto :goto_0

    :sswitch_5
    const/4 v0, 0x0

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0x32 -> :sswitch_0
        0x93 -> :sswitch_5
        0x195 -> :sswitch_1
        0x345 -> :sswitch_2
        0x450 -> :sswitch_3
        0x62f -> :sswitch_4
    .end sparse-switch
.end method

.method public static getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    return-object v0
.end method

.method public static getPositionTypeXY(Lcom/dchoc/idead/isometric/IsometricObject;IIIIIIIIZZI)[I
    .locals 18

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getCamera()Lcom/dchoc/idead/isometric/Camera;

    move-result-object v1

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getScale()F

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    mul-float v6, v2, v5

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenY()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v1

    sub-float v1, v2, v1

    mul-float v7, v1, v5

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getCollision()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v8

    if-eqz v8, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v9

    const/4 v10, 0x6

    if-eq v9, v10, :cond_1

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v5

    float-to-int v3, v1

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v5

    float-to-int v4, v1

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v5

    float-to-int v2, v1

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v5

    float-to-int v1, v1

    :cond_0
    :goto_0
    int-to-float v2, v2

    sub-float v2, v6, v2

    float-to-int v2, v2

    shr-int/lit8 v5, v3, 0x1

    add-int v11, v2, v5

    int-to-float v1, v1

    sub-float v1, v7, v1

    float-to-int v1, v1

    shr-int/lit8 v5, v4, 0x1

    add-int v12, v1, v5

    sub-int v13, v11, v2

    sub-int v14, v12, v1

    const/16 v15, 0xa

    const/16 v16, 0xa

    const/4 v1, -0x1

    move/from16 v0, p11

    if-eq v0, v1, :cond_2

    const/16 v17, 0x1

    move/from16 v1, p11

    move/from16 v2, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-static/range {v1 .. v17}, Lcom/dchoc/idead/isometric/IsometricUtils;->checkPositionTypeXY(IIIIIIIIIIIIIIIIZ)Z

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    :goto_1
    return-object v1

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v8

    invoke-virtual {v8}, Lcom/dchoc/idead/items/Item;->getAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v8

    if-eqz v8, :cond_0

    const/4 v9, 0x0

    aget-object v9, v8, v9

    if-eqz v9, :cond_0

    const/4 v1, 0x0

    aget-object v1, v8, v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v5

    float-to-int v3, v1

    const/4 v1, 0x0

    aget-object v1, v8, v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v5

    float-to-int v4, v1

    const/4 v1, 0x0

    aget-object v1, v8, v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v5

    float-to-int v2, v1

    const/4 v1, 0x0

    aget-object v1, v8, v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v5

    float-to-int v1, v1

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    move/from16 v0, p1

    if-ne v0, v1, :cond_b

    const/4 v1, 0x0

    :goto_2
    const/4 v2, 0x3

    if-gt v1, v2, :cond_6

    if-eqz p10, :cond_3

    if-eqz p10, :cond_5

    if-eqz v1, :cond_3

    const/4 v2, 0x1

    if-ne v1, v2, :cond_5

    :cond_3
    if-eqz p9, :cond_4

    if-eqz p9, :cond_5

    const/4 v2, 0x2

    if-eq v1, v2, :cond_4

    const/4 v2, 0x3

    if-ne v1, v2, :cond_5

    :cond_4
    const/16 v17, 0x0

    move/from16 v2, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-static/range {v1 .. v17}, Lcom/dchoc/idead/isometric/IsometricUtils;->checkPositionTypeXY(IIIIIIIIIIIIIIIIZ)Z

    move-result v2

    if-eqz v2, :cond_5

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    goto :goto_1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    if-nez p10, :cond_7

    if-nez p10, :cond_9

    if-nez p9, :cond_9

    :cond_7
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-le v12, v1, :cond_8

    const/4 v1, 0x0

    const/16 v17, 0x1

    move/from16 v2, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-static/range {v1 .. v17}, Lcom/dchoc/idead/isometric/IsometricUtils;->checkPositionTypeXY(IIIIIIIIIIIIIIIIZ)Z

    :goto_3
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    goto/16 :goto_1

    :cond_8
    const/4 v1, 0x1

    const/16 v17, 0x1

    move/from16 v2, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-static/range {v1 .. v17}, Lcom/dchoc/idead/isometric/IsometricUtils;->checkPositionTypeXY(IIIIIIIIIIIIIIIIZ)Z

    goto :goto_3

    :cond_9
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-le v11, v1, :cond_a

    const/4 v1, 0x2

    const/16 v17, 0x1

    move/from16 v2, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-static/range {v1 .. v17}, Lcom/dchoc/idead/isometric/IsometricUtils;->checkPositionTypeXY(IIIIIIIIIIIIIIIIZ)Z

    goto :goto_3

    :cond_a
    const/4 v1, 0x3

    const/16 v17, 0x1

    move/from16 v2, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-static/range {v1 .. v17}, Lcom/dchoc/idead/isometric/IsometricUtils;->checkPositionTypeXY(IIIIIIIIIIIIIIIIZ)Z

    goto :goto_3

    :cond_b
    const/16 v17, 0x1

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-static/range {v1 .. v17}, Lcom/dchoc/idead/isometric/IsometricUtils;->checkPositionTypeXY(IIIIIIIIIIIIIIIIZ)Z

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    goto/16 :goto_1
.end method

.method public static getPositionTypeXY(Lcom/dchoc/idead/isometric/IsometricObject;IIIIIZZI)[I
    .locals 12

    const/4 v2, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v1, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    invoke-static/range {v0 .. v11}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPositionTypeXY(Lcom/dchoc/idead/isometric/IsometricObject;IIIIIIIIZZI)[I

    move-result-object v0

    return-object v0
.end method

.method public static getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 13

    const/4 v8, 0x1

    const/4 v0, 0x0

    const/4 v5, 0x0

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    const/16 v2, 0x32

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_2
    move v4, v8

    :goto_1
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getColumns()I

    move-result v1

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getRows()I

    move-result v2

    mul-int v12, v1, v2

    move v11, v5

    :goto_2
    if-ge v11, v12, :cond_0

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getColumns()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v5, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v1

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getRows()I

    move-result v2

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v5, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v2

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v3, v1, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v2

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v3

    move v6, v5

    move v7, v5

    move v9, v5

    move v10, v5

    invoke-static/range {v0 .. v10}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v2

    if-eqz v2, :cond_3

    move-object v0, v1

    goto :goto_0

    :sswitch_0
    move v4, v5

    goto :goto_1

    :sswitch_1
    move v4, v8

    move v8, v5

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v11, 0x1

    move v11, v1

    goto :goto_2

    :sswitch_data_0
    .sparse-switch
        0x71 -> :sswitch_1
        0x7bd -> :sswitch_0
        0x7bf -> :sswitch_0
        0x7c1 -> :sswitch_0
        0x7c3 -> :sswitch_0
        0x7c4 -> :sswitch_1
        0x7c5 -> :sswitch_1
        0x7c7 -> :sswitch_1
    .end sparse-switch
.end method

.method public static getScene()Lcom/dchoc/idead/isometric/IsometricScene;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    return-object v0
.end method

.method public static getTile(Lcom/dchoc/idead/items/Item;II)Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 18

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    move/from16 v0, p1

    move/from16 v1, p2

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v2

    const/16 v4, 0x32

    if-ne v2, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    :cond_0
    :goto_0
    const/4 v2, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v5

    const/4 v12, 0x0

    invoke-static/range {v2 .. v12}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    :goto_1
    return-object v3

    :sswitch_0
    const/4 v6, 0x0

    goto :goto_0

    :sswitch_1
    const/4 v10, 0x0

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    move v13, v2

    :goto_2
    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getColumns()I

    move-result v2

    sub-int v2, v2, p1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getRows()I

    move-result v3

    sub-int v3, v3, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ge v13, v2, :cond_7

    mul-int/lit8 v15, v13, 0x2

    sub-int v16, p1, v13

    sub-int v17, p2, v13

    const/4 v2, 0x0

    move v14, v2

    :goto_3
    if-ge v14, v15, :cond_3

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int v3, v17, v14

    move/from16 v0, v16

    invoke-virtual {v2, v0, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    const/4 v2, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v5

    const/4 v12, 0x0

    invoke-static/range {v2 .. v12}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v2

    if-nez v2, :cond_1

    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    move v14, v2

    :goto_4
    if-ge v14, v15, :cond_4

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int v3, v16, v14

    add-int v4, v17, v15

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    const/4 v2, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v5

    const/4 v12, 0x0

    invoke-static/range {v2 .. v12}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v2

    if-nez v2, :cond_1

    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto :goto_4

    :cond_4
    const/4 v2, 0x0

    move v14, v2

    :goto_5
    if-ge v14, v15, :cond_5

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int v3, v16, v15

    add-int v4, v17, v15

    sub-int/2addr v4, v14

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    const/4 v2, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v5

    const/4 v12, 0x0

    invoke-static/range {v2 .. v12}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v2

    if-nez v2, :cond_1

    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto :goto_5

    :cond_5
    const/4 v2, 0x0

    move v14, v2

    :goto_6
    if-ge v14, v15, :cond_6

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int v3, v16, v15

    sub-int/2addr v3, v14

    move/from16 v0, v17

    invoke-virtual {v2, v3, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    const/4 v2, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v5

    const/4 v12, 0x0

    invoke-static/range {v2 .. v12}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v2

    if-nez v2, :cond_1

    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto :goto_6

    :cond_6
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto/16 :goto_2

    :cond_7
    const/4 v3, 0x0

    goto/16 :goto_1

    :sswitch_data_0
    .sparse-switch
        0x71 -> :sswitch_1
        0x7bd -> :sswitch_0
        0x7bf -> :sswitch_0
        0x7c1 -> :sswitch_0
        0x7c3 -> :sswitch_0
        0x7c4 -> :sswitch_1
        0x7c5 -> :sswitch_1
        0x7c7 -> :sswitch_1
    .end sparse-switch
.end method

.method public static getTileAsSpiralSearch(Lcom/dchoc/idead/isometric/IsometricTile;IIIIZZ)Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 16

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v14

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v15

    move/from16 v12, p1

    :goto_0
    const/4 v1, 0x0

    move v13, v1

    :goto_1
    if-gt v13, v12, :cond_3

    if-eqz p5, :cond_1

    add-int v2, v14, v12

    mul-int v1, v13, p4

    add-int/2addr v1, v15

    add-int/lit8 v3, p4, -0x1

    add-int/2addr v1, v3

    :goto_2
    sget-object v3, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v3, v2, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    const/4 v1, 0x0

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v9, p6

    invoke-static/range {v1 .. v11}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_0
    :goto_3
    return-object v2

    :cond_1
    mul-int v1, v12, p3

    add-int v2, v14, v1

    mul-int v1, v13, p4

    add-int/2addr v1, v15

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v13, 0x1

    move v13, v1

    goto :goto_1

    :cond_3
    move v13, v12

    :goto_4
    neg-int v1, v12

    if-lt v13, v1, :cond_5

    if-eqz p5, :cond_4

    mul-int v1, v13, p3

    add-int/2addr v1, v14

    add-int/lit8 v2, p3, -0x1

    sub-int/2addr v1, v2

    add-int/lit8 v2, p1, -0x1

    sub-int v2, v1, v2

    mul-int v1, v12, p4

    add-int/2addr v1, v15

    add-int/lit8 v3, p4, -0x1

    add-int/2addr v1, v3

    :goto_5
    sget-object v3, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v3, v2, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    const/4 v1, 0x0

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v9, p6

    invoke-static/range {v1 .. v11}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v1

    if-nez v1, :cond_0

    add-int/lit8 v1, v13, -0x1

    move v13, v1

    goto :goto_4

    :cond_4
    mul-int v1, v13, p3

    add-int v2, v14, v1

    mul-int v1, v12, p4

    add-int/2addr v1, v15

    goto :goto_5

    :cond_5
    move v13, v12

    :goto_6
    neg-int v1, v12

    if-lt v13, v1, :cond_7

    if-eqz p5, :cond_6

    sub-int v1, v14, v12

    add-int/lit8 v2, p3, -0x1

    sub-int v2, v1, v2

    mul-int v1, v13, p4

    add-int/2addr v1, v15

    add-int/lit8 v3, p4, -0x1

    add-int/2addr v1, v3

    :goto_7
    sget-object v3, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v3, v2, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    const/4 v1, 0x0

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v9, p6

    invoke-static/range {v1 .. v11}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v1

    if-nez v1, :cond_0

    add-int/lit8 v1, v13, -0x1

    move v13, v1

    goto :goto_6

    :cond_6
    mul-int v1, v12, p3

    sub-int v2, v14, v1

    mul-int v1, v13, p4

    add-int/2addr v1, v15

    goto :goto_7

    :cond_7
    neg-int v1, v12

    move v13, v1

    :goto_8
    if-gt v13, v12, :cond_9

    if-eqz p5, :cond_8

    mul-int v1, v13, p3

    add-int/2addr v1, v14

    add-int/lit8 v2, p3, -0x1

    add-int/2addr v1, v2

    add-int/lit8 v2, p1, -0x1

    add-int/2addr v2, v1

    sub-int v1, v15, v12

    :goto_9
    sget-object v3, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v3, v2, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    const/4 v1, 0x0

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v9, p6

    invoke-static/range {v1 .. v11}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v1

    if-nez v1, :cond_0

    add-int/lit8 v1, v13, 0x1

    move v13, v1

    goto :goto_8

    :cond_8
    mul-int v1, v13, p3

    add-int v2, v14, v1

    mul-int v1, v12, p4

    sub-int v1, v15, v1

    goto :goto_9

    :cond_9
    neg-int v1, v12

    add-int/lit8 v1, v1, 0x1

    move v13, v1

    :goto_a
    if-gtz v13, :cond_b

    if-eqz p5, :cond_a

    mul-int v1, v12, p3

    add-int/2addr v1, v14

    add-int/lit8 v2, p3, -0x1

    sub-int/2addr v1, v2

    add-int/lit8 v2, p1, -0x1

    sub-int v2, v1, v2

    mul-int v1, v13, p4

    add-int/2addr v1, v15

    add-int/lit8 v3, p4, -0x1

    add-int/2addr v1, v3

    :goto_b
    sget-object v3, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v3, v2, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    const/4 v1, 0x0

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v9, p6

    invoke-static/range {v1 .. v11}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v1

    if-nez v1, :cond_0

    add-int/lit8 v1, v13, 0x1

    move v13, v1

    goto :goto_a

    :cond_a
    mul-int v1, v12, p3

    add-int v2, v14, v1

    mul-int v1, v13, p4

    add-int/2addr v1, v15

    goto :goto_b

    :cond_b
    add-int/lit8 v1, v12, 0x1

    move/from16 v0, p2

    if-le v1, v0, :cond_c

    const/4 v2, 0x0

    goto/16 :goto_3

    :cond_c
    move v12, v1

    goto/16 :goto_0
.end method

.method private static hideObjectsAt(II)V
    .locals 6

    const/4 v2, 0x1

    const/4 v0, 0x0

    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDGame;->getState()I

    move-result v1

    const/4 v3, 0x3

    if-ne v1, v3, :cond_1

    move v1, v2

    :goto_0
    sget-object v3, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v3, p0, p1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getObjects()Ljava/util/Vector;

    move-result-object v4

    move v3, v0

    :goto_1
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_3

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->isHiddenable()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->isFloor()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeZ()I

    move-result v5

    if-le v5, v2, :cond_0

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->isHighlighted()Z

    move-result v5

    if-eqz v5, :cond_2

    :cond_0
    :goto_2
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    :cond_1
    move v1, v0

    goto :goto_0

    :cond_2
    sget-object v5, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v5}, Lcom/dchoc/idead/isometric/IsometricScene;->getHiddenID()S

    move-result v5

    invoke-virtual {v0, v5}, Lcom/dchoc/idead/isometric/IsometricObject;->setHiddenId(S)V

    goto :goto_2

    :cond_3
    return-void
.end method

.method public static hideObjectsWithSpiralSearch(Lcom/dchoc/idead/isometric/IsometricTile;II)V
    .locals 7

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v4

    move v0, p1

    :cond_0
    move v1, v2

    :goto_0
    if-gt v1, v0, :cond_1

    add-int v5, v3, v0

    add-int v6, v4, v1

    invoke-static {v5, v6}, Lcom/dchoc/idead/isometric/IsometricUtils;->hideObjectsAt(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_1
    neg-int v5, v0

    if-lt v1, v5, :cond_2

    add-int v5, v3, v1

    add-int/lit8 v6, p1, -0x1

    sub-int/2addr v5, v6

    add-int v6, v4, v0

    invoke-static {v5, v6}, Lcom/dchoc/idead/isometric/IsometricUtils;->hideObjectsAt(II)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    :cond_2
    move v1, v0

    :goto_2
    if-lt v1, v2, :cond_3

    sub-int v5, v3, v0

    add-int v6, v4, v1

    invoke-static {v5, v6}, Lcom/dchoc/idead/isometric/IsometricUtils;->hideObjectsAt(II)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    if-le v0, p2, :cond_0

    return-void
.end method

.method public static init(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 2

    sput-object p0, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smVector:Ljava/util/Vector;

    const/4 v0, 0x3

    new-array v0, v0, [I

    sput-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smPositionTypeXY:[I

    const v0, 0x10019

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    add-int/2addr v0, v1

    sput v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smTopBorder:I

    const v0, 0x10074

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    const/16 v1, 0x63

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int/2addr v0, v1

    sput v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smBottomBorder:I

    return-void
.end method

.method public static isInside(FF[F)Z
    .locals 12

    const/4 v11, 0x0

    const/4 v1, 0x0

    if-nez p2, :cond_1

    :cond_0
    :goto_0
    return v1

    :cond_1
    move v0, v1

    :goto_1
    array-length v2, p2

    if-ge v0, v2, :cond_0

    aget v2, p2, v0

    add-int/lit8 v3, v0, 0x1

    aget v3, p2, v3

    add-int/lit8 v4, v0, 0x2

    aget v4, p2, v4

    add-int/lit8 v5, v0, 0x3

    aget v5, p2, v5

    add-int/lit8 v6, v0, 0x4

    aget v6, p2, v6

    add-int/lit8 v7, v0, 0x5

    aget v7, p2, v7

    sub-float v8, p1, v3

    sub-float v9, v4, v2

    mul-float/2addr v8, v9

    sub-float v9, p0, v2

    sub-float v10, v5, v3

    mul-float/2addr v9, v10

    sub-float/2addr v8, v9

    sub-float v9, p1, v7

    sub-float/2addr v2, v6

    mul-float/2addr v2, v9

    sub-float v9, p0, v6

    sub-float/2addr v3, v7

    mul-float/2addr v3, v9

    sub-float/2addr v2, v3

    sub-float v3, p1, v5

    sub-float/2addr v6, v4

    mul-float/2addr v3, v6

    sub-float v4, p0, v4

    sub-float v5, v7, v5

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    mul-float v4, v8, v3

    cmpl-float v4, v4, v11

    if-lez v4, :cond_2

    mul-float/2addr v2, v3

    cmpl-float v2, v2, v11

    if-lez v2, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v0, 0x6

    goto :goto_1
.end method

.method public static isPositionValidAt(FFLcom/dchoc/idead/items/Item;Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 11

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez p2, :cond_1

    :cond_0
    :goto_0
    return v5

    :cond_1
    invoke-virtual {p2}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v1, 0x450

    if-ne v0, v1, :cond_2

    move v10, v5

    move v8, v5

    :goto_1
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-eqz v1, :cond_0

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v2

    :goto_2
    if-eqz p3, :cond_4

    invoke-virtual {p3}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v3

    :goto_3
    move-object v0, p3

    move v6, v5

    move v7, v5

    move v9, v5

    invoke-static/range {v0 .. v10}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    move v5, v4

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v1, 0x195

    if-ne v0, v1, :cond_5

    invoke-virtual {p2}, Lcom/dchoc/idead/items/Item;->getLayer()I

    move-result v0

    if-ne v0, v4, :cond_5

    move v10, v4

    move v8, v5

    goto :goto_1

    :cond_3
    invoke-virtual {p2}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v2

    goto :goto_2

    :cond_4
    invoke-virtual {p2}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v3

    goto :goto_3

    :cond_5
    move v10, v5

    move v8, v4

    goto :goto_1
.end method

.method public static isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;IIZZZZZZZ)Z
    .locals 14

    if-nez p1, :cond_0

    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x1

    move/from16 v0, p2

    if-ne v0, v1, :cond_1

    const/4 v1, 0x1

    move/from16 v0, p3

    if-ne v0, v1, :cond_1

    move-object v1, p0

    move-object v2, p1

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    invoke-static/range {v1 .. v9}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;ZZZZZZZ)Z

    move-result v1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v12

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v13

    const/4 v1, 0x0

    move v11, v1

    :goto_1
    move/from16 v0, p2

    if-ge v11, v0, :cond_4

    const/4 v1, 0x0

    move v10, v1

    :goto_2
    move/from16 v0, p3

    if-ge v10, v0, :cond_3

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int v2, v12, v11

    sub-int v3, v13, v10

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    move-object v1, p0

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    invoke-static/range {v1 .. v9}, Lcom/dchoc/idead/isometric/IsometricUtils;->isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;ZZZZZZZ)Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    add-int/lit8 v1, v10, 0x1

    move v10, v1

    goto :goto_2

    :cond_3
    add-int/lit8 v1, v11, 0x1

    move v11, v1

    goto :goto_1

    :cond_4
    const/4 v1, 0x1

    goto :goto_0
.end method

.method public static isValidTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricTile;ZZZZZZZ)Z
    .locals 7

    const/4 v3, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lcom/dchoc/idead/isometric/IsometricTile;->isValid(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return v2

    :cond_1
    if-nez p2, :cond_2

    if-nez p2, :cond_8

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->isAccessible()Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_2
    move v6, v3

    :goto_1
    if-nez p7, :cond_3

    if-nez p7, :cond_9

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->hasZombie()Z

    move-result v0

    if-nez v0, :cond_9

    :cond_3
    move v5, v3

    :goto_2
    if-nez p8, :cond_4

    if-nez p8, :cond_a

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->hasPlayer()Z

    move-result v0

    if-nez v0, :cond_a

    :cond_4
    move v4, v3

    :goto_3
    if-nez p3, :cond_5

    if-nez p3, :cond_b

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->getFence()Lcom/dchoc/idead/objects/FenceObject;

    move-result-object v0

    if-ne v0, p0, :cond_b

    :cond_5
    move v1, v3

    :goto_4
    if-nez p4, :cond_6

    if-nez p4, :cond_c

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->hasCrop()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->getCrop()Lcom/dchoc/idead/objects/FarmingObject;

    move-result-object v0

    if-ne v0, p0, :cond_c

    :cond_6
    move v0, v3

    :goto_5
    if-eqz v6, :cond_0

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    if-eqz v5, :cond_0

    if-eqz v4, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->getObjects()Ljava/util/Vector;

    move-result-object v4

    move v1, v2

    :goto_6
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_e

    invoke-virtual {v4, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_7

    if-eq v0, p0, :cond_7

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->isFloor()Z

    move-result v5

    if-eqz v5, :cond_d

    if-eqz p6, :cond_d

    :cond_7
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_6

    :cond_8
    move v6, v2

    goto :goto_1

    :cond_9
    move v5, v2

    goto :goto_2

    :cond_a
    move v4, v2

    goto :goto_3

    :cond_b
    move v1, v2

    goto :goto_4

    :cond_c
    move v0, v2

    goto :goto_5

    :cond_d
    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v5

    const/4 v6, 0x4

    if-eq v5, v6, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v5, 0x3

    if-ne v0, v5, :cond_7

    if-nez p5, :cond_7

    goto/16 :goto_0

    :cond_e
    move v2, v3

    goto/16 :goto_0
.end method

.method public static removeObjectFromTile(Lcom/dchoc/idead/isometric/IsometricTile;Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 10

    const/4 v1, 0x0

    if-nez p0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v4

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v5

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v6

    move v2, v1

    :goto_0
    if-ge v2, v5, :cond_0

    move v0, v1

    :goto_1
    if-ge v0, v6, :cond_2

    sget-object v7, Lcom/dchoc/idead/isometric/IsometricUtils;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int v8, v3, v2

    sub-int v9, v4, v0

    invoke-virtual {v7, v8, v9}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v7

    invoke-virtual {v7, p1}, Lcom/dchoc/idead/isometric/IsometricTile;->removeObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0
.end method
