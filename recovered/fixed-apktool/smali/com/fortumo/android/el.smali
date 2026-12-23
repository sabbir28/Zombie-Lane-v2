.class public final Lcom/fortumo/android/el;
.super Lcom/fortumo/android/ee;
.source "SourceFile"


# instance fields
.field private c:Lcom/fortumo/android/ds;

.field private d:Lcom/fortumo/android/cy;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Landroid/content/Context;

.field private h:Ljava/lang/String;

.field private i:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/fortumo/android/ee;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fortumo/android/el;->d:Lcom/fortumo/android/cy;

    iput-object p1, p0, Lcom/fortumo/android/el;->g:Landroid/content/Context;

    iput-boolean p2, p0, Lcom/fortumo/android/el;->i:Z

    return-void
.end method


# virtual methods
.method public final a(Lcom/fortumo/android/ds;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V
    .locals 6

    iput-object p1, p0, Lcom/fortumo/android/el;->c:Lcom/fortumo/android/ds;

    iput-object p2, p0, Lcom/fortumo/android/el;->e:Ljava/lang/String;

    iput-object p3, p0, Lcom/fortumo/android/el;->f:Ljava/lang/String;

    iput-object p6, p0, Lcom/fortumo/android/el;->h:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 v1, 0x1

    aput-object p3, v0, v1

    invoke-static {v0}, Lcom/fortumo/android/el;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/el;->g:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v1, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "%s/%s/%s.%s.xml?mcc=%d&mnc=%d&locale=%s&network_type=%s"

    const/16 v3, 0x8

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const-string v5, "http://api.fortumo.com/api"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-string/jumbo v5, "services/7"

    aput-object v5, v3, v4

    const/4 v4, 0x2

    aput-object p2, v3, v4

    const/4 v4, 0x3

    aput-object v0, v3, v4

    const/4 v0, 0x4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v0

    const/4 v0, 0x5

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v0

    const/4 v0, 0x6

    aput-object v1, v3, v0

    const/4 v0, 0x7

    iget-object v1, p0, Lcom/fortumo/android/el;->g:Landroid/content/Context;

    invoke-static {v1}, Lcom/fortumo/android/eu;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v0

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v1

    :goto_0
    iget-boolean v0, p0, Lcom/fortumo/android/el;->i:Z

    if-eqz v0, :cond_1

    const/4 v2, 0x2

    const/16 v3, 0x2710

    :goto_1
    new-instance v0, Lcom/fortumo/android/eh;

    const/16 v4, 0x1388

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/fortumo/android/eh;-><init>(Ljava/net/URI;IIIB)V

    invoke-virtual {p0, v0}, Lcom/fortumo/android/el;->b(Lcom/fortumo/android/eh;)V

    return-void

    :cond_0
    const-string v2, "%s/%s/%s.%s.xml?mcc=%d&mnc=%d&locale=%s&network_type=%s&sku=%s"

    const/16 v3, 0x9

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const-string v5, "http://api.fortumo.com/api"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-string/jumbo v5, "services/7"

    aput-object v5, v3, v4

    const/4 v4, 0x2

    aput-object p2, v3, v4

    const/4 v4, 0x3

    aput-object v0, v3, v4

    const/4 v0, 0x4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v0

    const/4 v0, 0x5

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v0

    const/4 v0, 0x6

    aput-object v1, v3, v0

    const/4 v0, 0x7

    iget-object v1, p0, Lcom/fortumo/android/el;->g:Landroid/content/Context;

    invoke-static {v1}, Lcom/fortumo/android/eu;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v0

    const/16 v0, 0x8

    iget-object v1, p0, Lcom/fortumo/android/el;->h:Ljava/lang/String;

    aput-object v1, v3, v0

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    const/16 v3, 0x1388

    goto :goto_1
.end method

.method protected final a(Lcom/fortumo/android/ez;)V
    .locals 4

    invoke-super {p0, p1}, Lcom/fortumo/android/ee;->a(Lcom/fortumo/android/ez;)V

    new-instance v0, Lcom/fortumo/android/et;

    iget-object v1, p0, Lcom/fortumo/android/el;->g:Landroid/content/Context;

    iget-object v2, p0, Lcom/fortumo/android/el;->e:Ljava/lang/String;

    iget-object v3, p0, Lcom/fortumo/android/el;->f:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/fortumo/android/et;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/fortumo/android/el;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/et;->a(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/et;->a(Ljava/io/InputStream;)Lcom/fortumo/android/cy;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/el;->d:Lcom/fortumo/android/cy;

    iget-object v0, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method protected final b(Lcom/fortumo/android/ez;)V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/el;->d:Lcom/fortumo/android/cy;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/fortumo/android/ez;->a:Ljava/io/IOException;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/el;->c:Lcom/fortumo/android/ds;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/el;->c:Lcom/fortumo/android/ds;

    iget-object v1, p0, Lcom/fortumo/android/el;->d:Lcom/fortumo/android/cy;

    invoke-interface {v0, v1}, Lcom/fortumo/android/ds;->a(Lcom/fortumo/android/cy;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/el;->c:Lcom/fortumo/android/ds;

    iget-object v1, p1, Lcom/fortumo/android/ez;->a:Ljava/io/IOException;

    invoke-interface {v0, v1}, Lcom/fortumo/android/ds;->a(Ljava/io/IOException;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    iget-object v1, p0, Lcom/fortumo/android/el;->c:Lcom/fortumo/android/ds;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/fortumo/android/el;->c:Lcom/fortumo/android/ds;

    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, Lcom/fortumo/android/ds;->a(Ljava/io/IOException;)V

    goto :goto_0
.end method
