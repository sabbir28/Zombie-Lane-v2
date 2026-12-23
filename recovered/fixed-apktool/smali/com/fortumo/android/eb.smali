.class public final Lcom/fortumo/android/eb;
.super Lcom/fortumo/android/ee;
.source "SourceFile"


# instance fields
.field private c:Landroid/database/sqlite/SQLiteDatabase;

.field private d:Lcom/fortumo/android/ec;

.field private e:Lcom/fortumo/android/df;

.field private f:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1}, Lcom/fortumo/android/ee;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fortumo/android/eb;->c:Landroid/database/sqlite/SQLiteDatabase;

    iput-object v0, p0, Lcom/fortumo/android/eb;->d:Lcom/fortumo/android/ec;

    iput-object v0, p0, Lcom/fortumo/android/eb;->e:Lcom/fortumo/android/df;

    iput-object p2, p0, Lcom/fortumo/android/eb;->c:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/eb;->f:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/eb;->f:Z

    return-void
.end method

.method public final a(Lcom/fortumo/android/df;)V
    .locals 2

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/fortumo/android/eb;->a(Lcom/fortumo/android/df;Lcom/fortumo/android/ec;ZI)V

    return-void
.end method

.method public final a(Lcom/fortumo/android/df;Lcom/fortumo/android/ec;ZI)V
    .locals 9

    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/fortumo/android/eb;->e:Lcom/fortumo/android/df;

    iput-object p2, p0, Lcom/fortumo/android/eb;->d:Lcom/fortumo/android/ec;

    new-array v0, v8, [Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/df;->g()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    invoke-virtual {p1}, Lcom/fortumo/android/df;->i()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-virtual {p1}, Lcom/fortumo/android/df;->n()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v6

    invoke-virtual {p1}, Lcom/fortumo/android/df;->j()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v7

    invoke-static {v0}, Lcom/fortumo/android/eb;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "%s/%s/%s/%s/%s/%s.xml"

    const/4 v2, 0x6

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "http://api.fortumo.com/api"

    aput-object v3, v2, v5

    const-string v3, "in-app-payments/confirm"

    aput-object v3, v2, v4

    invoke-virtual {p1}, Lcom/fortumo/android/df;->g()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-virtual {p1}, Lcom/fortumo/android/df;->i()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v7

    invoke-virtual {p1}, Lcom/fortumo/android/df;->n()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v8

    const/4 v3, 0x5

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v1

    new-instance v0, Lcom/fortumo/android/eh;

    const/16 v3, 0x1388

    const/16 v4, 0x1388

    move v2, p4

    invoke-direct/range {v0 .. v5}, Lcom/fortumo/android/eh;-><init>(Ljava/net/URI;IIIB)V

    if-eqz p3, :cond_1

    invoke-virtual {p0, v0}, Lcom/fortumo/android/eb;->a(Lcom/fortumo/android/eh;)Lcom/fortumo/android/ez;

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Lcom/fortumo/android/eb;->b(Lcom/fortumo/android/eh;)V

    goto :goto_0
.end method

.method protected final a(Lcom/fortumo/android/ez;)V
    .locals 4

    const/4 v3, 0x2

    invoke-super {p0, p1}, Lcom/fortumo/android/ee;->a(Lcom/fortumo/android/ez;)V

    iget-object v0, p0, Lcom/fortumo/android/eb;->e:Lcom/fortumo/android/df;

    invoke-virtual {v0}, Lcom/fortumo/android/df;->f()I

    move-result v0

    iget-boolean v1, p0, Lcom/fortumo/android/eb;->f:Z

    if-eqz v1, :cond_2

    if-eq v0, v3, :cond_0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Aborting BillingStatusPoller because of local final billing status ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget-object v0, p0, Lcom/fortumo/android/eb;->e:Lcom/fortumo/android/df;

    if-eqz v0, :cond_5

    if-eqz p1, :cond_5

    iget v0, p1, Lcom/fortumo/android/ez;->c:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_5

    iget-object v0, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    if-eqz v0, :cond_5

    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    iget-object v0, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    :goto_1
    const/4 v2, 0x1

    if-eq v0, v2, :cond_7

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-ne v0, v3, :cond_6

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "status"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SECERR"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "NOREQ"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "NOTCONFIRMED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :catch_0
    move-exception v0

    throw v0

    :cond_4
    :try_start_1
    iget-object v1, p0, Lcom/fortumo/android/eb;->e:Lcom/fortumo/android/df;

    invoke-virtual {v1, v0}, Lcom/fortumo/android/df;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/eb;->e:Lcom/fortumo/android/df;

    iget-object v1, p0, Lcom/fortumo/android/eb;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/df;->c(Landroid/database/sqlite/SQLiteDatabase;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_6
    :try_start_2
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    goto :goto_1

    :cond_7
    iget-object v0, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2
.end method

.method protected final b(Lcom/fortumo/android/ez;)V
    .locals 2

    :try_start_0
    iget-object v0, p1, Lcom/fortumo/android/ez;->a:Ljava/io/IOException;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/eb;->d:Lcom/fortumo/android/ec;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/eb;->e:Lcom/fortumo/android/df;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/eb;->d:Lcom/fortumo/android/ec;

    iget-object v1, p0, Lcom/fortumo/android/eb;->e:Lcom/fortumo/android/df;

    invoke-interface {v0, v1}, Lcom/fortumo/android/ec;->a(Lcom/fortumo/android/df;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    goto :goto_0
.end method
