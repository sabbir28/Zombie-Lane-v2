.class public Lcom/dchoc/hud/HUDItemAcceptNeighbor;
.super Lcom/dchoc/hud/HUDItemMailbox;


# instance fields
.field private mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x13

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDItemMailbox;-><init>(B)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 2

    if-nez p1, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->acceptNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->setAccepted(Z)V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/GameEngine;->visitNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    :cond_0
    return-void
.end method

.method public getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    return-object v0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDObject;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 6

    const/4 v0, 0x1

    const/4 v4, 0x0

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x626

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v3

    const/16 v5, 0x9d2

    if-ne v3, v5, :cond_2

    move v3, v0

    :goto_1
    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getFacebookID()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    move v4, v0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v5

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->setValues(Ljava/lang/String;IZZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa0d

    const/4 v2, 0x3

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    goto :goto_0

    :cond_2
    move v3, v4

    goto :goto_1
.end method
