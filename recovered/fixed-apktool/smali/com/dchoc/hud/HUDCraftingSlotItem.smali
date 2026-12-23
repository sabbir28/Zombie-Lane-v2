.class public Lcom/dchoc/hud/HUDCraftingSlotItem;
.super Lcom/dchoc/hud/HUDTargetSlotItem;


# direct methods
.method public constructor <init>(II)V
    .locals 2

    const/4 v1, 0x0

    const v0, 0x139b2

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/dchoc/hud/HUDTargetSlotItem;-><init>(IIIZ)V

    invoke-virtual {p0, v1}, Lcom/dchoc/hud/HUDCraftingSlotItem;->setSlotBackgroundVisible(Z)V

    return-void
.end method
