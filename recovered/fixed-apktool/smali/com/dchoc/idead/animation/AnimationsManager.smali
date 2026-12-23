.class public Lcom/dchoc/idead/animation/AnimationsManager;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_SHARED_ANIMATIONS_CAPACITY:I = 0x40

.field private static mTimer:I

.field private static smSharedAnimations:Lcom/dchoc/collection/HashTable2;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getTimer()I
    .locals 1

    sget v0, Lcom/dchoc/idead/animation/AnimationsManager;->mTimer:I

    return v0
.end method

.method public static init()V
    .locals 2

    new-instance v0, Lcom/dchoc/collection/HashTable2;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Lcom/dchoc/collection/HashTable2;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/animation/AnimationsManager;->smSharedAnimations:Lcom/dchoc/collection/HashTable2;

    return-void
.end method

.method public static load(I)Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    return-object v0
.end method

.method public static load(II)Lcom/dchoc/spriteobject/SpriteObject;
    .locals 2

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, p1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(IZI)V

    goto :goto_0
.end method

.method public static load([I)[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load([II)[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    return-object v0
.end method

.method public static load([II)[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 3

    if-nez p0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    array-length v0, p0

    new-array v1, v0, [Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v0, 0x0

    :goto_1
    array-length v2, p0

    if-ge v0, v2, :cond_1

    aget v2, p0, v0

    invoke-static {v2, p1}, Lcom/dchoc/idead/animation/AnimationsManager;->load(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    move-object v0, v1

    goto :goto_0
.end method

.method public static loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    return-object v0
.end method

.method public static loadShared(II)Lcom/dchoc/spriteobject/SpriteObject;
    .locals 2

    sget-object v0, Lcom/dchoc/idead/animation/AnimationsManager;->smSharedAnimations:Lcom/dchoc/collection/HashTable2;

    invoke-virtual {v0, p0}, Lcom/dchoc/collection/HashTable2;->getNode(I)Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    check-cast v0, Lcom/dchoc/collection/HashTableNode2;

    if-nez v0, :cond_1

    invoke-static {p0, p1}, Lcom/dchoc/idead/animation/AnimationsManager;->load(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    sget-object v1, Lcom/dchoc/idead/animation/AnimationsManager;->smSharedAnimations:Lcom/dchoc/collection/HashTable2;

    invoke-virtual {v1, p0, v0}, Lcom/dchoc/collection/HashTable2;->add(ILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    check-cast v0, Lcom/dchoc/collection/HashTableNode2;

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode2;->increaseReferences()V

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode2;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0
.end method

.method public static loadShared([I)[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared([II)[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    return-object v0
.end method

.method public static loadShared([II)[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 3

    if-nez p0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    array-length v0, p0

    new-array v1, v0, [Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v0, 0x0

    :goto_1
    array-length v2, p0

    if-ge v0, v2, :cond_1

    aget v2, p0, v0

    invoke-static {v2, p1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    move-object v0, v1

    goto :goto_0
.end method

.method public static logicUpdate(I)I
    .locals 1

    sget v0, Lcom/dchoc/idead/animation/AnimationsManager;->mTimer:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/animation/AnimationsManager;->mTimer:I

    const/4 v0, 0x0

    return v0
.end method

.method public static unload(Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 0

    if-nez p0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    goto :goto_0
.end method

.method public static unload([Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 2

    if-nez p0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_0

    aget-object v1, p0, v0

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->unload(Lcom/dchoc/spriteobject/SpriteObject;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static unloadShared(ILcom/dchoc/spriteobject/SpriteObject;)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/idead/animation/AnimationsManager;->smSharedAnimations:Lcom/dchoc/collection/HashTable2;

    invoke-virtual {v0, p0}, Lcom/dchoc/collection/HashTable2;->getNode(I)Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    check-cast v0, Lcom/dchoc/collection/HashTableNode2;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode2;->decreaseReferences()V

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTableNode2;->getReferences()S

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    sget-object v0, Lcom/dchoc/idead/animation/AnimationsManager;->smSharedAnimations:Lcom/dchoc/collection/HashTable2;

    invoke-virtual {v0, p0}, Lcom/dchoc/collection/HashTable2;->remove(I)V

    goto :goto_0
.end method

.method public static unloadShared([I[Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 3

    if-eqz p1, :cond_0

    if-nez p0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    aget v1, p0, v0

    aget-object v2, p1, v0

    invoke-static {v1, v2}, Lcom/dchoc/idead/animation/AnimationsManager;->unloadShared(ILcom/dchoc/spriteobject/SpriteObject;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
