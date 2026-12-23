.class public Lcom/dchoc/idead/touch/TouchEvent;
.super Ljava/lang/Object;


# static fields
.field public static final ID_UNKNOWN:I = -0x1

.field public static final TYPE_DRAGGED:I = 0x1

.field public static final TYPE_GESTURE:I = 0x4

.field public static final TYPE_HOLD:I = 0x5

.field public static final TYPE_NONE:I = -0x1

.field public static final TYPE_PRESSED:I = 0x0

.field public static final TYPE_RELEASED:I = 0x2

.field public static final TYPE_TAPPED:I = 0x3


# instance fields
.field private mConsumed:Z

.field private mDeltaX:I

.field private mDeltaY:I

.field private mId:I

.field private mInitialX:I

.field private mInitialY:I

.field private mType:I

.field private mX:I

.field private mY:I


# direct methods
.method public constructor <init>()V
    .locals 8

    const/4 v1, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v7, 0x1

    move-object v0, p0

    move v2, v1

    move v3, v1

    move v4, v1

    move v5, v1

    move v6, v1

    invoke-virtual/range {v0 .. v7}, Lcom/dchoc/idead/touch/TouchEvent;->init(IIIIIIZ)V

    return-void
.end method

.method public constructor <init>(IIIIII)V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v7}, Lcom/dchoc/idead/touch/TouchEvent;->init(IIIIIIZ)V

    return-void
.end method


# virtual methods
.method public assign(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 8

    iget v1, p1, Lcom/dchoc/idead/touch/TouchEvent;->mX:I

    iget v2, p1, Lcom/dchoc/idead/touch/TouchEvent;->mY:I

    iget v3, p1, Lcom/dchoc/idead/touch/TouchEvent;->mInitialX:I

    iget v4, p1, Lcom/dchoc/idead/touch/TouchEvent;->mInitialY:I

    iget v5, p1, Lcom/dchoc/idead/touch/TouchEvent;->mType:I

    iget v6, p1, Lcom/dchoc/idead/touch/TouchEvent;->mId:I

    iget-boolean v7, p1, Lcom/dchoc/idead/touch/TouchEvent;->mConsumed:Z

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/dchoc/idead/touch/TouchEvent;->init(IIIIIIZ)V

    return-void
.end method

.method public calculateDelta(II)V
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mX:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mDeltaX:I

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mY:I

    sub-int/2addr v0, p2

    iput v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mDeltaY:I

    return-void
.end method

.method public getDeltaX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mDeltaX:I

    return v0
.end method

.method public getDeltaY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mDeltaY:I

    return v0
.end method

.method public getId()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mId:I

    return v0
.end method

.method public getInitialX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mInitialX:I

    return v0
.end method

.method public getInitialY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mInitialY:I

    return v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mType:I

    return v0
.end method

.method public getX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mX:I

    return v0
.end method

.method public getY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mY:I

    return v0
.end method

.method public init(IIIIIIZ)V
    .locals 2

    iput p1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mX:I

    iput p2, p0, Lcom/dchoc/idead/touch/TouchEvent;->mY:I

    iput p3, p0, Lcom/dchoc/idead/touch/TouchEvent;->mInitialX:I

    iput p4, p0, Lcom/dchoc/idead/touch/TouchEvent;->mInitialY:I

    iput p5, p0, Lcom/dchoc/idead/touch/TouchEvent;->mType:I

    iput-boolean p7, p0, Lcom/dchoc/idead/touch/TouchEvent;->mConsumed:Z

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mInitialX:I

    iget v1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mInitialY:I

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/touch/TouchEvent;->calculateDelta(II)V

    return-void
.end method

.method public isConsumed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mConsumed:Z

    return v0
.end method

.method public setConsumed(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mConsumed:Z

    return-void
.end method

.method public setDelta(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mDeltaX:I

    iput p2, p0, Lcom/dchoc/idead/touch/TouchEvent;->mDeltaY:I

    return-void
.end method

.method public setPosition(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mX:I

    iput p2, p0, Lcom/dchoc/idead/touch/TouchEvent;->mY:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mType:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mType:I

    if-nez v0, :cond_0

    const-string v0, "Pressed"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Position: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Initial: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mInitialX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mInitialY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Delta: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mDeltaX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mDeltaY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/idead/touch/TouchEvent;->mId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mType:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    const-string v0, "Dragged"

    goto/16 :goto_0

    :cond_1
    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mType:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    const-string v0, "Released"

    goto/16 :goto_0

    :cond_2
    iget v0, p0, Lcom/dchoc/idead/touch/TouchEvent;->mType:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    const-string v0, "Tapped"

    goto/16 :goto_0

    :cond_3
    const-string v0, "Unknown"

    goto/16 :goto_0
.end method
