.class Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;
.super Ljava/lang/Object;
.source "BinaryDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/org/apache/avro/io/BinaryDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "BufferAccessor"
.end annotation


# instance fields
.field private buf:[B

.field private final decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

.field detached:Z

.field private limit:I

.field private pos:I


# direct methods
.method private constructor <init>(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->detached:Z

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    return-void
.end method

.method synthetic constructor <init>(Lcom/flurry/org/apache/avro/io/BinaryDecoder;Lcom/flurry/org/apache/avro/io/BinaryDecoder$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;-><init>(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)V

    return-void
.end method


# virtual methods
.method detach()V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$300(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->buf:[B

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$400(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)I

    move-result v0

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->pos:I

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$500(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)I

    move-result v0

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->limit:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->detached:Z

    return-void
.end method

.method getBuf()[B
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->detached:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->buf:[B

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$300(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)[B

    move-result-object v0

    goto :goto_0
.end method

.method getLim()I
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->detached:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->limit:I

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$500(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)I

    move-result v0

    goto :goto_0
.end method

.method getPos()I
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->detached:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->pos:I

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$400(Lcom/flurry/org/apache/avro/io/BinaryDecoder;)I

    move-result v0

    goto :goto_0
.end method

.method setBuf([BII)V
    .locals 2

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->detached:Z

    if-eqz v0, :cond_0

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->buf:[B

    add-int v0, p2, p3

    iput v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->limit:I

    iput p2, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->pos:I

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0, p1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$302(Lcom/flurry/org/apache/avro/io/BinaryDecoder;[B)[B

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    add-int v1, p2, p3

    invoke-static {v0, v1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$502(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0, p2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$402(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0, p2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$602(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    goto :goto_0
.end method

.method setLimit(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->detached:Z

    if-eqz v0, :cond_0

    iput p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->limit:I

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0, p1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$502(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    goto :goto_0
.end method

.method setPos(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->detached:Z

    if-eqz v0, :cond_0

    iput p1, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->pos:I

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->decoder:Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    invoke-static {v0, p1}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->access$402(Lcom/flurry/org/apache/avro/io/BinaryDecoder;I)I

    goto :goto_0
.end method
