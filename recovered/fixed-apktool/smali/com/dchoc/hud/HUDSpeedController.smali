.class public final Lcom/dchoc/hud/HUDSpeedController;
.super Ljava/lang/Object;


# static fields
.field public static final TYPE_CONSTANT:I = 0x0

.field public static final TYPE_INERTIA:I = 0x1


# instance fields
.field private mCurrentSpeed:I

.field private mSpeed:I

.field private mTime:I

.field private mTimeElapsed:I

.field private mType:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dchoc/hud/HUDSpeedController;->mType:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mSpeed:I

    return-void
.end method


# virtual methods
.method public getCurrentSpeed()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mCurrentSpeed:I

    return v0
.end method

.method public logicUpdate(I)V
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mTimeElapsed:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mTimeElapsed:I

    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mType:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mTime:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mSpeed:I

    mul-int/2addr v0, p1

    iget v1, p0, Lcom/dchoc/hud/HUDSpeedController;->mTime:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mCurrentSpeed:I

    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mCurrentSpeed:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mSpeed:I

    if-lez v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    iput v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mCurrentSpeed:I

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    goto :goto_1

    :pswitch_1
    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mTime:I

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mSpeed:I

    mul-int/2addr v0, p1

    iget v1, p0, Lcom/dchoc/hud/HUDSpeedController;->mTime:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mCurrentSpeed:I

    :cond_2
    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mTimeElapsed:I

    const/16 v1, 0xfa

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mSpeed:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_3

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mSpeed:I

    :goto_2
    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mTimeElapsed:I

    add-int/lit16 v0, v0, -0xfa

    iput v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mTimeElapsed:I

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mSpeed:I

    iget v1, p0, Lcom/dchoc/hud/HUDSpeedController;->mSpeed:I

    div-int/lit8 v1, v1, 0x3

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mSpeed:I

    goto :goto_2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public setParameters(II)V
    .locals 1

    iput p2, p0, Lcom/dchoc/hud/HUDSpeedController;->mTime:I

    iput p1, p0, Lcom/dchoc/hud/HUDSpeedController;->mSpeed:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HUDSpeedController;->mTimeElapsed:I

    return-void
.end method
