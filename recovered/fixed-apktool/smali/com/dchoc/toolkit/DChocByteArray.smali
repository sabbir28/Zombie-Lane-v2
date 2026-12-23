.class public Lcom/dchoc/toolkit/DChocByteArray;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IByteArray;


# instance fields
.field private byteArrayOut:Ljava/io/ByteArrayOutputStream;

.field private data:[B

.field private dataIn:Ljava/io/DataInputStream;

.field private dataOut:Ljava/io/DataOutputStream;

.field private offset:I

.field private readMode:Z

.field private size:I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;
    .locals 3

    new-instance v0, Lcom/dchoc/toolkit/DChocByteArray;

    invoke-direct {v0}, Lcom/dchoc/toolkit/DChocByteArray;-><init>()V

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0, p1, p2}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    new-instance v2, Ljava/io/DataInputStream;

    invoke-direct {v2, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v2, v0, Lcom/dchoc/toolkit/DChocByteArray;->dataIn:Ljava/io/DataInputStream;

    iput-object p0, v0, Lcom/dchoc/toolkit/DChocByteArray;->data:[B

    iput p2, v0, Lcom/dchoc/toolkit/DChocByteArray;->size:I

    iput p1, v0, Lcom/dchoc/toolkit/DChocByteArray;->offset:I

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    return-object v0
.end method

.method public static createByteArrayForWriting()Lcom/dchoc/toolkit/DChocByteArray;
    .locals 3

    new-instance v0, Lcom/dchoc/toolkit/DChocByteArray;

    invoke-direct {v0}, Lcom/dchoc/toolkit/DChocByteArray;-><init>()V

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v1, v0, Lcom/dchoc/toolkit/DChocByteArray;->byteArrayOut:Ljava/io/ByteArrayOutputStream;

    new-instance v1, Ljava/io/DataOutputStream;

    iget-object v2, v0, Lcom/dchoc/toolkit/DChocByteArray;->byteArrayOut:Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v1, v0, Lcom/dchoc/toolkit/DChocByteArray;->dataOut:Ljava/io/DataOutputStream;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    return-object v0
.end method


# virtual methods
.method public getBytes()[B
    .locals 5

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->offset:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->size:I

    iget-object v1, p0, Lcom/dchoc/toolkit/DChocByteArray;->data:[B

    array-length v1, v1

    if-eq v0, v1, :cond_1

    :cond_0
    iget v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->size:I

    new-array v0, v0, [B

    iget-object v1, p0, Lcom/dchoc/toolkit/DChocByteArray;->data:[B

    iget v2, p0, Lcom/dchoc/toolkit/DChocByteArray;->offset:I

    const/4 v3, 0x0

    iget v4, p0, Lcom/dchoc/toolkit/DChocByteArray;->size:I

    invoke-static {v1, v2, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->data:[B

    goto :goto_0

    :cond_2
    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataOut:Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->byteArrayOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->byteArrayOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method public getSize()I
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->size:I

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->byteArrayOut:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    goto :goto_0
.end method

.method public outputArrayForReading(Ljava/lang/String;)V
    .locals 7

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    if-eqz v0, :cond_4

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "DChocByteArray.outputArray()"

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v5

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "byte[] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "= {"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move v0, v1

    :goto_0
    array-length v2, v5

    if-ge v0, v2, :cond_3

    array-length v2, v5

    add-int/lit8 v2, v2, -0x1e

    if-ge v0, v2, :cond_1

    const-string v2, " "

    move-object v3, v2

    move v2, v1

    :goto_1
    const/16 v4, 0x1e

    if-ge v2, v4, :cond_0

    array-length v4, v5

    if-ge v0, v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-byte v4, v5, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v0, 0x1

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move v0, v4

    goto :goto_1

    :cond_0
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v2, " "

    array-length v3, v5

    sub-int v6, v3, v0

    move-object v3, v2

    move v2, v1

    :goto_2
    if-ge v2, v6, :cond_2

    array-length v4, v5

    if-ge v0, v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-byte v4, v5, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v0, 0x1

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move v0, v4

    goto :goto_2

    :cond_2
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_3
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string/jumbo v1, "};"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public readBoolean()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataIn:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readBoolean()Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v0

    :goto_0
    return v0

    :catch_0
    move-exception v0

    throw v0

    :catch_1
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public readByte()B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataIn:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v0

    :goto_0
    return v0

    :catch_0
    move-exception v0

    throw v0

    :catch_1
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public readInt()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataIn:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v0

    :goto_0
    return v0

    :catch_0
    move-exception v0

    throw v0

    :catch_1
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public readShort()S
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataIn:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readShort()S
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v0

    :goto_0
    return v0

    :catch_0
    move-exception v0

    throw v0

    :catch_1
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public readUTF()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataIn:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    throw v0

    :catch_1
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public readUnsignedByte()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataIn:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v0

    :goto_0
    return v0

    :catch_0
    move-exception v0

    throw v0

    :catch_1
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public readUnsignedShort()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataIn:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v0

    :goto_0
    return v0

    :catch_0
    move-exception v0

    throw v0

    :catch_1
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public skip(I)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataIn:Ljava/io/DataInputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataInputStream;->skipBytes(I)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public writeBoolean(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataOut:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeBoolean(Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public writeByte(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataOut:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeByte(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public writeBytes(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataOut:Ljava/io/DataOutputStream;

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public writeChars(Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataOut:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeChars(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public writeInt(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataOut:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public writeShort(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataOut:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public writeUTF(Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->readMode:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/DChocByteArray;->dataOut:Ljava/io/DataOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
