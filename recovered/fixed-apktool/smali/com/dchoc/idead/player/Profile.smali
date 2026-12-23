.class public Lcom/dchoc/idead/player/Profile;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_AVATARS_CAPACITY:I = 0x3

.field public static final TYPE_NEIGHBOR:I = 0x786

.field public static final TYPE_PLAYER:I = 0x0

.field public static final TYPE_ROB:I = 0x9d2


# instance fields
.field protected mActiveAvatar:I

.field protected mAvatars:Ljava/util/Vector;

.field protected mFacebookID:Ljava/lang/String;

.field protected mGameCenterID:Ljava/lang/String;

.field protected mLevel:I

.field protected mName:Ljava/lang/String;

.field protected mPictureUrl:Ljava/lang/String;

.field protected mType:I

.field private mUpdated:Z

.field protected mUserID:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 4

    const/4 v3, 0x0

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/player/Profile;->mName:Ljava/lang/String;

    iput p2, p0, Lcom/dchoc/idead/player/Profile;->mType:I

    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    iput v3, p0, Lcom/dchoc/idead/player/Profile;->mActiveAvatar:I

    iput-object v2, p0, Lcom/dchoc/idead/player/Profile;->mFacebookID:Ljava/lang/String;

    iput-object v2, p0, Lcom/dchoc/idead/player/Profile;->mGameCenterID:Ljava/lang/String;

    iput-object v2, p0, Lcom/dchoc/idead/player/Profile;->mUserID:Ljava/lang/String;

    iput-object v2, p0, Lcom/dchoc/idead/player/Profile;->mPictureUrl:Ljava/lang/String;

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/idead/player/Profile;->mLevel:I

    iput-boolean v3, p0, Lcom/dchoc/idead/player/Profile;->mUpdated:Z

    return-void
.end method


# virtual methods
.method public addAvatar(Lcom/dchoc/idead/player/AvatarDescription;)V
    .locals 3

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/player/Profile;->getActiveWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    invoke-virtual {p1}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v1

    const/16 v2, 0x2b

    if-eq v1, v2, :cond_1

    invoke-virtual {p1, v0}, Lcom/dchoc/idead/player/AvatarDescription;->equipWeapon(Lcom/dchoc/idead/items/WeaponItem;)V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    iget v1, p0, Lcom/dchoc/idead/player/Profile;->mActiveAvatar:I

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/AvatarDescription;

    goto :goto_0
.end method

.method public getActiveWeapon()Lcom/dchoc/idead/items/WeaponItem;
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/player/Profile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/AvatarDescription;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v2

    if-ne v2, p1, :cond_0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public getAvatarByGender(I)Lcom/dchoc/idead/player/AvatarDescription;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/AvatarDescription;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v2

    if-ne v2, p1, :cond_0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public getAvatars()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    return-object v0
.end method

.method public getFacebookID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mFacebookID:Ljava/lang/String;

    return-object v0
.end method

.method public getGameCenterID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mGameCenterID:Ljava/lang/String;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/Profile;->mLevel:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/Profile;->mType:I

    return v0
.end method

.method public getUserID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mUserID:Ljava/lang/String;

    return-object v0
.end method

.method public isUpdated()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/player/Profile;->mUpdated:Z

    return v0
.end method

.method public load(Lcom/dchoc/toolkit/DChocByteArray;)Z
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readUTF()Ljava/lang/String;

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readUTF()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    iput-object v2, p0, Lcom/dchoc/idead/player/Profile;->mName:Ljava/lang/String;

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readUTF()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    iput-object v2, p0, Lcom/dchoc/idead/player/Profile;->mPictureUrl:Ljava/lang/String;

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readUTF()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    iput-object v2, p0, Lcom/dchoc/idead/player/Profile;->mUserID:Ljava/lang/String;

    :cond_2
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readUTF()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    iput-object v2, p0, Lcom/dchoc/idead/player/Profile;->mFacebookID:Ljava/lang/String;

    :cond_3
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readUTF()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    iput-object v2, p0, Lcom/dchoc/idead/player/Profile;->mGameCenterID:Ljava/lang/String;

    :cond_4
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/dchoc/idead/player/Profile;->mUpdated:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v2

    iput v2, p0, Lcom/dchoc/idead/player/Profile;->mLevel:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v2

    iput v2, p0, Lcom/dchoc/idead/player/Profile;->mActiveAvatar:I

    iget-object v2, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->removeAllElements()V

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v3

    move v2, v1

    :goto_0
    if-ge v2, v3, :cond_5

    new-instance v4, Lcom/dchoc/idead/player/AvatarDescription;

    invoke-direct {v4, p1}, Lcom/dchoc/idead/player/AvatarDescription;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    iget-object v5, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v5, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/EOFException;->printStackTrace()V

    move v0, v1

    :cond_5
    return v0
.end method

.method public removeAvatars()V
    .locals 2

    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    return-void
.end method

.method public resetUpdated()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/player/Profile;->mUpdated:Z

    return-void
.end method

.method public save()Lcom/dchoc/toolkit/DChocByteArray;
    .locals 4

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForWriting()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->getVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeUTF(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mName:Ljava/lang/String;

    if-eqz v0, :cond_5

    move v0, v1

    :goto_0
    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mName:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeUTF(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mPictureUrl:Ljava/lang/String;

    if-eqz v0, :cond_6

    move v0, v1

    :goto_1
    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mPictureUrl:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mPictureUrl:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeUTF(Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mUserID:Ljava/lang/String;

    if-eqz v0, :cond_7

    move v0, v1

    :goto_2
    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mUserID:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mUserID:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeUTF(Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mFacebookID:Ljava/lang/String;

    if-eqz v0, :cond_8

    move v0, v1

    :goto_3
    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mFacebookID:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mFacebookID:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeUTF(Ljava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mGameCenterID:Ljava/lang/String;

    if-eqz v0, :cond_9

    :goto_4
    invoke-virtual {v3, v1}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mGameCenterID:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mGameCenterID:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeUTF(Ljava/lang/String;)V

    :cond_4
    iget v0, p0, Lcom/dchoc/idead/player/Profile;->mLevel:I

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    iget v0, p0, Lcom/dchoc/idead/player/Profile;->mActiveAvatar:I

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    :goto_5
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_a

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/AvatarDescription;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/player/AvatarDescription;->saveData(Lcom/dchoc/toolkit/DChocByteArray;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_5
    move v0, v2

    goto :goto_0

    :cond_6
    move v0, v2

    goto :goto_1

    :cond_7
    move v0, v2

    goto :goto_2

    :cond_8
    move v0, v2

    goto :goto_3

    :cond_9
    move v1, v2

    goto :goto_4

    :cond_a
    return-object v3
.end method

.method public setActiveAvatar(I)V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/AvatarDescription;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v0

    if-ne v0, p1, :cond_1

    iput v1, p0, Lcom/dchoc/idead/player/Profile;->mActiveAvatar:I

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public setActiveWeapon(Lcom/dchoc/idead/items/WeaponItem;)V
    .locals 2

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/Profile;->mAvatars:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/AvatarDescription;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/player/AvatarDescription;->equipWeapon(Lcom/dchoc/idead/items/WeaponItem;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public setFacebookID(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/player/Profile;->mFacebookID:Ljava/lang/String;

    return-void
.end method

.method public setGameCenterID(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/player/Profile;->mGameCenterID:Ljava/lang/String;

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/player/Profile;->mLevel:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/player/Profile;->mName:Ljava/lang/String;

    return-void
.end method

.method public setPictureUrl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/player/Profile;->mPictureUrl:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/player/Profile;->mType:I

    return-void
.end method

.method public setUserID(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/player/Profile;->mUserID:Ljava/lang/String;

    return-void
.end method
