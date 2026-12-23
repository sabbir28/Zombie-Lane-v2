.class public Lcom/dchoc/hud/HUDTarget;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final SEPARATOR:Ljava/lang/String; = "/"


# instance fields
.field private mCount:I

.field private mFont:Lcom/dchoc/imagefont/ImageFont;

.field private mIntegerCount:Lcom/dchoc/hud/HUDInteger;

.field private mIntegerTarget:Lcom/dchoc/hud/HUDInteger;

.field private mSeparator:Lcom/dchoc/hud/HUDImage;

.field private mTarget:I

.field private mValue:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-static {p1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iput-object v1, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerTarget:Lcom/dchoc/hud/HUDInteger;

    iput-object v1, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerCount:Lcom/dchoc/hud/HUDInteger;

    iput v2, p0, Lcom/dchoc/hud/HUDTarget;->mTarget:I

    iput v2, p0, Lcom/dchoc/hud/HUDTarget;->mCount:I

    iput-object v1, p0, Lcom/dchoc/hud/HUDTarget;->mValue:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v0, p2}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mSeparator:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    invoke-direct {v0, p1}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerTarget:Lcom/dchoc/hud/HUDInteger;

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    invoke-direct {v0, p1}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerCount:Lcom/dchoc/hud/HUDInteger;

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerTarget:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDInteger;->setCenterType(B)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerCount:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDInteger;->setCenterType(B)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDTarget;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iput v1, p0, Lcom/dchoc/hud/HUDTarget;->mTarget:I

    iput v1, p0, Lcom/dchoc/hud/HUDTarget;->mCount:I

    iput-object v2, p0, Lcom/dchoc/hud/HUDTarget;->mValue:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 6

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTarget;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTarget;->getX()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTarget;->getY()I

    move-result v0

    iget-byte v2, p0, Lcom/dchoc/hud/HUDTarget;->mCenterType:B

    packed-switch v2, :pswitch_data_0

    :goto_1
    iget-object v2, p0, Lcom/dchoc/hud/HUDTarget;->mFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/hud/HUDTarget;->mFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTarget;->mValue:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTarget;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v3, p0, Lcom/dchoc/hud/HUDTarget;->mValue:Ljava/lang/String;

    const/16 v4, 0x14

    invoke-virtual {v2, v3, v1, v0, v4}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    :cond_1
    :goto_2
    const/high16 v0, 0xff0000

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTarget;->drawDebug(I)V

    goto :goto_0

    :pswitch_0
    iget v2, p0, Lcom/dchoc/hud/HUDTarget;->mWidth:I

    shr-int/lit8 v2, v2, 0x1

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDTarget;->mHeight:I

    shr-int/lit8 v2, v2, 0x1

    sub-int/2addr v0, v2

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/dchoc/hud/HUDTarget;->mSeparator:Lcom/dchoc/hud/HUDImage;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTarget;->mSeparator:Lcom/dchoc/hud/HUDImage;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    iget-object v4, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerCount:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v4, v1, v0}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    iget-object v4, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerTarget:Lcom/dchoc/hud/HUDInteger;

    iget-object v5, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerCount:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v5

    add-int/2addr v5, v1

    add-int/2addr v5, v3

    invoke-virtual {v4, v5, v0}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    iget-object v4, p0, Lcom/dchoc/hud/HUDTarget;->mSeparator:Lcom/dchoc/hud/HUDImage;

    iget-object v5, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerCount:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v5

    add-int/2addr v1, v5

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v1, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    invoke-virtual {v4, v1, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerCount:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mSeparator:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerTarget:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerCount:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->drawDebug()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerTarget:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->drawDebug()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mSeparator:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->drawDebug()V

    goto :goto_2

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public logicUpdate(I)V
    .locals 0

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method public setValues(II)V
    .locals 3

    iget v0, p0, Lcom/dchoc/hud/HUDTarget;->mCount:I

    if-ne v0, p1, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDTarget;->mTarget:I

    if-ne v0, p2, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mValue:Ljava/lang/String;

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput p1, p0, Lcom/dchoc/hud/HUDTarget;->mCount:I

    iput p2, p0, Lcom/dchoc/hud/HUDTarget;->mTarget:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/dchoc/hud/HUDTarget;->mCount:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/hud/HUDTarget;->mTarget:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mValue:Ljava/lang/String;

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTarget;->mValue:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTarget;->setWidth(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v0}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTarget;->setHeight(I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerTarget:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerCount:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mSeparator:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerTarget:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerCount:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTarget;->setWidth(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTarget;->mIntegerTarget:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->getHeight()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTarget;->setHeight(I)V

    goto :goto_0
.end method
