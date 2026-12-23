.class public final Lcom/fortumo/android/ei;
.super Lcom/fortumo/android/ee;
.source "SourceFile"


# instance fields
.field private c:Lcom/fortumo/android/ej;

.field private d:Landroid/graphics/Bitmap;

.field private e:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/fortumo/android/ee;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/fortumo/android/ej;ILjava/lang/String;)V
    .locals 6

    iput-object p1, p0, Lcom/fortumo/android/ei;->c:Lcom/fortumo/android/ej;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fortumo/android/ei;->d:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/fortumo/android/ei;->e:I

    new-instance v0, Lcom/fortumo/android/eh;

    invoke-static {p3}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v1

    const/16 v2, 0xd

    const/16 v3, 0x9c4

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/fortumo/android/eh;-><init>(Ljava/net/URI;IIIB)V

    invoke-virtual {p0, v0}, Lcom/fortumo/android/ei;->b(Lcom/fortumo/android/eh;)V

    return-void
.end method

.method protected final a(Lcom/fortumo/android/ez;)V
    .locals 2

    iget-object v0, p1, Lcom/fortumo/android/ez;->a:Ljava/io/IOException;

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/ei;->d:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/fortumo/android/ei;->d:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Width:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/ei;->d:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Height: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/ei;->d:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :cond_0
    iget-object v0, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method protected final b(Lcom/fortumo/android/ez;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/ei;->c:Lcom/fortumo/android/ej;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ei;->d:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/fortumo/android/ez;->a:Ljava/io/IOException;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ei;->c:Lcom/fortumo/android/ej;

    iget v1, p0, Lcom/fortumo/android/ei;->e:I

    iget-object v2, p0, Lcom/fortumo/android/ei;->d:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1, v2}, Lcom/fortumo/android/ej;->a(ILandroid/graphics/Bitmap;)V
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
