.class public Lcom/dchoc/hud/PaperDoll;
.super Ljava/lang/Object;


# static fields
.field public static final GENDER_DOG:I = 0x2

.field public static final GENDER_FEMALE:I = 0x1

.field public static final GENDER_MALE:I

.field private static smBody:[Lcom/dchoc/spriteobject/SpriteObject;

.field private static smCollisionPloygonMirrored:[Lcom/dchoc/spriteobject/SpriteObject;

.field private static smCollisionPolygon:[Lcom/dchoc/spriteobject/SpriteObject;

.field private static smCurrentAvatar:Lcom/dchoc/idead/player/AvatarDescription;

.field private static smCurrentGender:I

.field private static smEyes:[Lcom/dchoc/spriteobject/SpriteObject;

.field private static smHands:[Lcom/dchoc/spriteobject/SpriteObject;

.field private static smMouth:[Lcom/dchoc/spriteobject/SpriteObject;

.field private static smSparkle:[Lcom/dchoc/spriteobject/SpriteObject;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static drawHands(Lcom/dchoc/idead/player/AvatarDescription;IIZ)V
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    const v6, -0x7f7f80

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_5

    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smHands:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v3, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v2, v2, v3

    if-eqz v2, :cond_0

    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smHands:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v3, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v2, v2, v3

    invoke-virtual {v2, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    :cond_0
    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smCurrentAvatar:Lcom/dchoc/idead/player/AvatarDescription;

    invoke-virtual {v2}, Lcom/dchoc/idead/player/AvatarDescription;->getWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v3

    const/16 v4, 0x31

    if-eq v3, v4, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v3

    const/16 v4, 0x816

    if-eq v3, v4, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v3

    const/16 v4, 0x7aa

    if-eq v3, v4, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v3

    const/16 v4, 0x842

    if-eq v3, v4, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v3

    const/16 v4, 0x98

    if-eq v3, v4, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v3

    const/16 v4, 0x7a7

    if-eq v3, v4, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v2

    const/16 v3, 0x7ac

    if-ne v2, v3, :cond_2

    :cond_1
    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smHands:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v3, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v2, v2, v3

    if-eqz v2, :cond_2

    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smHands:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v3, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v2, v2, v3

    invoke-virtual {v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    :cond_2
    const/16 v2, 0x84b

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/player/AvatarDescription;->getItem(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v3

    if-eq v3, v6, :cond_3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v3

    invoke-static {v3}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    :cond_3
    sget-object v3, Lcom/dchoc/hud/PaperDoll;->smHands:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v4, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v3, v3, v4

    if-eqz v3, :cond_4

    sget-object v3, Lcom/dchoc/hud/PaperDoll;->smHands:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v4, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v3, v3, v4

    int-to-float v4, p1

    int-to-float v5, p2

    if-eqz p3, :cond_6

    :goto_0
    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_4
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v0

    if-eq v0, v6, :cond_5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_5
    return-void

    :cond_6
    move v0, v1

    goto :goto_0
.end method

.method public static drawPaperdoll(IILcom/dchoc/idead/player/AvatarDescription;Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/dchoc/hud/PaperDoll;->drawPaperdoll(IILcom/dchoc/idead/player/AvatarDescription;ZLcom/dchoc/spriteobject/SpriteObject;)V

    return-void
.end method

.method public static drawPaperdoll(IILcom/dchoc/idead/player/AvatarDescription;ZLcom/dchoc/spriteobject/SpriteObject;)V
    .locals 10

    if-nez p2, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    if-eqz p3, :cond_a

    const/4 v0, 0x1

    move v1, v0

    :goto_1
    invoke-static {p2}, Lcom/dchoc/hud/PaperDoll;->setAvatar(Lcom/dchoc/idead/player/AvatarDescription;)V

    const/16 v0, 0x84b

    invoke-virtual {p2, v0}, Lcom/dchoc/idead/player/AvatarDescription;->getItem(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v0

    const v2, -0x7f7f80

    if-eq v0, v2, :cond_2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-virtual {v6}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    :cond_2
    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    if-eqz v0, :cond_3

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    int-to-float v2, p0

    int-to-float v3, p1

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_3
    if-eqz v6, :cond_4

    invoke-virtual {v6}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v0

    const v2, -0x7f7f80

    if-eq v0, v2, :cond_4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_4
    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smSparkle:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    if-eqz v0, :cond_5

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smSparkle:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->getTimer()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smSparkle:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    int-to-float v2, p0

    int-to-float v3, p1

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_5
    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smMouth:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    if-eqz v0, :cond_6

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smMouth:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->getTimer()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smMouth:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    int-to-float v2, p0

    int-to-float v3, p1

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_6
    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smEyes:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    if-eqz v0, :cond_7

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smEyes:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->getTimer()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smEyes:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    int-to-float v2, p0

    int-to-float v3, p1

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_7
    invoke-virtual {p2}, Lcom/dchoc/idead/player/AvatarDescription;->getItems()Ljava/util/Vector;

    move-result-object v7

    const/4 v4, 0x0

    const/4 v3, 0x0

    const/4 v0, 0x0

    move v2, v0

    :goto_2
    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_15

    invoke-virtual {v7, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getGender()I

    move-result v5

    invoke-virtual {p2}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v8

    if-ne v5, v8, :cond_b

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getSubType()I

    move-result v5

    const/16 v8, 0x844

    if-ne v5, v8, :cond_b

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getID()I

    move-result v5

    const/16 v8, 0x1c

    if-eq v5, v8, :cond_b

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getID()I

    move-result v5

    const/16 v8, 0x25

    if-eq v5, v8, :cond_b

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getIconAnimationID()I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    if-eqz v2, :cond_8

    int-to-float v3, p0

    int-to-float v4, p1

    invoke-virtual {v2, v3, v4, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_8
    const/4 v2, 0x1

    move v4, v2

    move-object v5, v0

    :goto_3
    if-nez v4, :cond_d

    const/4 v0, 0x0

    move v2, v0

    :goto_4
    sget-object v0, Lcom/dchoc/idead/items/AvatarItem;->DRAWING_ORDER:[I

    array-length v0, v0

    if-ge v2, v0, :cond_d

    const/4 v0, 0x0

    move v3, v0

    :goto_5
    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_c

    invoke-virtual {v7, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getGender()I

    move-result v8

    invoke-virtual {p2}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v9

    if-ne v8, v9, :cond_9

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getSubType()I

    move-result v8

    sget-object v9, Lcom/dchoc/idead/items/AvatarItem;->DRAWING_ORDER:[I

    aget v9, v9, v2

    if-ne v8, v9, :cond_9

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getIconAnimationID()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_9

    int-to-float v8, p0

    int-to-float v9, p1

    invoke-virtual {v0, v8, v9, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_9
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_5

    :cond_a
    const/4 v0, 0x0

    move v1, v0

    goto/16 :goto_1

    :cond_b
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_2

    :cond_c
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_4

    :cond_d
    if-eqz v6, :cond_e

    invoke-virtual {v6}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v0

    const v2, -0x7f7f80

    if-eq v0, v2, :cond_e

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-virtual {v6}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    :cond_e
    if-eqz v4, :cond_f

    if-eqz v5, :cond_10

    invoke-virtual {v5}, Lcom/dchoc/idead/items/AvatarItem;->getID()I

    move-result v0

    const/16 v2, 0x8a2

    if-eq v0, v2, :cond_f

    invoke-virtual {v5}, Lcom/dchoc/idead/items/AvatarItem;->getID()I

    move-result v0

    const/16 v2, 0x8a5

    if-ne v0, v2, :cond_10

    :cond_f
    invoke-static {p2, p0, p1, p3}, Lcom/dchoc/hud/PaperDoll;->drawHands(Lcom/dchoc/idead/player/AvatarDescription;IIZ)V

    :cond_10
    if-eqz v6, :cond_11

    invoke-virtual {v6}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v0

    const v2, -0x7f7f80

    if-eq v0, v2, :cond_11

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_11
    sget v0, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    if-nez p4, :cond_13

    invoke-virtual {p2}, Lcom/dchoc/idead/player/AvatarDescription;->getWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getPaperdollAnimation()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    array-length v3, v0

    if-ge v2, v3, :cond_12

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v2, v0, v2

    if-eqz v2, :cond_12

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v2, v0, v2

    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->getTimer()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    int-to-float v2, p0

    int-to-float v3, p1

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_12
    :goto_6
    sget-boolean v0, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v1, :cond_14

    const v1, 0xff00

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    add-int/2addr v0, p0

    add-int v1, p1, v2

    invoke-static {v0, v1, v3, v4}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    goto/16 :goto_0

    :cond_13
    int-to-float v0, p0

    int-to-float v2, p1

    invoke-virtual {p4, v0, v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    goto :goto_6

    :cond_14
    const/4 v5, 0x1

    if-ne v1, v5, :cond_0

    const/high16 v1, 0xff0000

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    sub-int v0, p0, v0

    sub-int/2addr v0, v3

    sub-int v1, p1, v2

    sub-int/2addr v1, v4

    invoke-static {v0, v1, v3, v4}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    goto/16 :goto_0

    :cond_15
    move-object v5, v4

    move v4, v3

    goto/16 :goto_3
.end method

.method public static drawPaperdollByLegs(IILcom/dchoc/idead/player/AvatarDescription;Z)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, p1, p2, p3, v0}, Lcom/dchoc/hud/PaperDoll;->drawPaperdollByLegs(IILcom/dchoc/idead/player/AvatarDescription;ZF)V

    return-void
.end method

.method public static drawPaperdollByLegs(IILcom/dchoc/idead/player/AvatarDescription;ZF)V
    .locals 4

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v0, 0x0

    invoke-virtual {p2}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :goto_0
    if-eqz p3, :cond_0

    int-to-float v1, p0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p4

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p4

    add-float/2addr v1, v2

    float-to-int v1, v1

    int-to-float v2, p1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p4

    sub-float/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p4

    sub-float v0, v2, v0

    float-to-int v0, v0

    :goto_1
    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {p4, p4}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    invoke-static {v1, v0, p2, p3}, Lcom/dchoc/hud/PaperDoll;->drawPaperdoll(IILcom/dchoc/idead/player/AvatarDescription;Z)V

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    return-void

    :sswitch_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/hud/PaperDoll;->getBodyBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    goto :goto_0

    :sswitch_1
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/dchoc/hud/PaperDoll;->getBodyBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    goto :goto_0

    :sswitch_2
    const/4 v0, 0x2

    invoke-static {v0}, Lcom/dchoc/hud/PaperDoll;->getBodyBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    goto :goto_0

    :cond_0
    int-to-float v1, p0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p4

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p4

    sub-float/2addr v1, v2

    float-to-int v1, v1

    int-to-float v2, p1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p4

    sub-float/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p4

    sub-float v0, v2, v0

    float-to-int v0, v0

    goto :goto_1

    :sswitch_data_0
    .sparse-switch
        0x2b -> :sswitch_2
        0x781 -> :sswitch_0
        0x782 -> :sswitch_1
    .end sparse-switch
.end method

.method public static getBodyAnimHeight(I)I
    .locals 1

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getBodyAnimWidth(I)I
    .locals 1

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getBodyBox(I)Lcom/dchoc/spriteobject/CollisionBox;
    .locals 2

    const/4 v1, 0x0

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p0

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p0

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getCollisionPolygon(Z)[F
    .locals 2

    if-eqz p0, :cond_0

    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smCollisionPloygonMirrored:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v1, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionPolygon()[F

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/dchoc/hud/PaperDoll;->smCollisionPolygon:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v1, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionPolygon()[F

    move-result-object v0

    goto :goto_0
.end method

.method public static init()V
    .locals 7

    const/4 v6, 0x0

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v1, 0x0

    new-array v0, v5, [Lcom/dchoc/spriteobject/SpriteObject;

    const v2, 0x10a00

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v1

    const v2, 0x114d5

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v3

    const v2, 0x11ae6

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v4

    sput-object v0, Lcom/dchoc/hud/PaperDoll;->smCollisionPolygon:[Lcom/dchoc/spriteobject/SpriteObject;

    new-array v0, v5, [Lcom/dchoc/spriteobject/SpriteObject;

    const v2, 0x12432

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v1

    const v2, 0x1242e

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v3

    const v2, 0x1242a

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v4

    sput-object v0, Lcom/dchoc/hud/PaperDoll;->smCollisionPloygonMirrored:[Lcom/dchoc/spriteobject/SpriteObject;

    new-array v0, v5, [Lcom/dchoc/spriteobject/SpriteObject;

    const v2, 0x10342

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v1

    const v2, 0x11584

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v3

    const v2, 0x11b1a

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v4

    sput-object v0, Lcom/dchoc/hud/PaperDoll;->smBody:[Lcom/dchoc/spriteobject/SpriteObject;

    new-array v0, v5, [Lcom/dchoc/spriteobject/SpriteObject;

    const v2, 0x10355

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v1

    const v2, 0x114b7

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v3

    aput-object v6, v0, v4

    sput-object v0, Lcom/dchoc/hud/PaperDoll;->smSparkle:[Lcom/dchoc/spriteobject/SpriteObject;

    new-array v0, v5, [Lcom/dchoc/spriteobject/SpriteObject;

    const v2, 0x10337

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v1

    const v2, 0x11556

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v3

    aput-object v6, v0, v4

    sput-object v0, Lcom/dchoc/hud/PaperDoll;->smHands:[Lcom/dchoc/spriteobject/SpriteObject;

    new-array v0, v5, [Lcom/dchoc/spriteobject/SpriteObject;

    const v2, 0x1033b

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v1

    const v2, 0x114b7

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v3

    aput-object v6, v0, v4

    sput-object v0, Lcom/dchoc/hud/PaperDoll;->smMouth:[Lcom/dchoc/spriteobject/SpriteObject;

    new-array v0, v5, [Lcom/dchoc/spriteobject/SpriteObject;

    const v2, 0x10365

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v1

    const v2, 0x114e3

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v0, v3

    aput-object v6, v0, v4

    sput-object v0, Lcom/dchoc/hud/PaperDoll;->smEyes:[Lcom/dchoc/spriteobject/SpriteObject;

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smSparkle:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smSparkle:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v2, v2, v0

    if-eqz v2, :cond_0

    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smSparkle:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v2, v2, v0

    const/4 v3, -0x1

    invoke-virtual {v2, v1, v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_1
    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smEyes:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v2, v2

    if-ge v0, v2, :cond_3

    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smEyes:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v2, v2, v0

    if-eqz v2, :cond_2

    sget-object v2, Lcom/dchoc/hud/PaperDoll;->smEyes:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v2, v2, v0

    const/4 v3, -0x1

    invoke-virtual {v2, v1, v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static setAvatar(Lcom/dchoc/idead/player/AvatarDescription;)V
    .locals 1

    sput-object p0, Lcom/dchoc/hud/PaperDoll;->smCurrentAvatar:Lcom/dchoc/idead/player/AvatarDescription;

    invoke-virtual {p0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :goto_0
    return-void

    :sswitch_0
    const/4 v0, 0x0

    sput v0, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    goto :goto_0

    :sswitch_1
    const/4 v0, 0x1

    sput v0, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    goto :goto_0

    :sswitch_2
    const/4 v0, 0x2

    sput v0, Lcom/dchoc/hud/PaperDoll;->smCurrentGender:I

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0x2b -> :sswitch_2
        0x781 -> :sswitch_0
        0x782 -> :sswitch_1
    .end sparse-switch
.end method
