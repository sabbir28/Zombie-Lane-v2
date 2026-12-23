.class public Lcom/dchoc/hud/HUDItemInvite;
.super Lcom/dchoc/hud/HUDItemMailbox;


# instance fields
.field private mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/16 v0, 0x15

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDItemMailbox;-><init>(B)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemInvite;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemInvite;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemInvite;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 2

    if-nez p1, :cond_0

    const-string v0, "PJ"

    const-string v1, "callback - HUDItemInvite"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemInvite;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowSocial;->postInvite(Lcom/dchoc/idead/social/SocialFriend;)V

    :cond_0
    return-void
.end method

.method public getSocialFriend()Lcom/dchoc/idead/social/SocialFriend;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemInvite;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    return-object v0
.end method

.method public getStringForSort()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemInvite;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public logicUpdate(I)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDItemMailbox;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemInvite;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemInvite;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDItemInvite;->setAccepted(Z)V

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setSocialFriend(Lcom/dchoc/idead/social/SocialFriend;)V
    .locals 7

    const/4 v6, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/hud/HUDItemInvite;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x6b

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    move v4, v6

    :goto_1
    move-object v0, p0

    move v5, v3

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/hud/HUDItemInvite;->setValues(Ljava/lang/String;IZZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemInvite;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa0f

    const/4 v2, 0x3

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemInvite;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v4}, Lcom/dchoc/idead/social/SocialFriend;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, -0x1

    invoke-virtual {v0, v1, v2, v4, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemInvite;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemInvite;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    if-eqz v1, :cond_2

    :goto_2
    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    goto :goto_0

    :cond_1
    move v4, v3

    goto :goto_1

    :cond_2
    move v6, v3

    goto :goto_2
.end method
