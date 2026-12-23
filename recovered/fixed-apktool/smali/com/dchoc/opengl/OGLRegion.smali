.class public Lcom/dchoc/opengl/OGLRegion;
.super Ljava/lang/Object;


# instance fields
.field private mRegionHeight:S

.field private mRegionWidth:S

.field private mRegionX:S

.field private mRegionY:S

.field private mTexture:Lcom/dchoc/opengl/OGLTexture;


# direct methods
.method public constructor <init>(Lcom/dchoc/opengl/OGLTexture;IIII)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/opengl/OGLRegion;->mTexture:Lcom/dchoc/opengl/OGLTexture;

    const/4 v5, 0x1

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/opengl/OGLRegion;->setRegion(IIIIZ)V

    return-void
.end method


# virtual methods
.method public getRegionHeight()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/opengl/OGLRegion;->mRegionHeight:S

    return v0
.end method

.method public getRegionWidth()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/opengl/OGLRegion;->mRegionWidth:S

    return v0
.end method

.method public getRegionX()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/opengl/OGLRegion;->mRegionX:S

    return v0
.end method

.method public getRegionY()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/opengl/OGLRegion;->mRegionY:S

    return v0
.end method

.method public getTexture()Lcom/dchoc/opengl/OGLTexture;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/opengl/OGLRegion;->mTexture:Lcom/dchoc/opengl/OGLTexture;

    return-object v0
.end method

.method public setRegion(IIIIZ)V
    .locals 1

    int-to-short v0, p1

    iput-short v0, p0, Lcom/dchoc/opengl/OGLRegion;->mRegionX:S

    int-to-short v0, p2

    iput-short v0, p0, Lcom/dchoc/opengl/OGLRegion;->mRegionY:S

    int-to-short v0, p3

    iput-short v0, p0, Lcom/dchoc/opengl/OGLRegion;->mRegionWidth:S

    int-to-short v0, p4

    iput-short v0, p0, Lcom/dchoc/opengl/OGLRegion;->mRegionHeight:S

    return-void
.end method
