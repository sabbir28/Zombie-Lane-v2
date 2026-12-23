.class final Lcom/fortumo/android/v;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field final a:Ljava/lang/String;

.field b:Lcom/fortumo/android/x;

.field private c:B

.field private d:J

.field private e:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/fortumo/android/v;J)V
    .locals 2

    iget-object v0, p1, Lcom/fortumo/android/v;->a:Ljava/lang/String;

    iget-byte v1, p1, Lcom/fortumo/android/v;->c:B

    invoke-direct {p0, v0, v1, p2, p3}, Lcom/fortumo/android/v;-><init>(Ljava/lang/String;BJ)V

    iget-object v0, p1, Lcom/fortumo/android/v;->b:Lcom/fortumo/android/x;

    iput-object v0, p0, Lcom/fortumo/android/v;->b:Lcom/fortumo/android/x;

    iget-wide v0, p1, Lcom/fortumo/android/v;->d:J

    iput-wide v0, p0, Lcom/fortumo/android/v;->d:J

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;BJ)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/v;->e:Ljava/util/List;

    iput-object p1, p0, Lcom/fortumo/android/v;->a:Ljava/lang/String;

    iput-byte p2, p0, Lcom/fortumo/android/v;->c:B

    iget-object v0, p0, Lcom/fortumo/android/v;->e:Ljava/util/List;

    new-instance v1, Lcom/fortumo/android/q;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p3, p4}, Lcom/fortumo/android/q;-><init>(BJ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method final a()J
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/v;->e:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/q;

    iget-wide v0, v0, Lcom/fortumo/android/q;->a:J

    return-wide v0
.end method

.method final a(Lcom/fortumo/android/q;)V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/v;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "{hook: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/fortumo/android/v;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", ad: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/fortumo/android/v;->b:Lcom/fortumo/android/x;

    iget-object v2, v2, Lcom/fortumo/android/x;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", transitions: ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/fortumo/android/v;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/q;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string v0, "]}"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
