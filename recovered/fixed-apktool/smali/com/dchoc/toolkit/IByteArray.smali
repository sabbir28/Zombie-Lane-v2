.class public interface abstract Lcom/dchoc/toolkit/IByteArray;
.super Ljava/lang/Object;


# virtual methods
.method public abstract getBytes()[B
.end method

.method public abstract getSize()I
.end method

.method public abstract readBoolean()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation
.end method

.method public abstract readByte()B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation
.end method

.method public abstract readInt()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation
.end method

.method public abstract readShort()S
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation
.end method

.method public abstract readUTF()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation
.end method

.method public abstract readUnsignedByte()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation
.end method

.method public abstract readUnsignedShort()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation
.end method

.method public abstract skip(I)V
.end method

.method public abstract writeBoolean(Z)V
.end method

.method public abstract writeByte(I)V
.end method

.method public abstract writeInt(I)V
.end method

.method public abstract writeShort(I)V
.end method

.method public abstract writeUTF(Ljava/lang/String;)V
.end method
