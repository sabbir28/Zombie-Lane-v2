.class final Lcom/fortumo/android/ea;
.super Ljava/lang/Thread;
.source "SourceFile"


# instance fields
.field private final a:Lcom/fortumo/android/df;

.field private final b:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method public constructor <init>(Lcom/fortumo/android/df;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-object p1, p0, Lcom/fortumo/android/ea;->a:Lcom/fortumo/android/df;

    iput-object p2, p0, Lcom/fortumo/android/ea;->b:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v1, p0, Lcom/fortumo/android/ea;->a:Lcom/fortumo/android/df;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/ea;->a:Lcom/fortumo/android/df;

    iget-object v2, p0, Lcom/fortumo/android/ea;->b:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0, v2}, Lcom/fortumo/android/df;->b(Landroid/database/sqlite/SQLiteDatabase;)Z

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
