.class public final Lcom/fortumo/android/dc;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/fortumo/android/dl;


# instance fields
.field protected a:Landroid/database/sqlite/SQLiteDatabase;

.field private b:Lcom/fortumo/android/cy;

.field private c:Landroid/content/Context;

.field private d:Lcom/fortumo/android/dm;

.field private e:Lcom/fortumo/android/bw;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/dc;)Lcom/fortumo/android/cy;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/dc;->b:Lcom/fortumo/android/cy;

    return-object v0
.end method

.method static synthetic b(Lcom/fortumo/android/dc;)Lcom/fortumo/android/dm;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/dc;->d:Lcom/fortumo/android/dm;

    return-object v0
.end method

.method static synthetic c(Lcom/fortumo/android/dc;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/dc;->c:Landroid/content/Context;

    return-object v0
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/dc;->e:Lcom/fortumo/android/bw;

    invoke-virtual {v0}, Lcom/fortumo/android/bw;->b()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fortumo/android/dc;->c:Landroid/content/Context;

    return-void
.end method

.method public final a(Landroid/content/Context;Lcom/fortumo/android/bw;)V
    .locals 1

    iput-object p1, p0, Lcom/fortumo/android/dc;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/fortumo/android/dc;->e:Lcom/fortumo/android/bw;

    iget-object v0, p0, Lcom/fortumo/android/dc;->a:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/dc;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p2}, Lcom/fortumo/android/bw;->a()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/dc;->a:Landroid/database/sqlite/SQLiteDatabase;

    :cond_1
    return-void
.end method

.method public final a(Lcom/fortumo/android/cy;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BasePaymentProcessor.setService "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iput-object p1, p0, Lcom/fortumo/android/dc;->b:Lcom/fortumo/android/cy;

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/fortumo/android/cy;->b()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public final a(Lcom/fortumo/android/df;)V
    .locals 1

    new-instance v0, Lcom/fortumo/android/dd;

    invoke-direct {v0, p0, p1}, Lcom/fortumo/android/dd;-><init>(Lcom/fortumo/android/dc;Lcom/fortumo/android/df;)V

    invoke-virtual {v0}, Lcom/fortumo/android/dd;->start()V

    return-void
.end method

.method public final a(Lcom/fortumo/android/dm;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/dc;->d:Lcom/fortumo/android/dm;

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method
