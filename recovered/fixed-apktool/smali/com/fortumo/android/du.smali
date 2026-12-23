.class public final Lcom/fortumo/android/du;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/fortumo/android/cv;


# direct methods
.method constructor <init>(Lcom/fortumo/android/cv;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/du;->a:Lcom/fortumo/android/cv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/telephony/SmsMessage;)Z
    .locals 10

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v4, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/fortumo/android/du;->a:Lcom/fortumo/android/cv;

    invoke-static {v0}, Lcom/fortumo/android/cv;->c(Lcom/fortumo/android/cv;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v0, p0, Lcom/fortumo/android/du;->a:Lcom/fortumo/android/cv;

    invoke-static {v0}, Lcom/fortumo/android/cv;->c(Lcom/fortumo/android/cv;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v1, v2

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/cd;

    invoke-virtual {v0}, Lcom/fortumo/android/cd;->d()Ljava/lang/String;

    move-result-object v6

    const-string v7, "mt"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {p1}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Lcom/fortumo/android/cd;->e()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    move v1, v2

    :goto_1
    invoke-virtual {v0}, Lcom/fortumo/android/cd;->c()I

    move-result v6

    if-ge v1, v6, :cond_0

    invoke-virtual {v0, v1}, Lcom/fortumo/android/cd;->a(I)Lcom/fortumo/android/bx;

    move-result-object v6

    new-instance v7, Lcom/fortumo/android/cb;

    const-string v8, "content"

    invoke-virtual {p1}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9, v3}, Lcom/fortumo/android/cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v6, v7}, Lcom/fortumo/android/bx;->a(Lcom/fortumo/android/cb;)V

    iget-object v6, p0, Lcom/fortumo/android/du;->a:Lcom/fortumo/android/cv;

    iget-object v6, v6, Lcom/fortumo/android/cv;->f:Lcom/fortumo/android/cy;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/cd;->a(I)Lcom/fortumo/android/bx;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/fortumo/android/cy;->a(Lcom/fortumo/android/bx;)V

    iget-object v6, p0, Lcom/fortumo/android/du;->a:Lcom/fortumo/android/cv;

    invoke-static {v6}, Lcom/fortumo/android/cv;->f(Lcom/fortumo/android/cv;)Ljava/lang/Object;

    move-result-object v6

    monitor-enter v6

    :try_start_0
    iget-object v7, p0, Lcom/fortumo/android/du;->a:Lcom/fortumo/android/cv;

    invoke-static {v7}, Lcom/fortumo/android/cv;->f(Lcom/fortumo/android/cv;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->notify()V

    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v6

    throw v0

    :cond_0
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v0, v3

    :goto_2
    move v1, v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/du;->a:Lcom/fortumo/android/cv;

    invoke-static {v0}, Lcom/fortumo/android/cv;->c(Lcom/fortumo/android/cv;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v4}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    return v1

    :cond_2
    move v0, v1

    goto :goto_2
.end method
