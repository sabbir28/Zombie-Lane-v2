.class final Lcom/flurry/android/bl;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static a:I


# instance fields
.field private final b:I

.field private final c:J

.field private final d:Ljava/lang/String;

.field private e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/at;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    sput v0, Lcom/flurry/android/bl;->a:I

    return-void
.end method

.method constructor <init>(JLjava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/flurry/android/bl;->a:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/flurry/android/bl;->a:I

    iput v0, p0, Lcom/flurry/android/bl;->b:I

    iput-wide p1, p0, Lcom/flurry/android/bl;->c:J

    iput-object p3, p0, Lcom/flurry/android/bl;->d:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/bl;->e:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Ljava/io/DataInput;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Ljava/io/DataInput;->readInt()I

    move-result v0

    iput v0, p0, Lcom/flurry/android/bl;->b:I

    invoke-interface {p1}, Ljava/io/DataInput;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/flurry/android/bl;->c:J

    invoke-interface {p1}, Ljava/io/DataInput;->readUTF()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/bl;->d:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/bl;->e:Ljava/util/List;

    invoke-interface {p1}, Ljava/io/DataInput;->readShort()S

    move-result v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    iget-object v2, p0, Lcom/flurry/android/bl;->e:Ljava/util/List;

    new-instance v3, Lcom/flurry/android/at;

    invoke-direct {v3, p1}, Lcom/flurry/android/at;-><init>(Ljava/io/DataInput;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method final a()I
    .locals 1

    iget v0, p0, Lcom/flurry/android/bl;->b:I

    return v0
.end method

.method final a(Lcom/flurry/android/at;)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/bl;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method final a(Ljava/io/DataOutput;)V
    .locals 2

    iget v0, p0, Lcom/flurry/android/bl;->b:I

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeInt(I)V

    iget-wide v0, p0, Lcom/flurry/android/bl;->c:J

    invoke-interface {p1, v0, v1}, Ljava/io/DataOutput;->writeLong(J)V

    iget-object v0, p0, Lcom/flurry/android/bl;->d:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeUTF(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/flurry/android/bl;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeShort(I)V

    iget-object v0, p0, Lcom/flurry/android/bl;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/at;

    invoke-virtual {v0, p1}, Lcom/flurry/android/at;->a(Ljava/io/DataOutput;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method final b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/bl;->d:Ljava/lang/String;

    return-object v0
.end method

.method final c()J
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/bl;->c:J

    return-wide v0
.end method

.method final d()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/at;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/android/bl;->e:Ljava/util/List;

    return-object v0
.end method
