.class final Lcom/dchoc/amagicbox/DBStore$DBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DBStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/DBStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DBHelper"
.end annotation


# static fields
.field public static final DB_NAME:Ljava/lang/String; = "aMagicBox.db"

.field protected static final DB_VERSION:I = 0x1

.field private static final EVENT_TBL_CREATE:Ljava/lang/String; = "CREATE TABLE crm_events (_id INTEGER PRIMARY KEY AUTOINCREMENT, timestamp TEXT NOT NULL, parameters);"


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "aMagicBox.db"

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_0

    const-string v0, "aMagicBox"

    const-string v1, "creating the tables..."

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v0, "CREATE TABLE crm_events (_id INTEGER PRIMARY KEY AUTOINCREMENT, timestamp TEXT NOT NULL, parameters);"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 2

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_0

    const-string v0, "aMagicBox"

    const-string/jumbo v1, "upgrading the DB to version-1...."

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v0, "DROP TABLE IF EXISTS crm_events"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/dchoc/amagicbox/DBStore$DBHelper;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method
