.class public Lcom/dchoc/toolkit/Debugger;
.super Ljava/lang/Object;


# static fields
.field public static final ASSERT_ON:Z = false

.field private static final BUFFER_SIZE:I = 0x5

.field private static final CLEAR_TIME:I = 0x2710

.field public static final DEBUG:Z = false

.field private static final DEBUGGER_TEXT_BACKGROUND_COLOR:I = 0x0

.field private static final DEBUGGER_TEXT_COLOR:I = 0xffffff

.field public static final DEBUG_TOOLKIT:Z

.field public static final EXCEPTION_ON:Z

.field public static final PP_VERBOSE_ON:Z

.field public static final PROFILER_ON:Z

.field public static final USE_RMS:Z

.field public static final VERBOSE_ON:Z

.field private static sm_buffer:[Ljava/lang/String;

.field private static sm_bufferIndex:I

.field private static sm_clearTimer:J

.field private static sm_font:Ljavax/microedition/lcdui/Font;

.field private static sm_heapUsage:Ljava/lang/String;

.field private static sm_heartBeat:I

.field private static sm_prevTime:J

.field private static sm_read:Z

.field private static sm_timer:J

.field private static sm_timerString:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v2, 0x0

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/toolkit/Debugger;->sm_buffer:[Ljava/lang/String;

    sput v2, Lcom/dchoc/toolkit/Debugger;->sm_bufferIndex:I

    const-string v0, ""

    sput-object v0, Lcom/dchoc/toolkit/Debugger;->sm_timerString:Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lcom/dchoc/toolkit/Debugger;->sm_heapUsage:Ljava/lang/String;

    sput-boolean v2, Lcom/dchoc/toolkit/Debugger;->sm_read:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/dchoc/toolkit/Debugger;->sm_prevTime:J

    const-wide/16 v0, 0x2710

    sput-wide v0, Lcom/dchoc/toolkit/Debugger;->sm_clearTimer:J

    const/16 v0, 0x20

    const/16 v1, 0x8

    invoke-static {v0, v2, v1}, Ljavax/microedition/lcdui/Font;->getFont(III)Ljavax/microedition/lcdui/Font;

    move-result-object v0

    sput-object v0, Lcom/dchoc/toolkit/Debugger;->sm_font:Ljavax/microedition/lcdui/Font;

    sput v2, Lcom/dchoc/toolkit/Debugger;->sm_heartBeat:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addToBuffer(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/Debugger;->sm_buffer:[Ljava/lang/String;

    sget v1, Lcom/dchoc/toolkit/Debugger;->sm_bufferIndex:I

    aput-object p0, v0, v1

    sget v0, Lcom/dchoc/toolkit/Debugger;->sm_bufferIndex:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/toolkit/Debugger;->sm_bufferIndex:I

    sget v0, Lcom/dchoc/toolkit/Debugger;->sm_bufferIndex:I

    rem-int/lit8 v0, v0, 0x5

    sput v0, Lcom/dchoc/toolkit/Debugger;->sm_bufferIndex:I

    const-wide/16 v0, 0x2710

    sput-wide v0, Lcom/dchoc/toolkit/Debugger;->sm_clearTimer:J

    return-void
.end method

.method public static clear()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/toolkit/Debugger;->sm_buffer:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/toolkit/Debugger;->sm_buffer:[Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const-string v0, ""

    sput-object v0, Lcom/dchoc/toolkit/Debugger;->sm_timerString:Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lcom/dchoc/toolkit/Debugger;->sm_heapUsage:Ljava/lang/String;

    return-void
.end method

.method public static doAssert(ZLjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static doDraw(Ljavax/microedition/lcdui/Graphics;)V
    .locals 15

    const/4 v1, 0x4

    const/4 v14, 0x2

    const/4 v13, 0x1

    const/16 v12, 0x14

    const/4 v3, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {p0}, Ljavax/microedition/lcdui/Graphics;->getFont()Ljavax/microedition/lcdui/Font;

    move-result-object v6

    sget-object v0, Lcom/dchoc/toolkit/Debugger;->sm_font:Ljavax/microedition/lcdui/Font;

    invoke-virtual {p0, v0}, Ljavax/microedition/lcdui/Graphics;->setFont(Ljavax/microedition/lcdui/Font;)V

    sget-object v0, Lcom/dchoc/toolkit/Debugger;->sm_font:Ljavax/microedition/lcdui/Font;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Font;->getHeight()I

    move-result v0

    add-int/lit8 v7, v0, 0x3

    sget-wide v8, Lcom/dchoc/toolkit/Debugger;->sm_prevTime:J

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-eqz v0, :cond_0

    sget-wide v8, Lcom/dchoc/toolkit/Debugger;->sm_clearTimer:J

    sget-wide v10, Lcom/dchoc/toolkit/Debugger;->sm_prevTime:J

    sub-long v10, v4, v10

    sub-long/2addr v8, v10

    sput-wide v8, Lcom/dchoc/toolkit/Debugger;->sm_clearTimer:J

    :cond_0
    sput-wide v4, Lcom/dchoc/toolkit/Debugger;->sm_prevTime:J

    sget-wide v4, Lcom/dchoc/toolkit/Debugger;->sm_clearTimer:J

    const-wide/16 v8, 0x0

    cmp-long v0, v4, v8

    if-gtz v0, :cond_1

    invoke-static {}, Lcom/dchoc/toolkit/Debugger;->clear()V

    const-wide/16 v4, 0x2710

    sput-wide v4, Lcom/dchoc/toolkit/Debugger;->sm_clearTimer:J

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    shr-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v3}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget v2, Lcom/dchoc/toolkit/Debugger;->sm_heartBeat:I

    and-int/lit8 v2, v2, 0x7

    mul-int/2addr v2, v0

    invoke-virtual {p0, v2, v3, v0, v14}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    const v2, 0xffffff

    invoke-virtual {p0, v2}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget v2, Lcom/dchoc/toolkit/Debugger;->sm_heartBeat:I

    add-int/lit8 v2, v2, 0x1

    and-int/lit8 v2, v2, 0x7

    mul-int/2addr v2, v0

    invoke-virtual {p0, v2, v3, v0, v14}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    sget v0, Lcom/dchoc/toolkit/Debugger;->sm_heartBeat:I

    add-int/lit8 v0, v0, 0x1

    and-int/lit8 v0, v0, 0x7

    sput v0, Lcom/dchoc/toolkit/Debugger;->sm_heartBeat:I

    sget v0, Lcom/dchoc/toolkit/Debugger;->sm_bufferIndex:I

    if-lez v0, :cond_3

    sget v0, Lcom/dchoc/toolkit/Debugger;->sm_bufferIndex:I

    add-int/lit8 v0, v0, -0x1

    move v2, v3

    :cond_2
    :goto_0
    sget-object v4, Lcom/dchoc/toolkit/Debugger;->sm_buffer:[Ljava/lang/String;

    aget-object v4, v4, v0

    if-eqz v4, :cond_5

    sget-object v4, Lcom/dchoc/toolkit/Debugger;->sm_buffer:[Ljava/lang/String;

    aget-object v4, v4, v0

    sget-object v5, Lcom/dchoc/toolkit/Debugger;->sm_font:Ljavax/microedition/lcdui/Font;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v8

    invoke-static {v4, v5, v8}, Lcom/dchoc/toolkit/Debugger;->splitString(Ljava/lang/String;Ljavax/microedition/lcdui/Font;I)[Ljava/lang/String;

    move-result-object v5

    move v4, v2

    move v2, v3

    :goto_1
    array-length v8, v5

    if-ge v2, v8, :cond_4

    invoke-virtual {p0, v3}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    aget-object v8, v5, v2

    add-int/lit8 v9, v4, -0x1

    invoke-virtual {p0, v8, v13, v9, v12}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    aget-object v8, v5, v2

    add-int/lit8 v9, v4, 0x1

    invoke-virtual {p0, v8, v13, v9, v12}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    aget-object v8, v5, v2

    invoke-virtual {p0, v8, v3, v4, v12}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    aget-object v8, v5, v2

    invoke-virtual {p0, v8, v14, v4, v12}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    const v8, 0xffffff

    invoke-virtual {p0, v8}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    aget-object v8, v5, v2

    invoke-virtual {p0, v8, v13, v4, v12}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    add-int/2addr v4, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    move v0, v1

    move v2, v3

    goto :goto_0

    :cond_4
    move v2, v4

    :cond_5
    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_6

    move v0, v1

    :cond_6
    sget v4, Lcom/dchoc/toolkit/Debugger;->sm_bufferIndex:I

    if-ne v0, v4, :cond_2

    invoke-virtual {p0, v6}, Ljavax/microedition/lcdui/Graphics;->setFont(Ljavax/microedition/lcdui/Font;)V

    return-void
.end method

.method public static exceptionCaught(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static heapUsage()V
    .locals 0

    return-void
.end method

.method private static splitString(Ljava/lang/String;Ljavax/microedition/lcdui/Font;I)[Ljava/lang/String;
    .locals 13

    const/4 v6, -0x1

    const/4 v5, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v9, Ljava/util/Vector;

    invoke-direct {v9}, Ljava/util/Vector;-><init>()V

    move v0, v5

    move v8, v5

    :cond_0
    if-ge v0, v1, :cond_7

    const-string v0, "\\n"

    invoke-virtual {p0, v0, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v6, :cond_1

    move v0, v1

    :cond_1
    move v4, v5

    :goto_0
    if-nez v4, :cond_0

    move v2, v6

    move v7, v5

    move v3, v8

    :cond_2
    :goto_1
    if-ge v7, p2, :cond_3

    if-ge v3, v0, :cond_3

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, ""

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljavax/microedition/lcdui/Font;->stringWidth(Ljava/lang/String;)I

    move-result v11

    add-int/2addr v7, v11

    add-int/lit8 v3, v3, 0x1

    const/16 v11, 0x20

    if-ne v10, v11, :cond_2

    move v2, v3

    goto :goto_1

    :cond_3
    if-ne v3, v0, :cond_5

    if-gt v7, p2, :cond_5

    const/4 v2, 0x1

    :goto_2
    invoke-virtual {p0, v8, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    if-eqz v2, :cond_4

    if-ge v3, v1, :cond_4

    add-int/lit8 v3, v3, 0x2

    :cond_4
    move v4, v2

    move v8, v3

    goto :goto_0

    :cond_5
    if-eq v2, v6, :cond_6

    move v3, v2

    move v2, v4

    goto :goto_2

    :cond_6
    add-int/lit8 v2, v3, -0x1

    move v3, v2

    move v2, v4

    goto :goto_2

    :cond_7
    invoke-virtual {v9}, Ljava/util/Vector;->size()I

    move-result v0

    new-array v2, v0, [Ljava/lang/String;

    move v1, v5

    :goto_3
    array-length v0, v2

    if-ge v1, v0, :cond_8

    invoke-virtual {v9, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    :cond_8
    return-object v2
.end method

.method public static startTimer()V
    .locals 0

    return-void
.end method

.method public static stopTimer()V
    .locals 0

    return-void
.end method

.method public static verbose(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static verbosePP(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
