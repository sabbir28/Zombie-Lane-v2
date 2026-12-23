.class public final Lcom/fortumo/android/bw;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static volatile a:Lcom/fortumo/android/bw;

.field private static b:Ljava/lang/Object;


# instance fields
.field private c:Lcom/fortumo/android/bv;

.field private volatile d:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/fortumo/android/bw;->b:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/fortumo/android/bv;

    invoke-direct {v0, p1}, Lcom/fortumo/android/bv;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fortumo/android/bw;->c:Lcom/fortumo/android/bv;

    const/4 v0, 0x0

    iput v0, p0, Lcom/fortumo/android/bw;->d:I

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/fortumo/android/bw;
    .locals 2

    sget-object v0, Lcom/fortumo/android/bw;->a:Lcom/fortumo/android/bw;

    if-nez v0, :cond_1

    sget-object v1, Lcom/fortumo/android/bw;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/fortumo/android/bw;->a:Lcom/fortumo/android/bw;

    if-nez v0, :cond_0

    new-instance v0, Lcom/fortumo/android/bw;

    invoke-direct {v0, p0}, Lcom/fortumo/android/bw;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/fortumo/android/bw;->a:Lcom/fortumo/android/bw;

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    sget-object v0, Lcom/fortumo/android/bw;->a:Lcom/fortumo/android/bw;

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public final a()Landroid/database/sqlite/SQLiteDatabase;
    .locals 3

    sget-object v1, Lcom/fortumo/android/bw;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "openDatabase: dbConnections: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/fortumo/android/bw;->d:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget v0, p0, Lcom/fortumo/android/bw;->d:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/fortumo/android/bw;->d:I

    iget-object v0, p0, Lcom/fortumo/android/bw;->c:Lcom/fortumo/android/bv;

    invoke-virtual {v0}, Lcom/fortumo/android/bv;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final b()V
    .locals 3

    iget-object v0, p0, Lcom/fortumo/android/bw;->c:Lcom/fortumo/android/bv;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-object v1, Lcom/fortumo/android/bw;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "closeDatabase: dbConnections: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/fortumo/android/bw;->d:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget v0, p0, Lcom/fortumo/android/bw;->d:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/fortumo/android/bw;->d:I

    iget v0, p0, Lcom/fortumo/android/bw;->d:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/bw;->c:Lcom/fortumo/android/bv;

    invoke-virtual {v0}, Lcom/fortumo/android/bv;->close()V

    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
