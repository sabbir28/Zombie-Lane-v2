.class final Lcom/fortumo/android/n;
.super Lcom/fortumo/android/k;
.source "SourceFile"


# instance fields
.field a:B


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/fortumo/android/k;-><init>()V

    return-void
.end method

.method constructor <init>(Ljava/io/DataInput;)V
    .locals 1

    invoke-direct {p0}, Lcom/fortumo/android/k;-><init>()V

    invoke-interface {p1}, Ljava/io/DataInput;->readByte()B

    move-result v0

    iput-byte v0, p0, Lcom/fortumo/android/n;->a:B

    invoke-interface {p1}, Ljava/io/DataInput;->readUTF()Ljava/lang/String;

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    invoke-interface {p1}, Ljava/io/DataInput;->readUTF()Ljava/lang/String;

    invoke-interface {p1}, Ljava/io/DataInput;->readUnsignedShort()I

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    invoke-interface {p1}, Ljava/io/DataInput;->readUTF()Ljava/lang/String;

    invoke-interface {p1}, Ljava/io/DataInput;->readUnsignedShort()I

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    invoke-interface {p1}, Ljava/io/DataInput;->readUTF()Ljava/lang/String;

    invoke-interface {p1}, Ljava/io/DataInput;->readUnsignedShort()I

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    return-void
.end method
