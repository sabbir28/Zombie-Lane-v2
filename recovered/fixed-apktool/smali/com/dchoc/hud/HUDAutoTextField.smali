.class public Lcom/dchoc/hud/HUDAutoTextField;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final INITIALI_LINES_CAPACITY:I = 0x10

.field public static LINE_CHANGE_SYMBOL:Ljava/lang/String; = null

.field public static final SEMI_TRANSPARENT:F = 0.2f

.field private static smLines:Ljava/util/Vector;


# instance fields
.field protected mCenterHorizontally:Z

.field protected mCenterVertically:Z

.field protected mFont:Lcom/dchoc/imagefont/ImageFont;

.field protected mLanguageIndex:B

.field protected mOffsetX:I

.field protected mOffsetY:I

.field private mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

.field private mScale:F

.field protected mScaleToFit:Z

.field protected mSearchScale:Z

.field protected mSemiTransparent:Z

.field private mSplitUsingWidth:Z

.field protected mSplittedText:[Ljava/lang/String;

.field protected mText:Ljava/lang/String;

.field protected mTextHeight:S

.field protected mTextId:S

.field protected mTextWidth:S


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "\\n"

    sput-object v0, Lcom/dchoc/hud/HUDAutoTextField;->LINE_CHANGE_SYMBOL:Ljava/lang/String;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/hud/HUDAutoTextField;->smLines:Ljava/util/Vector;

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/dchoc/hud/HUDAutoTextField;->init(IIII)V

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/spriteobject/CollisionBox;)V
    .locals 4

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->init(IIII)V

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/spriteobject/CollisionBox;IIZZLcom/dchoc/hud/HUDObject;)V
    .locals 4

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->init(IIII)V

    invoke-virtual {p0, p2, p3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    invoke-virtual {p0, p4, p5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    invoke-virtual {p0, p6}, Lcom/dchoc/hud/HUDAutoTextField;->setParent(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method private splitText(Ljava/lang/String;)V
    .locals 16

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v1, 0x0

    move-object/from16 v0, p0

    iput-short v1, v0, Lcom/dchoc/hud/HUDAutoTextField;->mTextHeight:S

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Lcom/dchoc/hud/HUDAutoTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->removeAllElements()V

    sget-object v1, Lcom/dchoc/hud/HUDAutoTextField;->smLines:Ljava/util/Vector;

    move-object/from16 v0, p1

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :goto_0
    sget-object v1, Lcom/dchoc/hud/HUDAutoTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/dchoc/hud/HUDAutoTextField;->mSplittedText:[Ljava/lang/String;

    const/4 v1, 0x0

    move v2, v1

    :goto_1
    sget-object v1, Lcom/dchoc/hud/HUDAutoTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v2, v1, :cond_0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/hud/HUDAutoTextField;->mSplittedText:[Ljava/lang/String;

    sget-object v1, Lcom/dchoc/hud/HUDAutoTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    aput-object v1, v3, v2

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_1

    :cond_2
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/dchoc/hud/HUDAutoTextField;->mSearchScale:Z

    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iput v2, v0, Lcom/dchoc/hud/HUDAutoTextField;->mScale:F

    :cond_3
    sget-object v2, Lcom/dchoc/hud/HUDAutoTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->removeAllElements()V

    const/4 v12, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-short v4, v0, Lcom/dchoc/hud/HUDAutoTextField;->mTextWidth:S

    :cond_4
    if-ge v2, v3, :cond_15

    sget-object v2, Lcom/dchoc/hud/HUDAutoTextField;->LINE_CHANGE_SYMBOL:Ljava/lang/String;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    const/4 v4, -0x1

    if-ne v2, v4, :cond_5

    move v2, v3

    :cond_5
    const/4 v9, 0x0

    :goto_2
    if-nez v9, :cond_4

    const/4 v7, 0x0

    const/4 v6, -0x1

    const/4 v5, 0x0

    const v4, 0x7fffffff

    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/dchoc/hud/HUDAutoTextField;->mSplitUsingWidth:Z

    if-eqz v8, :cond_1a

    move-object/from16 v0, p0

    iget v4, v0, Lcom/dchoc/hud/HUDAutoTextField;->mWidth:I

    move v10, v4

    move v8, v12

    move v4, v5

    move v5, v7

    :goto_3
    if-gt v5, v10, :cond_7

    if-ge v8, v2, :cond_7

    move-object/from16 v0, p1

    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v11

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/dchoc/hud/HUDAutoTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v7, v11}, Lcom/dchoc/imagefont/ImageFont;->charWidth(C)I

    move-result v7

    int-to-float v7, v7

    move-object/from16 v0, p0

    iget v13, v0, Lcom/dchoc/hud/HUDAutoTextField;->mScale:F

    mul-float/2addr v7, v13

    float-to-double v13, v7

    invoke-static {v13, v14}, Ljava/lang/Math;->floor(D)D

    move-result-wide v13

    double-to-int v7, v13

    add-int/2addr v5, v7

    add-int/lit8 v7, v8, 0x1

    const/16 v8, 0x20

    if-ne v11, v8, :cond_6

    move v4, v5

    move v6, v7

    :cond_6
    move v8, v7

    goto :goto_3

    :cond_7
    if-ne v8, v2, :cond_9

    if-gt v5, v10, :cond_9

    const/4 v4, 0x1

    move v15, v5

    move v5, v4

    move v4, v15

    :goto_4
    sget-object v7, Lcom/dchoc/hud/HUDAutoTextField;->smLines:Ljava/util/Vector;

    move-object/from16 v0, p1

    invoke-virtual {v0, v12, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    if-eqz v5, :cond_14

    if-ge v8, v3, :cond_14

    add-int/lit8 v8, v8, 0x2

    :cond_8
    :goto_5
    move-object/from16 v0, p0

    iget-short v6, v0, Lcom/dchoc/hud/HUDAutoTextField;->mTextWidth:S

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-short v4, v4

    move-object/from16 v0, p0

    iput-short v4, v0, Lcom/dchoc/hud/HUDAutoTextField;->mTextWidth:S

    move v9, v5

    move v12, v8

    goto :goto_2

    :cond_9
    const/4 v7, -0x1

    if-eq v6, v7, :cond_a

    add-int/lit8 v8, v6, -0x1

    move v5, v9

    goto :goto_4

    :cond_a
    const/4 v7, 0x0

    add-int/lit8 v4, v8, -0x1

    move v15, v4

    move v4, v7

    move v7, v15

    :goto_6
    if-le v7, v12, :cond_d

    move-object/from16 v0, p1

    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x2e

    if-eq v10, v11, :cond_b

    const/16 v11, 0x2f

    if-eq v10, v11, :cond_b

    const/16 v11, 0x20

    if-ne v10, v11, :cond_c

    :cond_b
    const/4 v4, 0x1

    :cond_c
    add-int/lit8 v7, v7, -0x1

    goto :goto_6

    :cond_d
    if-eqz v4, :cond_11

    add-int/lit8 v4, v8, -0x1

    const/4 v7, 0x0

    move v10, v4

    move v8, v4

    move v4, v7

    move v7, v5

    :goto_7
    if-le v10, v12, :cond_10

    if-nez v4, :cond_10

    move-object/from16 v0, p1

    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v11

    const/16 v13, 0x2e

    if-eq v11, v13, :cond_e

    const/16 v13, 0x2f

    if-ne v11, v13, :cond_f

    :cond_e
    add-int/lit8 v5, v10, 0x1

    const/4 v4, 0x1

    move v8, v5

    move v5, v7

    :cond_f
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/dchoc/hud/HUDAutoTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v13, v11}, Lcom/dchoc/imagefont/ImageFont;->charWidth(C)I

    move-result v11

    int-to-float v11, v11

    move-object/from16 v0, p0

    iget v13, v0, Lcom/dchoc/hud/HUDAutoTextField;->mScale:F

    mul-float/2addr v11, v13

    float-to-double v13, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->floor(D)D

    move-result-wide v13

    double-to-int v11, v13

    sub-int v11, v7, v11

    add-int/lit8 v7, v10, -0x1

    move v10, v7

    move v7, v11

    goto :goto_7

    :cond_10
    move v4, v5

    move v5, v9

    goto/16 :goto_4

    :cond_11
    move v4, v5

    :cond_12
    if-ge v8, v3, :cond_19

    add-int/lit8 v8, v8, 0x1

    if-ne v8, v2, :cond_13

    const/4 v5, 0x1

    goto/16 :goto_4

    :cond_13
    move-object/from16 v0, p1

    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v5

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/dchoc/hud/HUDAutoTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v7, v5}, Lcom/dchoc/imagefont/ImageFont;->charWidth(C)I

    move-result v5

    int-to-float v5, v5

    move-object/from16 v0, p0

    iget v7, v0, Lcom/dchoc/hud/HUDAutoTextField;->mScale:F

    mul-float/2addr v5, v7

    float-to-double v10, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v5, v10

    add-int/2addr v4, v5

    move-object/from16 v0, p1

    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v7, 0x20

    if-ne v5, v7, :cond_12

    const/4 v5, 0x1

    goto/16 :goto_4

    :cond_14
    const/4 v7, -0x1

    if-eq v6, v7, :cond_8

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_5

    :cond_15
    sget-object v2, Lcom/dchoc/hud/HUDAutoTextField;->smLines:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    int-to-float v2, v2

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/hud/HUDAutoTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v4}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v4

    int-to-float v4, v4

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/hud/HUDAutoTextField;->mScale:F

    mul-float/2addr v4, v5

    mul-float/2addr v2, v4

    float-to-int v2, v2

    int-to-short v2, v2

    move-object/from16 v0, p0

    iput-short v2, v0, Lcom/dchoc/hud/HUDAutoTextField;->mTextHeight:S

    if-eqz v1, :cond_17

    move-object/from16 v0, p0

    iget-short v2, v0, Lcom/dchoc/hud/HUDAutoTextField;->mTextHeight:S

    move-object/from16 v0, p0

    iget v4, v0, Lcom/dchoc/hud/HUDAutoTextField;->mHeight:I

    if-le v2, v4, :cond_16

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/hud/HUDAutoTextField;->mScale:F

    const v4, 0x3e4ccccd    # 0.2f

    sub-float/2addr v2, v4

    const v4, 0x3e4ccccd    # 0.2f

    cmpg-float v2, v2, v4

    if-gez v2, :cond_18

    :cond_16
    const/4 v1, 0x0

    :cond_17
    :goto_8
    if-nez v1, :cond_3

    goto/16 :goto_0

    :cond_18
    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/hud/HUDAutoTextField;->mScale:F

    const v4, 0x3e4ccccd    # 0.2f

    sub-float/2addr v2, v4

    move-object/from16 v0, p0

    iput v2, v0, Lcom/dchoc/hud/HUDAutoTextField;->mScale:F

    goto :goto_8

    :cond_19
    move v5, v9

    goto/16 :goto_4

    :cond_1a
    move v10, v4

    move v8, v12

    move v4, v5

    move v5, v7

    goto/16 :goto_3
.end method


# virtual methods
.method protected applyText(Ljava/lang/String;ILcom/dchoc/imagefont/ImageFont;Z)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    if-ne v0, p3, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mText:Ljava/lang/String;

    if-ne v0, p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mText:Ljava/lang/String;

    int-to-short v0, p2

    iput-short v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextId:S

    iput-object p3, p0, Lcom/dchoc/hud/HUDAutoTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz p4, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    :goto_1
    iput-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDAutoTextField;->constructText(Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public callback(I)V
    .locals 0

    return-void
.end method

.method protected constructText(Z)V
    .locals 2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSelectedLanguageIndex()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mLanguageIndex:B

    if-eqz p1, :cond_0

    iget-short v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextId:S

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    iget-short v1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextId:S

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/ReplaceParameters;->constructText(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mText:Ljava/lang/String;

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mText:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDAutoTextField;->splitText(Ljava/lang/String;)V

    return-void

    :cond_1
    iget-short v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextId:S

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mText:Ljava/lang/String;

    goto :goto_0
.end method

.method public draw()V
    .locals 13

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDAutoTextField;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSemiTransparent:Z

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    const v0, 0x3e4ccccd    # 0.2f

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDAutoTextField;->getX()I

    move-result v0

    iget v2, p0, Lcom/dchoc/hud/HUDAutoTextField;->mOffsetX:I

    add-int v9, v0, v2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDAutoTextField;->getY()I

    move-result v0

    iget v2, p0, Lcom/dchoc/hud/HUDAutoTextField;->mOffsetY:I

    add-int v10, v0, v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mText:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mScaleToFit:Z

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSearchScale:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mScale:F

    :goto_1
    cmpg-float v1, v0, v1

    if-gez v1, :cond_b

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {v0, v0}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    const/4 v5, 0x1

    move v6, v0

    :goto_2
    move v8, v7

    :goto_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSplittedText:[Ljava/lang/String;

    array-length v0, v0

    if-ge v8, v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v0}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v6

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    mul-int v1, v8, v0

    const/16 v4, 0x14

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mCenterHorizontally:Z

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mWidth:I

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v7

    const/16 v4, 0x11

    move v2, v0

    :goto_4
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mCenterVertically:Z

    if-eqz v0, :cond_5

    if-eqz v5, :cond_4

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mHeight:I

    int-to-float v0, v0

    iget-short v3, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextHeight:S

    int-to-float v3, v3

    mul-float/2addr v3, v6

    sub-float/2addr v0, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    float-to-double v11, v0

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v0, v11

    add-int/2addr v0, v1

    move v3, v0

    :goto_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSplittedText:[Ljava/lang/String;

    aget-object v1, v1, v8

    add-int/2addr v2, v9

    add-int/2addr v3, v10

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;IIIZ)V

    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_3

    :cond_3
    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mWidth:I

    int-to-float v0, v0

    iget-short v2, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextWidth:S

    int-to-float v2, v2

    div-float/2addr v0, v2

    iget v2, p0, Lcom/dchoc/hud/HUDAutoTextField;->mHeight:I

    int-to-float v2, v2

    iget-short v3, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextHeight:S

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_1

    :cond_4
    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mHeight:I

    iget-short v3, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextHeight:S

    sub-int/2addr v0, v3

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v1

    move v3, v0

    goto :goto_5

    :cond_5
    if-eqz v5, :cond_9

    int-to-float v0, v1

    mul-float/2addr v0, v6

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    move v3, v0

    goto :goto_5

    :cond_6
    if-eqz v5, :cond_7

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_7
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSemiTransparent:Z

    if-eqz v0, :cond_8

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_8
    sget-boolean v0, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mWidth:I

    iget v1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mHeight:I

    invoke-static {v9, v10, v0, v1}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    goto/16 :goto_0

    :cond_9
    move v3, v1

    goto :goto_5

    :cond_a
    move v2, v7

    goto :goto_4

    :cond_b
    move v6, v0

    move v5, v7

    goto/16 :goto_2

    :cond_c
    move v6, v1

    move v5, v7

    goto/16 :goto_2
.end method

.method public getFont()Lcom/dchoc/imagefont/ImageFont;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mFont:Lcom/dchoc/imagefont/ImageFont;

    return-object v0
.end method

.method public getOffsetX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mOffsetX:I

    return v0
.end method

.method public getOffsetY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mOffsetY:I

    return v0
.end method

.method public getSplittedText()[Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSplittedText:[Ljava/lang/String;

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mText:Ljava/lang/String;

    return-object v0
.end method

.method public getTextHeight()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextHeight:S

    return v0
.end method

.method public getTextWidth()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextWidth:S

    return v0
.end method

.method protected init(IIII)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    invoke-virtual {p0, p3, p4}, Lcom/dchoc/hud/HUDAutoTextField;->setSize(II)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDAutoTextField;->mText:Ljava/lang/String;

    const/4 v0, -0x1

    iput-short v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextId:S

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSelectedLanguageIndex()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mLanguageIndex:B

    iput-object v2, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSplitUsingWidth:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mCenterHorizontally:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mCenterVertically:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSemiTransparent:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mScaleToFit:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSearchScale:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mScale:F

    return-void
.end method

.method public logicUpdate(I)V
    .locals 2

    iget-short v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextId:S

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-byte v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mLanguageIndex:B

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSelectedLanguageIndex()I

    move-result v1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDAutoTextField;->constructText(Z)V

    :cond_0
    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method public resizeToFit()V
    .locals 2

    iget-short v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextWidth:S

    iget-short v1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextHeight:S

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSize(II)V

    return-void
.end method

.method public searchScale(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSearchScale:Z

    return-void
.end method

.method public setCentered(ZZ)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mCenterHorizontally:Z

    iput-boolean p2, p0, Lcom/dchoc/hud/HUDAutoTextField;->mCenterVertically:Z

    return-void
.end method

.method public setFont(I)V
    .locals 2

    iget-short v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextId:S

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-short v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mTextId:S

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mText:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0
.end method

.method public setOffsetX(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mOffsetX:I

    return-void
.end method

.method public setOffsetY(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mOffsetY:I

    return-void
.end method

.method public setScaleToFit(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mScaleToFit:Z

    return-void
.end method

.method public setSemitransparent(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSemiTransparent:Z

    return-void
.end method

.method public setSplitUsingWidth(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDAutoTextField;->mSplitUsingWidth:Z

    return-void
.end method

.method public setText(II)V
    .locals 1

    invoke-static {p2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    return-void
.end method

.method public setText(IILjava/lang/String;I)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/hud/ReplaceParameters;

    invoke-direct {v0}, Lcom/dchoc/hud/ReplaceParameters;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    invoke-virtual {v0, p3, p4}, Lcom/dchoc/hud/ReplaceParameters;->init(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/ReplaceParameters;->constructText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->applyText(Ljava/lang/String;ILcom/dchoc/imagefont/ImageFont;Z)V

    return-void
.end method

.method public setText(IILjava/lang/String;ILjava/lang/String;I)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/hud/ReplaceParameters;

    invoke-direct {v0}, Lcom/dchoc/hud/ReplaceParameters;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    invoke-virtual {v0, p3, p4, p5, p6}, Lcom/dchoc/hud/ReplaceParameters;->init(Ljava/lang/String;ILjava/lang/String;I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/ReplaceParameters;->constructText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->applyText(Ljava/lang/String;ILcom/dchoc/imagefont/ImageFont;Z)V

    return-void
.end method

.method public setText(IILjava/lang/String;ILjava/lang/String;ILjava/lang/String;I)V
    .locals 7

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/hud/ReplaceParameters;

    invoke-direct {v0}, Lcom/dchoc/hud/ReplaceParameters;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    move-object v1, p3

    move v2, p4

    move-object v3, p5

    move v4, p6

    move-object v5, p7

    move v6, p8

    invoke-virtual/range {v0 .. v6}, Lcom/dchoc/hud/ReplaceParameters;->init(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDAutoTextField;->mReplaceParameters:Lcom/dchoc/hud/ReplaceParameters;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/ReplaceParameters;->constructText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->applyText(Ljava/lang/String;ILcom/dchoc/imagefont/ImageFont;Z)V

    return-void
.end method

.method public setText(ILcom/dchoc/imagefont/ImageFont;)V
    .locals 2

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/dchoc/hud/HUDAutoTextField;->applyText(Ljava/lang/String;ILcom/dchoc/imagefont/ImageFont;Z)V

    return-void
.end method

.method public setText(Ljava/lang/String;I)V
    .locals 1

    invoke-static {p2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    return-void
.end method

.method public setText(Ljava/lang/String;ILcom/dchoc/imagefont/ImageFont;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/dchoc/hud/HUDAutoTextField;->applyText(Ljava/lang/String;ILcom/dchoc/imagefont/ImageFont;Z)V

    return-void
.end method

.method public setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V
    .locals 2

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/dchoc/hud/HUDAutoTextField;->applyText(Ljava/lang/String;ILcom/dchoc/imagefont/ImageFont;Z)V

    return-void
.end method
