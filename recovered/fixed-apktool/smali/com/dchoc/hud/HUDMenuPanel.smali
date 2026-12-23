.class public final Lcom/dchoc/hud/HUDMenuPanel;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final MENU_TYPE_CUSTOMIZATION_DOG:I = 0x3

.field public static final MENU_TYPE_CUSTOMIZATION_FEMALE:I = 0x2

.field public static final MENU_TYPE_CUSTOMIZATION_MALE:I = 0x1

.field public static final MENU_TYPE_MARKET:I


# instance fields
.field private mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

.field private mSelected:Lcom/dchoc/hud/HUDItemMenu;

.field private mSelector:Lcom/dchoc/hud/HUDImage;


# direct methods
.method public constructor <init>(I)V
    .locals 10

    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v1, 0x0

    const/16 v0, 0xd

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    if-nez p1, :cond_0

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x13966

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    :goto_0
    packed-switch p1, :pswitch_data_0

    :goto_1
    move v0, v1

    :goto_2
    iget-object v2, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v2, v2, v0

    invoke-virtual {v2, p0}, Lcom/dchoc/hud/HUDItemMenu;->setMenuPanel(Lcom/dchoc/hud/HUDMenuPanel;)V

    iget-object v2, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v2, v2, v0

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDItemMenu;->getHeight()I

    move-result v3

    mul-int/2addr v3, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDItemMenu;->setPositionY(I)V

    iget-object v2, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v2, v2, v0

    invoke-virtual {v2, p0}, Lcom/dchoc/hud/HUDItemMenu;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget v2, p0, Lcom/dchoc/hud/HUDMenuPanel;->mHeight:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDItemMenu;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/dchoc/hud/HUDMenuPanel;->mHeight:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_0
    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x13956

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/dchoc/hud/HUDItemMenu;

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const v4, 0x1394e

    const/16 v5, 0x684

    invoke-direct {v2, v3, v1, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;III)V

    aput-object v2, v0, v1

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const v4, 0x13952

    const/16 v5, 0x735

    invoke-direct {v2, v3, v6, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;III)V

    aput-object v2, v0, v6

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const v4, 0x13942

    const/16 v5, 0xab

    invoke-direct {v2, v3, v7, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;III)V

    aput-object v2, v0, v7

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const v4, 0x1395e

    const/16 v5, 0x824

    invoke-direct {v2, v3, v8, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;III)V

    aput-object v2, v0, v8

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const v4, 0x13946

    const/16 v5, 0x737

    invoke-direct {v2, v3, v9, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;III)V

    aput-object v2, v0, v9

    const/4 v2, 0x5

    new-instance v3, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v4, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/4 v5, 0x5

    const v6, 0x1394a

    const/16 v7, 0x731

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;III)V

    aput-object v3, v0, v2

    const/4 v2, 0x6

    new-instance v3, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v4, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/4 v5, 0x6

    const v6, 0x1395a

    const/16 v7, 0x9a8

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;III)V

    aput-object v3, v0, v2

    iput-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    goto/16 :goto_1

    :pswitch_1
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/dchoc/hud/HUDItemMenu;

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0x81f

    invoke-direct {v2, v3, v1, v4}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v1

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0x820

    invoke-direct {v2, v3, v6, v4}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v6

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0x27d

    invoke-direct {v2, v3, v7, v4}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v7

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0x2c7

    invoke-direct {v2, v3, v8, v4}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v8

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0x821

    invoke-direct {v2, v3, v9, v4}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v9

    const/4 v2, 0x5

    new-instance v3, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v4, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/4 v5, 0x5

    const/16 v6, 0x822

    invoke-direct {v3, v4, v5, v6}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v3, v0, v2

    const/4 v2, 0x6

    new-instance v3, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v4, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/4 v5, 0x6

    const/16 v6, 0x823

    invoke-direct {v3, v4, v5, v6}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v3, v0, v2

    const/4 v2, 0x7

    new-instance v3, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v4, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/4 v5, 0x7

    const/16 v6, 0x2c

    invoke-direct {v3, v4, v5, v6}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v3, v0, v2

    iput-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    goto/16 :goto_1

    :pswitch_2
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/dchoc/hud/HUDItemMenu;

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0x64

    const/16 v5, 0x81f

    invoke-direct {v2, v3, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v1

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0x65

    const/16 v5, 0x820

    invoke-direct {v2, v3, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v6

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0x66

    const/16 v5, 0x2c7

    invoke-direct {v2, v3, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v7

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0x67

    const/16 v5, 0x821

    invoke-direct {v2, v3, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v8

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0x68

    const/16 v5, 0x822

    invoke-direct {v2, v3, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v9

    const/4 v2, 0x5

    new-instance v3, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v4, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v5, 0x69

    const/16 v6, 0x823

    invoke-direct {v3, v4, v5, v6}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v3, v0, v2

    const/4 v2, 0x6

    new-instance v3, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v4, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v5, 0x6a

    const/16 v6, 0x2c

    invoke-direct {v3, v4, v5, v6}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v3, v0, v2

    iput-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    goto/16 :goto_1

    :pswitch_3
    new-array v0, v7, [Lcom/dchoc/hud/HUDItemMenu;

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0xc8

    const/16 v5, 0x40c

    invoke-direct {v2, v3, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v1

    new-instance v2, Lcom/dchoc/hud/HUDItemMenu;

    iget-object v3, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    const/16 v4, 0xc9

    const/16 v5, 0x40d

    invoke-direct {v2, v3, v4, v5}, Lcom/dchoc/hud/HUDItemMenu;-><init>(Lcom/dchoc/hud/HUDImage;II)V

    aput-object v2, v0, v6

    iput-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    goto/16 :goto_1

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mWidth:I

    :goto_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    array-length v0, v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v0, v0, v1

    iget v2, p0, Lcom/dchoc/hud/HUDMenuPanel;->mWidth:I

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDItemMenu;->setWidth(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method


# virtual methods
.method public callback(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDObject;->callback(I)V

    return-void
.end method

.method public draw()V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMenuPanel;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDItemMenu;->isSelected()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDItemMenu;->draw()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelected:Lcom/dchoc/hud/HUDItemMenu;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelected:Lcom/dchoc/hud/HUDItemMenu;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemMenu;->draw()V

    :cond_3
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMenuPanel;->drawDebug()V

    goto :goto_0
.end method

.method public getSelector()Lcom/dchoc/hud/HUDImage;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelector:Lcom/dchoc/hud/HUDImage;

    return-object v0
.end method

.method public logicUpdate(I)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDItemMenu;->logicUpdate(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMenuPanel;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDItemMenu;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public select(I)V
    .locals 2

    const/16 v0, 0xc8

    if-lt p1, v0, :cond_1

    add-int/lit16 v0, p1, -0xc8

    :goto_0
    const/16 v1, 0x64

    if-lt v0, v1, :cond_0

    add-int/lit8 v0, v0, -0x64

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMenuPanel;->unselectAll()V

    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDItemMenu;->select()V

    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v0, v1, v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDMenuPanel;->mSelected:Lcom/dchoc/hud/HUDItemMenu;

    return-void

    :cond_1
    move v0, p1

    goto :goto_0
.end method

.method public unselectAll()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDMenuPanel;->mMenuItems:[Lcom/dchoc/hud/HUDItemMenu;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDItemMenu;->unselect()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
