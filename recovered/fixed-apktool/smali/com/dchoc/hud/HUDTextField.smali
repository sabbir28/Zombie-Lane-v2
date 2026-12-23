.class public Lcom/dchoc/hud/HUDTextField;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final INITIAL_SCALE:F = 1.0f

.field public static LINE_CHANGE_SYMBOL:Ljava/lang/String; = null

.field public static final SEMI_TRANSPARENT:F = 0.2f

.field private static smLines:Ljava/util/Vector;


# instance fields
.field private boundingBox:Lcom/dchoc/spriteobject/CollisionBox;

.field private mCenterScale:Z

.field private mCurrentText:Ljava/lang/String;

.field private mExtraText:[Ljava/lang/String;

.field private mFont:Lcom/dchoc/imagefont/ImageFont;

.field private mIsCenteredHorizontally:Z

.field private mIsCenteredVertically:Z

.field private mMaxHeight:I

.field private mMaxWidth:I

.field private mScaleFactor:F

.field private mScaleToFit:Z

.field private mSemiTransparent:Z

.field private mText:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "\\n"

    sput-object v0, Lcom/dchoc/hud/HUDTextField;->LINE_CHANGE_SYMBOL:Ljava/lang/String;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    sput-object v0, Lcom/dchoc/hud/HUDTextField;->smLines:Ljava/util/Vector;

    return-void
.end method

.method public constructor <init>(IIIIIZ)V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-static {p1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iput p4, p0, Lcom/dchoc/hud/HUDTextField;->mMaxWidth:I

    iput p5, p0, Lcom/dchoc/hud/HUDTextField;->mMaxHeight:I

    iput-boolean p6, p0, Lcom/dchoc/hud/HUDTextField;->mScaleToFit:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredHorizontally:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredVertically:Z

    invoke-virtual {p0, p2, p3}, Lcom/dchoc/hud/HUDTextField;->setPosition(II)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTextField;->setVisible(Z)V

    return-void
.end method

.method public constructor <init>(IIIZ)V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-static {p1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iput p2, p0, Lcom/dchoc/hud/HUDTextField;->mMaxWidth:I

    iput p3, p0, Lcom/dchoc/hud/HUDTextField;->mMaxHeight:I

    iput-boolean p4, p0, Lcom/dchoc/hud/HUDTextField;->mScaleToFit:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredHorizontally:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredVertically:Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTextField;->setVisible(Z)V

    return-void
.end method

.method public constructor <init>(ILcom/dchoc/spriteobject/CollisionBox;Z)V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-static {p1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTextField;->mMaxWidth:I

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTextField;->mMaxHeight:I

    iput-boolean p3, p0, Lcom/dchoc/hud/HUDTextField;->mScaleToFit:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredHorizontally:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredVertically:Z

    iput-object p2, p0, Lcom/dchoc/hud/HUDTextField;->boundingBox:Lcom/dchoc/spriteobject/CollisionBox;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mExtraText:[Ljava/lang/String;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTextField;->setVisible(Z)V

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDTextField;->setPosition(II)V

    return-void
.end method

.method private setLines(Ljava/lang/String;)V
    .locals 13

    const/4 v8, 0x0

    const/4 v0, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_0

    sget-object v3, Lcom/dchoc/hud/HUDTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v3, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    :goto_0
    if-ge v0, v1, :cond_d

    sget-object v0, Lcom/dchoc/hud/HUDTextField;->LINE_CHANGE_SYMBOL:Ljava/lang/String;

    invoke-virtual {p1, v0, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_1

    move v0, v1

    :cond_1
    const/4 v5, 0x0

    move v9, v2

    :goto_1
    if-nez v5, :cond_c

    const/4 v4, 0x0

    const/4 v3, -0x1

    iget v2, p0, Lcom/dchoc/hud/HUDTextField;->mMaxWidth:I

    if-nez v2, :cond_2

    const v2, 0x7fffffff

    :cond_2
    move v7, v4

    move v4, v8

    :goto_2
    if-gt v7, v2, :cond_4

    if-ge v4, v0, :cond_4

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v10

    iget-object v6, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v6, v10}, Lcom/dchoc/imagefont/ImageFont;->charWidth(C)I

    move-result v6

    add-int/2addr v6, v7

    add-int/lit8 v4, v4, 0x1

    const/16 v7, 0x20

    if-ne v10, v7, :cond_3

    move v3, v4

    :cond_3
    move v7, v6

    goto :goto_2

    :cond_4
    if-ne v4, v0, :cond_7

    if-gt v7, v2, :cond_7

    const/4 v2, 0x1

    :goto_3
    sget-object v5, Lcom/dchoc/hud/HUDTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {p1, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v5, v9, 0x1

    if-eqz v2, :cond_b

    if-ge v4, v1, :cond_b

    add-int/lit8 v4, v4, 0x2

    :cond_5
    :goto_4
    iget v3, p0, Lcom/dchoc/hud/HUDTextField;->mWidth:I

    if-le v7, v3, :cond_6

    iput v7, p0, Lcom/dchoc/hud/HUDTextField;->mWidth:I

    :cond_6
    move v9, v5

    move v8, v4

    move v5, v2

    goto :goto_1

    :cond_7
    const/4 v2, -0x1

    if-eq v3, v2, :cond_8

    add-int/lit8 v4, v3, -0x1

    move v2, v5

    goto :goto_3

    :cond_8
    add-int/lit8 v2, v4, -0x1

    const/4 v4, 0x0

    move v6, v2

    move v12, v4

    move v4, v2

    move v2, v12

    :goto_5
    if-le v6, v8, :cond_e

    if-nez v2, :cond_e

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x2e

    if-eq v10, v11, :cond_9

    const/16 v11, 0x2f

    if-ne v10, v11, :cond_a

    :cond_9
    add-int/lit8 v4, v6, 0x1

    const/4 v2, 0x1

    :cond_a
    add-int/lit8 v6, v6, -0x1

    goto :goto_5

    :cond_b
    const/4 v6, -0x1

    if-eq v3, v6, :cond_5

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_c
    move v2, v9

    goto :goto_0

    :cond_d
    return-void

    :cond_e
    move v2, v5

    goto :goto_3
.end method

.method private splitString(Ljava/lang/String;)V
    .locals 4

    const/4 v2, 0x1

    const/4 v1, 0x0

    iput v1, p0, Lcom/dchoc/hud/HUDTextField;->mWidth:I

    iput v1, p0, Lcom/dchoc/hud/HUDTextField;->mHeight:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    if-nez p1, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mExtraText:[Ljava/lang/String;

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->mExtraText:[Ljava/lang/String;

    array-length v3, v3

    if-ge v0, v3, :cond_6

    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->mExtraText:[Ljava/lang/String;

    aget-object v3, v3, v0

    if-eqz v3, :cond_1

    move v0, v1

    :goto_1
    if-ne v0, v2, :cond_2

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/dchoc/hud/HUDTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mExtraText:[Ljava/lang/String;

    if-eqz v0, :cond_4

    move v0, v1

    :goto_2
    iget-object v2, p0, Lcom/dchoc/hud/HUDTextField;->mExtraText:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_4

    iget-object v2, p0, Lcom/dchoc/hud/HUDTextField;->mExtraText:[Ljava/lang/String;

    aget-object v2, v2, v0

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/dchoc/hud/HUDTextField;->mExtraText:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDTextField;->setLines(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    if-eqz p1, :cond_5

    invoke-direct {p0, p1}, Lcom/dchoc/hud/HUDTextField;->setLines(Ljava/lang/String;)V

    :cond_5
    sget-object v0, Lcom/dchoc/hud/HUDTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    iget-object v2, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v2}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v2

    mul-int/2addr v0, v2

    iput v0, p0, Lcom/dchoc/hud/HUDTextField;->mHeight:I

    sget-object v0, Lcom/dchoc/hud/HUDTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    :goto_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    array-length v0, v0

    if-ge v1, v0, :cond_0

    iget-object v2, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    sget-object v0, Lcom/dchoc/hud/HUDTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    aput-object v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_6
    move v0, v2

    goto :goto_1
.end method


# virtual methods
.method public addExtraText([Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/hud/HUDTextField;->mExtraText:[Ljava/lang/String;

    return-void
.end method

.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 13

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTextField;->mIsVisible:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTextField;->mCenterScale:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    :cond_2
    const/4 v1, 0x0

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/dchoc/hud/HUDTextField;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v2, :cond_f

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    move v6, v0

    move v0, v1

    :goto_1
    iget-boolean v1, p0, Lcom/dchoc/hud/HUDTextField;->mSemiTransparent:Z

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getParameters()Lcom/dchoc/opengl/OGLParameters;

    move-result-object v1

    const v2, 0x3e4ccccd    # 0.2f

    invoke-virtual {v1, v2}, Lcom/dchoc/opengl/OGLParameters;->setAlpha(F)V

    :cond_3
    iget-boolean v1, p0, Lcom/dchoc/hud/HUDTextField;->mCenterScale:Z

    if-eqz v1, :cond_9

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    iget v1, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    iget v2, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    invoke-static {v1, v2}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTextField;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTextField;->getHeight()I

    move-result v2

    int-to-float v1, v1

    iget v3, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    mul-float/2addr v1, v3

    const/high16 v3, 0x3f800000    # 1.0f

    div-float/2addr v1, v3

    float-to-int v9, v1

    int-to-float v1, v2

    iget v3, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    mul-float/2addr v1, v3

    const/high16 v3, 0x3f800000    # 1.0f

    div-float/2addr v1, v3

    float-to-int v1, v1

    iget v3, p0, Lcom/dchoc/hud/HUDTextField;->mPosX:I

    add-int v10, v0, v3

    iget v0, p0, Lcom/dchoc/hud/HUDTextField;->mPosY:I

    add-int/2addr v0, v6

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v0, v2

    shr-int/lit8 v1, v1, 0x1

    sub-int v11, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v0}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v0, v1

    float-to-int v12, v0

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredVertically:Z

    if-eqz v1, :cond_e

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->boundingBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    array-length v1, v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v2}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v2

    mul-int/2addr v1, v2

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    move v7, v0

    :goto_2
    const/4 v0, 0x0

    move v8, v0

    :goto_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    array-length v0, v0

    if-ge v8, v0, :cond_6

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredHorizontally:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->boundingBox:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    aget-object v1, v1, v8

    iget-object v2, p0, Lcom/dchoc/hud/HUDTextField;->boundingBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v4, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    aget-object v4, v4, v8

    invoke-virtual {v3, v4}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v10

    add-int v3, v6, v7

    add-int/2addr v3, v11

    mul-int v4, v8, v12

    add-int/2addr v3, v4

    const/16 v4, 0x11

    iget v5, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;IIIF)V

    :goto_4
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_3

    :cond_4
    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    aget-object v1, v1, v8

    add-int v2, v6, v7

    add-int/2addr v2, v11

    mul-int v3, v8, v12

    add-int/2addr v3, v2

    const/16 v4, 0x11

    iget v5, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    move v2, v10

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;IIIF)V

    goto :goto_4

    :cond_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    aget-object v1, v1, v8

    shr-int/lit8 v2, v9, 0x1

    sub-int v2, v10, v2

    add-int v3, v6, v7

    add-int/2addr v3, v11

    mul-int v4, v8, v12

    add-int/2addr v3, v4

    const/16 v4, 0x14

    iget v5, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;IIIF)V

    goto :goto_4

    :cond_6
    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_7
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTextField;->mSemiTransparent:Z

    if-eqz v0, :cond_8

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_8
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTextField;->drawDebug()V

    goto/16 :goto_0

    :cond_9
    const/4 v1, 0x0

    iget-boolean v2, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredVertically:Z

    if-eqz v2, :cond_a

    iget-object v1, p0, Lcom/dchoc/hud/HUDTextField;->boundingBox:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/dchoc/hud/HUDTextField;->boundingBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    array-length v2, v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v3}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v3

    mul-int/2addr v2, v3

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    :cond_a
    :goto_5
    const/4 v2, 0x0

    :goto_6
    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_7

    iget-boolean v3, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredHorizontally:Z

    if-eqz v3, :cond_d

    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->boundingBox:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v3, :cond_c

    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v4, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    aget-object v4, v4, v2

    iget v5, p0, Lcom/dchoc/hud/HUDTextField;->mPosX:I

    add-int/2addr v5, v0

    iget-object v7, p0, Lcom/dchoc/hud/HUDTextField;->boundingBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v7

    iget-object v8, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v9, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    aget-object v9, v9, v2

    invoke-virtual {v8, v9}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v8

    sub-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v5, v7

    add-int v7, v6, v1

    iget v8, p0, Lcom/dchoc/hud/HUDTextField;->mPosY:I

    add-int/2addr v7, v8

    iget-object v8, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v8}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v8

    mul-int/2addr v8, v2

    add-int/2addr v7, v8

    const/16 v8, 0x14

    invoke-virtual {v3, v4, v5, v7, v8}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    :goto_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_b
    iget v1, p0, Lcom/dchoc/hud/HUDTextField;->mMaxHeight:I

    iget-object v2, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    array-length v2, v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v3}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v3

    mul-int/2addr v2, v3

    sub-int/2addr v1, v2

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    goto :goto_5

    :cond_c
    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v4, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    aget-object v4, v4, v2

    iget v5, p0, Lcom/dchoc/hud/HUDTextField;->mPosX:I

    add-int/2addr v5, v0

    add-int v7, v6, v1

    iget v8, p0, Lcom/dchoc/hud/HUDTextField;->mPosY:I

    add-int/2addr v7, v8

    iget-object v8, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v8}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v8

    mul-int/2addr v8, v2

    add-int/2addr v7, v8

    const/16 v8, 0x11

    invoke-virtual {v3, v4, v5, v7, v8}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    goto :goto_7

    :cond_d
    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v4, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    aget-object v4, v4, v2

    iget v5, p0, Lcom/dchoc/hud/HUDTextField;->mPosX:I

    add-int/2addr v5, v0

    add-int v7, v6, v1

    iget v8, p0, Lcom/dchoc/hud/HUDTextField;->mPosY:I

    add-int/2addr v7, v8

    iget-object v8, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v8}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v8

    mul-int/2addr v8, v2

    add-int/2addr v7, v8

    const/16 v8, 0x14

    invoke-virtual {v3, v4, v5, v7, v8}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    goto :goto_7

    :cond_e
    move v7, v0

    goto/16 :goto_2

    :cond_f
    move v6, v0

    move v0, v1

    goto/16 :goto_1
.end method

.method public enableCenterScale(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTextField;->mCenterScale:Z

    return-void
.end method

.method public getCurrentText()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mCurrentText:Ljava/lang/String;

    return-object v0
.end method

.method public getFont()Lcom/dchoc/imagefont/ImageFont;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    return-object v0
.end method

.method public getMaxLineWidth()I
    .locals 4

    const/4 v0, 0x0

    move v2, v0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/hud/HUDTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/HUDTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v3, p0, Lcom/dchoc/hud/HUDTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v3, v0}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v0

    if-ge v1, v0, :cond_1

    :goto_1
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move v1, v0

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method public getText()[Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mText:[Ljava/lang/String;

    return-object v0
.end method

.method public logicUpdate(I)V
    .locals 0

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method public setCentered(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredHorizontally:Z

    return-void
.end method

.method public setCentered(ZZ)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredHorizontally:Z

    iput-boolean p2, p0, Lcom/dchoc/hud/HUDTextField;->mIsCenteredVertically:Z

    return-void
.end method

.method public setMaxWidth(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDTextField;->mMaxWidth:I

    return-void
.end method

.method public setScaleFactor(F)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    return-void
.end method

.method public setSemitransparent(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTextField;->mSemiTransparent:Z

    return-void
.end method

.method public setText(I)V
    .locals 1

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTextField;->setText(Ljava/lang/String;)V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mCurrentText:Ljava/lang/String;

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTextField;->mExtraText:[Ljava/lang/String;

    if-eqz v0, :cond_2

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iput-object p1, p0, Lcom/dchoc/hud/HUDTextField;->mCurrentText:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/dchoc/hud/HUDTextField;->splitString(Ljava/lang/String;)V

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDTextField;->mScaleFactor:F

    return-void

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method
