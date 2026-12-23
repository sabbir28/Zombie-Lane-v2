.class public Ljavax/microedition/lcdui/Font;
.super Ljava/lang/Object;


# static fields
.field public static final FACE_MONOSPACE:I = 0x20

.field public static final FACE_PROPORTIONAL:I = 0x40

.field public static final FACE_SYSTEM:I = 0x0

.field public static final FONT_INPUT_TEXT:I = 0x1

.field public static final FONT_STATIC_TEXT:I = 0x0

.field public static final SIZE_LARGE:I = 0x10

.field public static final SIZE_MEDIUM:I = 0x0

.field public static final SIZE_SMALL:I = 0x8

.field public static final STYLE_BOLD:I = 0x1

.field public static final STYLE_ITALIC:I = 0x2

.field public static final STYLE_PLAIN:I = 0x0

.field public static final STYLE_UNDERLINED:I = 0x3


# instance fields
.field private face:I

.field private fm:Landroid/graphics/Paint$FontMetricsInt;

.field private size:I

.field private style:I

.field private t:Landroid/graphics/Typeface;

.field private tp:Landroid/text/TextPaint;


# direct methods
.method private constructor <init>(Landroid/graphics/Typeface;Landroid/text/TextPaint;III)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljavax/microedition/lcdui/Font;->t:Landroid/graphics/Typeface;

    iput-object p2, p0, Ljavax/microedition/lcdui/Font;->tp:Landroid/text/TextPaint;

    iput p3, p0, Ljavax/microedition/lcdui/Font;->face:I

    iput p4, p0, Ljavax/microedition/lcdui/Font;->style:I

    iput p5, p0, Ljavax/microedition/lcdui/Font;->size:I

    invoke-virtual {p2}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    iput-object v0, p0, Ljavax/microedition/lcdui/Font;->fm:Landroid/graphics/Paint$FontMetricsInt;

    return-void
.end method

.method public static getDefaultFont()Ljavax/microedition/lcdui/Font;
    .locals 6

    const/4 v3, 0x0

    new-instance v0, Ljavax/microedition/lcdui/Font;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2}, Landroid/text/TextPaint;-><init>()V

    move v4, v3

    move v5, v3

    invoke-direct/range {v0 .. v5}, Ljavax/microedition/lcdui/Font;-><init>(Landroid/graphics/Typeface;Landroid/text/TextPaint;III)V

    return-object v0
.end method

.method public static getFont(I)Ljavax/microedition/lcdui/Font;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unsupported Method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getFont(III)Ljavax/microedition/lcdui/Font;
    .locals 6

    const/4 v1, 0x2

    const/4 v0, 0x1

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2}, Landroid/text/TextPaint;-><init>()V

    const/16 v3, 0x20

    if-ne p0, v3, :cond_1

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    move-object v4, v3

    :goto_0
    const/4 v3, -0x1

    if-nez p1, :cond_4

    const/4 v0, 0x0

    :cond_0
    :goto_1
    invoke-static {v4, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sparse-switch p2, :sswitch_data_0

    move v5, p2

    :goto_2
    int-to-float v0, v5

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    new-instance v0, Ljavax/microedition/lcdui/Font;

    move v3, p0

    move v4, p1

    invoke-direct/range {v0 .. v5}, Ljavax/microedition/lcdui/Font;-><init>(Landroid/graphics/Typeface;Landroid/text/TextPaint;III)V

    return-object v0

    :cond_1
    if-nez p0, :cond_2

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    move-object v4, v3

    goto :goto_0

    :cond_2
    const/16 v3, 0x40

    if-ne p0, v3, :cond_3

    sget-object v3, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    move-object v4, v3

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Face not supported"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    if-eq p1, v0, :cond_0

    if-ne p1, v1, :cond_5

    move v0, v1

    goto :goto_1

    :cond_5
    const/4 v1, 0x3

    if-ne p1, v1, :cond_6

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setUnderlineText(Z)V

    move v0, v3

    goto :goto_1

    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Style not supported"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_0
    const/16 v5, 0x19

    goto :goto_2

    :sswitch_1
    const/16 v5, 0x10

    goto :goto_2

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0x10 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public charWidth(C)I
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    new-array v0, v2, [C

    aput-char p1, v0, v1

    invoke-virtual {p0, v0, v1, v2}, Ljavax/microedition/lcdui/Font;->charsWidth([CII)I

    move-result v0

    return v0
.end method

.method public charsWidth([CII)I
    .locals 1

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, v0}, Ljavax/microedition/lcdui/Font;->stringWidth(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getBaselinePosition()I
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->fm:Landroid/graphics/Paint$FontMetricsInt;

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    mul-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public getFace()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/Font;->face:I

    return v0
.end method

.method public getHeight()I
    .locals 2

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->fm:Landroid/graphics/Paint$FontMetricsInt;

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    mul-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Ljavax/microedition/lcdui/Font;->fm:Landroid/graphics/Paint$FontMetricsInt;

    iget v1, v1, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    add-int/2addr v0, v1

    iget-object v1, p0, Ljavax/microedition/lcdui/Font;->fm:Landroid/graphics/Paint$FontMetricsInt;

    iget v1, v1, Landroid/graphics/Paint$FontMetricsInt;->leading:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getSize()I
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getStyle()I
    .locals 1

    iget v0, p0, Ljavax/microedition/lcdui/Font;->style:I

    return v0
.end method

.method protected getTextPaint()Landroid/text/TextPaint;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->tp:Landroid/text/TextPaint;

    return-object v0
.end method

.method protected getTypeface()Landroid/graphics/Typeface;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->t:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public isBold()Z
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->t:Landroid/graphics/Typeface;

    invoke-virtual {v0}, Landroid/graphics/Typeface;->isBold()Z

    move-result v0

    return v0
.end method

.method public isItalic()Z
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->t:Landroid/graphics/Typeface;

    invoke-virtual {v0}, Landroid/graphics/Typeface;->isItalic()Z

    move-result v0

    return v0
.end method

.method public isPlain()Z
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->t:Landroid/graphics/Typeface;

    invoke-virtual {v0}, Landroid/graphics/Typeface;->isItalic()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->t:Landroid/graphics/Typeface;

    invoke-virtual {v0}, Landroid/graphics/Typeface;->isBold()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isUnderlined()Z
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->isUnderlineText()Z

    move-result v0

    return v0
.end method

.method public stringWidth(Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Ljavax/microedition/lcdui/Font;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public subStringWidth(Ljava/lang/String;II)I
    .locals 1

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljavax/microedition/lcdui/Font;->stringWidth(Ljava/lang/String;)I

    move-result v0

    return v0
.end method
