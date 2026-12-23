.class public final Lcom/fortumo/android/a;
.super Lcom/fortumo/android/k;
.source "SourceFile"


# instance fields
.field a:J

.field private b:[B


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/fortumo/android/k;-><init>()V

    return-void
.end method

.method constructor <init>(Ljava/io/DataInput;)V
    .locals 2

    invoke-direct {p0}, Lcom/fortumo/android/k;-><init>()V

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/fortumo/android/a;->a:J

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    invoke-interface {p1}, Ljava/io/DataInput;->readUTF()Ljava/lang/String;

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/fortumo/android/a;->b:[B

    iget-object v0, p0, Lcom/fortumo/android/a;->b:[B

    invoke-interface {p1, v0}, Ljava/io/DataInput;->readFully([B)V

    return-void
.end method
