.class public final Lcom/fortumo/android/ek;
.super Lcom/fortumo/android/ee;
.source "SourceFile"


# instance fields
.field private c:Landroid/database/sqlite/SQLiteDatabase;

.field private d:Landroid/content/Context;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/fortumo/android/ee;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/fortumo/android/ek;->c:Landroid/database/sqlite/SQLiteDatabase;

    iput-object p1, p0, Lcom/fortumo/android/ek;->d:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method protected final a(Lcom/fortumo/android/ez;)V
    .locals 6

    const/4 v4, 0x1

    invoke-super {p0, p1}, Lcom/fortumo/android/ee;->a(Lcom/fortumo/android/ez;)V

    if-eqz p1, :cond_2

    iget v0, p1, Lcom/fortumo/android/ez;->c:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_2

    iget-object v0, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    if-eqz v0, :cond_2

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

    :goto_0
    if-eq v0, v4, :cond_1

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "payment"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-string v2, "product_name"

    invoke-interface {v1, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const-string/jumbo v3, "status"

    invoke-interface {v1, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/fortumo/android/ek;->g:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "CONFIRMED"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-string v3, "payment_code"

    invoke-interface {v1, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "a"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    new-instance v3, Lcom/fortumo/android/dg;

    iget-object v4, p0, Lcom/fortumo/android/ek;->f:Ljava/lang/String;

    iget-object v5, p0, Lcom/fortumo/android/ek;->e:Ljava/lang/String;

    invoke-direct {v3, v4, v5, v0, v1}, Lcom/fortumo/android/dg;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    iget-object v0, p0, Lcom/fortumo/android/ek;->g:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {v3, v0, v1}, Lcom/fortumo/android/dg;->a(Ljava/lang/String;I)Lcom/fortumo/android/dg;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/ek;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/dg;->a(Ljava/lang/String;)Lcom/fortumo/android/dg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fortumo/android/dg;->a()Lcom/fortumo/android/df;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/fortumo/android/df;->b(Ljava/lang/String;)Z

    iget-object v1, p0, Lcom/fortumo/android/ek;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/df;->b(Landroid/database/sqlite/SQLiteDatabase;)Z

    return-void

    :cond_0
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_1
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :catch_0
    move-exception v0

    instance-of v1, v0, Ljava/io/IOException;

    if-eqz v1, :cond_3

    check-cast v0, Ljava/io/IOException;

    throw v0

    :cond_3
    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    goto :goto_1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v2, 0x1

    const/4 v5, 0x0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-object p1, p0, Lcom/fortumo/android/ek;->f:Ljava/lang/String;

    iput-object p2, p0, Lcom/fortumo/android/ek;->e:Ljava/lang/String;

    iput-object p3, p0, Lcom/fortumo/android/ek;->g:Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/ek;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/fortumo/android/eu;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/ek;->h:Ljava/lang/String;

    new-array v0, v8, [Ljava/lang/String;

    aput-object p1, v0, v5

    iget-object v1, p0, Lcom/fortumo/android/ek;->d:Landroid/content/Context;

    invoke-static {v1}, Lcom/fortumo/android/eu;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    aput-object p3, v0, v6

    aput-object p2, v0, v7

    invoke-static {v0}, Lcom/fortumo/android/ek;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "%s/%s/%s/%s/%s/%s.xml"

    const/4 v3, 0x6

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "http://api.fortumo.com/api"

    aput-object v4, v3, v5

    const-string v4, "in-app-payments/list-by-product"

    aput-object v4, v3, v2

    aput-object p1, v3, v6

    iget-object v4, p0, Lcom/fortumo/android/ek;->h:Ljava/lang/String;

    aput-object v4, v3, v7

    aput-object p3, v3, v8

    const/4 v4, 0x5

    aput-object v0, v3, v4

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v1

    new-instance v0, Lcom/fortumo/android/eh;

    const/16 v3, 0x1388

    const/16 v4, 0x1388

    invoke-direct/range {v0 .. v5}, Lcom/fortumo/android/eh;-><init>(Ljava/net/URI;IIIB)V

    invoke-virtual {p0, v0}, Lcom/fortumo/android/ek;->a(Lcom/fortumo/android/eh;)Lcom/fortumo/android/ez;

    goto :goto_0
.end method
