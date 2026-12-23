.class public Lcom/dchoc/spriteobject/CollisionBox;
.super Ljava/lang/Object;


# instance fields
.field private mHeight:I

.field private mId:I

.field private mWidth:I

.field private mX:I

.field private mY:I


# direct methods
.method public constructor <init>(IIIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dchoc/spriteobject/CollisionBox;->mX:I

    iput p2, p0, Lcom/dchoc/spriteobject/CollisionBox;->mY:I

    iput p3, p0, Lcom/dchoc/spriteobject/CollisionBox;->mWidth:I

    iput p4, p0, Lcom/dchoc/spriteobject/CollisionBox;->mHeight:I

    iput p5, p0, Lcom/dchoc/spriteobject/CollisionBox;->mId:I

    return-void
.end method


# virtual methods
.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/CollisionBox;->mHeight:I

    return v0
.end method

.method public getId()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/CollisionBox;->mId:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/CollisionBox;->mWidth:I

    return v0
.end method

.method public getX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/CollisionBox;->mX:I

    return v0
.end method

.method public getY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/CollisionBox;->mY:I

    return v0
.end method
