.class public Lcom/mascotcapsule/micro3d/v3/FigureLayout;
.super Ljava/lang/Object;


# instance fields
.field private myAffineArray:[Lcom/mascotcapsule/micro3d/v3/AffineTrans;

.field private myAffineNow:Lcom/mascotcapsule/micro3d/v3/AffineTrans;

.field private myCenterX:I

.field private myCenterY:I

.field private myParaHeight:I

.field private myParaWidth:I

.field private myPersAngle:I

.field private myPersFar:I

.field private myPersHeight:I

.field private myPersNear:I

.field private myPersWidth:I

.field private myScaleX:I

.field private myScaleY:I

.field private mySettingIndex:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mascotcapsule/micro3d/v3/AffineTrans;IIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAffineTrans()Lcom/mascotcapsule/micro3d/v3/AffineTrans;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getCenterX()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getCenterY()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getParallelHeight()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getParallelWidth()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getScaleX()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getScaleY()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final selectAffineTrans(I)V
    .locals 0

    return-void
.end method

.method public final setAffineTrans(Lcom/mascotcapsule/micro3d/v3/AffineTrans;)V
    .locals 0

    return-void
.end method

.method public final setAffineTrans([Lcom/mascotcapsule/micro3d/v3/AffineTrans;)V
    .locals 0

    return-void
.end method

.method public final setAffineTransArray([Lcom/mascotcapsule/micro3d/v3/AffineTrans;)V
    .locals 0

    return-void
.end method

.method public final setCenter(II)V
    .locals 0

    return-void
.end method

.method public final setParallelSize(II)V
    .locals 0

    return-void
.end method

.method public final setPerspective(III)V
    .locals 0

    return-void
.end method

.method public final setPerspective(IIII)V
    .locals 0

    return-void
.end method

.method public final setScale(II)V
    .locals 0

    return-void
.end method
