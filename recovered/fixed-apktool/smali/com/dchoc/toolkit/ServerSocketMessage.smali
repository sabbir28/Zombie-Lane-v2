.class public Lcom/dchoc/toolkit/ServerSocketMessage;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IByteArray;


# static fields
.field private static final CHARSET:Ljava/lang/String; = "utf-8"

.field private static final CONTINUE_MASK:I = 0x80

.field private static EMPTY_MESSAGE_BYTES:[B = null

.field private static final FIRST_BYTE_NEGATIVE:I = 0x40

.field private static final FIRST_BYTE_NEGATIVE_CONTINUE:I = 0xc0

.field private static final FIRST_BYTE_POSITIVE_CONTINUE:I = 0x80

.field private static final FIVE_BYTE_NEGATIVE_FILL:I = -0x80000000

.field private static final FOUR_BIT_MASK:I = 0xf

.field private static final FOUR_BYTE_NEGATIVE_FILL:I = -0x8000000

.field public static final MAXIMUM_MESSAGE_LENGTH:I = 0x493e0

.field public static final MAXIMUM_STRING_LENGTH:I = 0x493e0

.field private static final NEEDS_FOUR_BYTES:I = 0x8000000

.field private static final NEEDS_ONE_BYTE:I = 0x40

.field private static final NEEDS_THREE_BYTES:I = 0x100000

.field private static final NEEDS_TWO_BYTES:I = 0x2000

.field private static final NEGATIVE_MASK:I = 0x40

.field private static final NEGATIVE_NEEDS_FOUR_BYTES:I = -0x8000000

.field private static final NEGATIVE_NEEDS_ONE_BYTE:I = -0x40

.field private static final NEGATIVE_NEEDS_THREE_BYTES:I = -0x100000

.field private static final NEGATIVE_NEEDS_TWO_BYTES:I = -0x2000

.field private static final ONE_BYTE_NEGATIVE_FILL:I = -0x40

.field private static final SEVEN_BIT_MASK:I = 0x7f

.field private static final SIX_BIT_MASK:I = 0x3f

.field private static final SUBSEQUENT_BYTE_CONTINUE:I = 0x80

.field private static final THREE_BYTE_NEGATIVE_FILL:I = -0x100000

.field private static final TWO_BYTE_NEGATIVE_FILL:I = -0x2000


# instance fields
.field private bitOffset:I

.field private initialLength:I

.field private initialOffset:I

.field private messageBytes:[B

.field private messageType:I

.field private offset:I

.field private proxySessionId:I

.field private readMode:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/dchoc/toolkit/ServerSocketMessage;->EMPTY_MESSAGE_BYTES:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->initialOffset:I

    iput v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->initialLength:I

    iput v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    iput v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->bitOffset:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->proxySessionId:I

    return-void
.end method

.method public static createIncomingMessage(I[BII)Lcom/dchoc/toolkit/ServerSocketMessage;
    .locals 2

    new-instance v0, Lcom/dchoc/toolkit/ServerSocketMessage;

    invoke-direct {v0}, Lcom/dchoc/toolkit/ServerSocketMessage;-><init>()V

    iput-object p1, v0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iput p3, v0, Lcom/dchoc/toolkit/ServerSocketMessage;->initialLength:I

    iput p2, v0, Lcom/dchoc/toolkit/ServerSocketMessage;->initialOffset:I

    iput p2, v0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/dchoc/toolkit/ServerSocketMessage;->readMode:Z

    iput p0, v0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageType:I

    return-object v0
.end method

.method public static createOutgoingMessage(I)Lcom/dchoc/toolkit/ServerSocketMessage;
    .locals 2

    new-instance v0, Lcom/dchoc/toolkit/ServerSocketMessage;

    invoke-direct {v0}, Lcom/dchoc/toolkit/ServerSocketMessage;-><init>()V

    sget-object v1, Lcom/dchoc/toolkit/ServerSocketMessage;->EMPTY_MESSAGE_BYTES:[B

    iput-object v1, v0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/dchoc/toolkit/ServerSocketMessage;->readMode:Z

    iput p0, v0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageType:I

    return-object v0
.end method

.method private decodeNextInt()I
    .locals 4

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    aget-byte v1, v1, v2

    and-int/lit8 v2, v1, 0x40

    if-nez v2, :cond_1

    and-int/lit8 v2, v1, 0x3f

    or-int/2addr v0, v2

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    aget-byte v1, v1, v2

    and-int/lit8 v2, v1, 0x7f

    shl-int/lit8 v2, v2, 0x6

    or-int/2addr v0, v2

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    aget-byte v1, v1, v2

    and-int/lit8 v2, v1, 0x7f

    shl-int/lit8 v2, v2, 0xd

    or-int/2addr v0, v2

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    aget-byte v1, v1, v2

    and-int/lit8 v2, v1, 0x7f

    shl-int/lit8 v2, v2, 0x14

    or-int/2addr v0, v2

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    aget-byte v1, v1, v2

    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0x1b

    or-int/2addr v0, v1

    :cond_0
    :goto_0
    return v0

    :cond_1
    and-int/lit8 v2, v1, 0x3f

    or-int/2addr v0, v2

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    aget-byte v1, v1, v2

    and-int/lit8 v2, v1, 0x7f

    shl-int/lit8 v2, v2, 0x6

    or-int/2addr v0, v2

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    aget-byte v1, v1, v2

    and-int/lit8 v2, v1, 0x7f

    shl-int/lit8 v2, v2, 0xd

    or-int/2addr v0, v2

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    aget-byte v1, v1, v2

    and-int/lit8 v2, v1, 0x7f

    shl-int/lit8 v2, v2, 0x14

    or-int/2addr v0, v2

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    aget-byte v1, v1, v2

    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0x1b

    or-int/2addr v0, v1

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    goto :goto_0

    :cond_2
    const/high16 v1, -0x8000000

    or-int/2addr v0, v1

    goto :goto_0

    :cond_3
    const/high16 v1, -0x100000

    or-int/2addr v0, v1

    goto :goto_0

    :cond_4
    or-int/lit16 v0, v0, -0x2000

    goto :goto_0

    :cond_5
    or-int/lit8 v0, v0, -0x40

    goto :goto_0
.end method

.method private decodeNextString()Ljava/lang/String;
    .locals 5

    invoke-direct {p0}, Lcom/dchoc/toolkit/ServerSocketMessage;->decodeNextInt()I

    move-result v1

    if-gez v1, :cond_0

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Negative string length encountered."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/2addr v0, v1

    const v2, 0x493e0

    if-le v0, v2, :cond_1

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Too long string in message. Offset goes over limit for message length."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :try_start_0
    new-instance v0, Ljava/lang/String;

    iget-object v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    const-string/jumbo v4, "utf-8"

    invoke-direct {v0, v2, v3, v1, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const-string v0, "ERROR"

    goto :goto_0
.end method

.method private encodeInt(I)V
    .locals 6

    const/4 v5, 0x5

    const/4 v4, 0x4

    const/4 v3, 0x3

    const/4 v2, 0x2

    const/4 v1, 0x1

    if-gez p1, :cond_4

    const/16 v0, -0x40

    if-le p1, v0, :cond_0

    invoke-direct {p0, v1}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    and-int/lit8 v2, p1, 0x3f

    or-int/lit8 v2, v2, 0x40

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    :goto_0
    return-void

    :cond_0
    const/16 v0, -0x2000

    if-le p1, v0, :cond_1

    invoke-direct {p0, v2}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    and-int/lit8 v2, p1, 0x3f

    or-int/lit16 v2, v2, 0xc0

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x6

    and-int/lit8 v2, v2, 0x7f

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto :goto_0

    :cond_1
    const/high16 v0, -0x100000

    if-le p1, v0, :cond_2

    invoke-direct {p0, v3}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    and-int/lit8 v2, p1, 0x3f

    or-int/lit16 v2, v2, 0xc0

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x6

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0xd

    and-int/lit8 v2, v2, 0x7f

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto :goto_0

    :cond_2
    const/high16 v0, -0x8000000

    if-le p1, v0, :cond_3

    invoke-direct {p0, v4}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    and-int/lit8 v2, p1, 0x3f

    or-int/lit16 v2, v2, 0xc0

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x6

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0xd

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x14

    and-int/lit8 v2, v2, 0x7f

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto/16 :goto_0

    :cond_3
    invoke-direct {p0, v5}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    and-int/lit8 v2, p1, 0x3f

    or-int/lit16 v2, v2, 0xc0

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x6

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0xd

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x14

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x1b

    and-int/lit8 v2, v2, 0xf

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto/16 :goto_0

    :cond_4
    const/16 v0, 0x40

    if-ge p1, v0, :cond_5

    invoke-direct {p0, v1}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    and-int/lit8 v2, p1, 0x3f

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto/16 :goto_0

    :cond_5
    const/16 v0, 0x2000

    if-ge p1, v0, :cond_6

    invoke-direct {p0, v2}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    and-int/lit8 v2, p1, 0x3f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x6

    and-int/lit8 v2, v2, 0x7f

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto/16 :goto_0

    :cond_6
    const/high16 v0, 0x100000

    if-ge p1, v0, :cond_7

    invoke-direct {p0, v3}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    and-int/lit8 v2, p1, 0x3f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x6

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0xd

    and-int/lit8 v2, v2, 0x7f

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto/16 :goto_0

    :cond_7
    const/high16 v0, 0x8000000

    if-ge p1, v0, :cond_8

    invoke-direct {p0, v4}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    and-int/lit8 v2, p1, 0x3f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x6

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0xd

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x14

    and-int/lit8 v2, v2, 0x7f

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto/16 :goto_0

    :cond_8
    invoke-direct {p0, v5}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    and-int/lit8 v2, p1, 0x3f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x6

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0xd

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x14

    and-int/lit8 v2, v2, 0x7f

    or-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    shr-int/lit8 v2, p1, 0x1b

    and-int/lit8 v2, v2, 0xf

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto/16 :goto_0
.end method

.method private encodeString(Ljava/lang/String;)V
    .locals 5

    const/4 v4, 0x0

    if-nez p1, :cond_0

    invoke-direct {p0, v4}, Lcom/dchoc/toolkit/ServerSocketMessage;->encodeInt(I)V

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    const-string/jumbo v1, "utf-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_1
    array-length v1, v0

    invoke-direct {p0, v1}, Lcom/dchoc/toolkit/ServerSocketMessage;->encodeInt(I)V

    invoke-direct {p0, v1}, Lcom/dchoc/toolkit/ServerSocketMessage;->ensureCapacity(I)V

    iget-object v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v3, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    invoke-static {v0, v4, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    iput v4, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->bitOffset:I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method private ensureCapacity(I)V
    .locals 4

    const/4 v3, 0x0

    iget v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    add-int/2addr v0, p1

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    array-length v1, v1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    array-length v1, v1

    add-int/2addr v1, p1

    invoke-direct {p0}, Lcom/dchoc/toolkit/ServerSocketMessage;->getCapacityIncrement()I

    move-result v2

    add-int/2addr v1, v2

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    array-length v2, v0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_0
    return-void
.end method

.method private getCapacityIncrement()I
    .locals 1

    const/16 v0, 0x64

    return v0
.end method

.method private getEncodingLength()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->offset:I

    return v0
.end method

.method private getMessageBytes()[B
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    if-nez v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/ServerSocketMessage;->EMPTY_MESSAGE_BYTES:[B

    iput-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    :goto_0
    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    return-object v0

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/toolkit/ServerSocketMessage;->packMessageBytes()V

    goto :goto_0
.end method

.method private packMessageBytes()V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    array-length v0, v0

    invoke-direct {p0}, Lcom/dchoc/toolkit/ServerSocketMessage;->getEncodingLength()I

    move-result v1

    if-le v0, v1, :cond_0

    invoke-direct {p0}, Lcom/dchoc/toolkit/ServerSocketMessage;->getEncodingLength()I

    move-result v0

    new-array v0, v0, [B

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    invoke-direct {p0}, Lcom/dchoc/toolkit/ServerSocketMessage;->getEncodingLength()I

    move-result v2

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    :cond_0
    return-void
.end method


# virtual methods
.method public getBytes()[B
    .locals 5

    iget-boolean v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->readMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->initialLength:I

    new-array v0, v0, [B

    iget-object v1, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageBytes:[B

    iget v2, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->initialOffset:I

    const/4 v3, 0x0

    iget v4, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->initialLength:I

    invoke-static {v1, v2, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_0
    return-object v0

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/toolkit/ServerSocketMessage;->getMessageBytes()[B

    move-result-object v0

    goto :goto_0
.end method

.method public getSize()I
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->readMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->initialLength:I

    :goto_0
    return v0

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/toolkit/ServerSocketMessage;->getEncodingLength()I

    move-result v0

    goto :goto_0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/ServerSocketMessage;->messageType:I

    return v0
.end method

.method public readBoolean()Z
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported (yet)."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readByte()B
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readInt()I
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/toolkit/ServerSocketMessage;->decodeNextInt()I

    move-result v0

    return v0
.end method

.method public readShort()S
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readUTF()Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/toolkit/ServerSocketMessage;->decodeNextString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public readUnsignedByte()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readUnsignedShort()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public skip(I)V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeBoolean(Z)V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported (yet)."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeByte(B)V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeByte(I)V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeInt(I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/dchoc/toolkit/ServerSocketMessage;->encodeInt(I)V

    return-void
.end method

.method public writeShort(I)V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not supported."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeUTF(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/dchoc/toolkit/ServerSocketMessage;->encodeString(Ljava/lang/String;)V

    return-void
.end method
