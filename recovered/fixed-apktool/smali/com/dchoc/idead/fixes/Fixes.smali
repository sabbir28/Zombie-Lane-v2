.class public Lcom/dchoc/idead/fixes/Fixes;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fixMissingCharacters()V
    .locals 5

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatars()Ljava/util/Vector;

    move-result-object v3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/AvatarDescription;

    invoke-virtual {v2, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer(Lcom/dchoc/idead/player/AvatarDescription;)Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v0

    const/4 v4, 0x1

    invoke-static {v0, v4}, Lcom/dchoc/idead/player/PlayerProfile;->addAvatar(IZ)V

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method
