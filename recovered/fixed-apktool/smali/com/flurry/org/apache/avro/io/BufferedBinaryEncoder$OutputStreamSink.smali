.class Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$OutputStreamSink;
.super Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;
.source "BufferedBinaryEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "OutputStreamSink"
.end annotation


# instance fields
.field private final out:Ljava/io/OutputStream;


# direct methods
.method private constructor <init>(Ljava/io/OutputStream;)V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$ByteSink;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$OutputStreamSink;->out:Ljava/io/OutputStream;

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/OutputStream;Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$OutputStreamSink;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method


# virtual methods
.method protected innerFlush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$OutputStreamSink;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method protected innerWrite([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/io/BufferedBinaryEncoder$OutputStreamSink;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method
