.class public Lcom/dchoc/toolkit/AndroidDatabaseAdapter;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dchoc/toolkit/AndroidDatabaseAdapter$DatabaseHelper;
    }
.end annotation


# static fields
.field private static final CREATE_TABLE:Ljava/lang/String; = "create table millionaire( _id integer primary key autoincrement, key text not null, value blob not null, time_is integer not null);"

.field private static final DATABASE_NAME:Ljava/lang/String; = "dchoc.db"

.field private static final DATABASE_VERSION:I = 0x1

.field private static final STORED_KEY:Ljava/lang/String; = "key"

.field private static final STORED_VALUE:Ljava/lang/String; = "value"

.field private static final TABLE_NAME:Ljava/lang/String; = "millionaire"

.field private static final TIME_STAMP:Ljava/lang/String; = "time_is"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDatabaseHelper:Lcom/dchoc/toolkit/AndroidDatabaseAdapter$DatabaseHelper;

.field private mSQLiteDatabase:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->mContext:Landroid/content/Context;

    new-instance v0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter$DatabaseHelper;

    invoke-direct {v0, p1}, Lcom/dchoc/toolkit/AndroidDatabaseAdapter$DatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->mDatabaseHelper:Lcom/dchoc/toolkit/AndroidDatabaseAdapter$DatabaseHelper;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->mDatabaseHelper:Lcom/dchoc/toolkit/AndroidDatabaseAdapter$DatabaseHelper;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/AndroidDatabaseAdapter$DatabaseHelper;->close()V

    return-void
.end method

.method public getAllData()Landroid/database/Cursor;
    .locals 8

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->mSQLiteDatabase:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "millionaire"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "_id"

    aput-object v5, v2, v4

    const/4 v4, 0x1

    const-string v5, "key"

    aput-object v5, v2, v4

    const/4 v4, 0x2

    const-string/jumbo v5, "value"

    aput-object v5, v2, v4

    const/4 v4, 0x3

    const-string/jumbo v5, "time_is"

    aput-object v5, v2, v4

    move-object v4, v3

    move-object v5, v3

    move-object v6, v3

    move-object v7, v3

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public getData(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 8

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->mSQLiteDatabase:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "millionaire"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v5, "_id"

    aput-object v5, v2, v3

    const/4 v3, 0x1

    const-string v5, "key"

    aput-object v5, v2, v3

    const/4 v3, 0x2

    const-string/jumbo v5, "value"

    aput-object v5, v2, v3

    const/4 v3, 0x3

    const-string/jumbo v5, "time_is"

    aput-object v5, v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "key= \'"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\'"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v5, v4

    move-object v6, v4

    move-object v7, v4

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public insertData(Ljava/lang/String;[B)J
    .locals 4

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "key"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v1, "value"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    const-string/jumbo v1, "time_is"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->mSQLiteDatabase:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "millionaire"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public open()Lcom/dchoc/toolkit/AndroidDatabaseAdapter;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->mDatabaseHelper:Lcom/dchoc/toolkit/AndroidDatabaseAdapter$DatabaseHelper;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/AndroidDatabaseAdapter$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->mSQLiteDatabase:Landroid/database/sqlite/SQLiteDatabase;

    return-object p0
.end method

.method public updateData(Ljava/lang/String;[B)J
    .locals 5

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "key"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v1, "value"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    const-string/jumbo v1, "time_is"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->mSQLiteDatabase:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "millionaire"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "key = \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method
