.class final Lcom/flurry/android/n;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/util/List",
        "<",
        "Lcom/flurry/android/AdUnit;",
        ">;>;"
    }
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private c:Lcom/flurry/android/FlurryAdSize;

.field private d:Landroid/view/ViewGroup;

.field private e:Z

.field private f:Z

.field private synthetic g:Lcom/flurry/android/bo;


# direct methods
.method public constructor <init>(Lcom/flurry/android/bo;Landroid/content/Context;Ljava/lang/String;Lcom/flurry/android/FlurryAdSize;Landroid/view/ViewGroup;ZZ)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/n;->g:Lcom/flurry/android/bo;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p2, p0, Lcom/flurry/android/n;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/flurry/android/n;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/flurry/android/n;->c:Lcom/flurry/android/FlurryAdSize;

    iput-object p5, p0, Lcom/flurry/android/n;->d:Landroid/view/ViewGroup;

    iput-boolean p7, p0, Lcom/flurry/android/n;->e:Z

    iput-boolean p6, p0, Lcom/flurry/android/n;->f:Z

    return-void
.end method

.method private varargs a()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/AdUnit;",
            ">;"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/flurry/android/n;->d:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    iget-object v0, p0, Lcom/flurry/android/n;->d:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v3

    iget-object v0, p0, Lcom/flurry/android/n;->g:Lcom/flurry/android/bo;

    iget-object v1, p0, Lcom/flurry/android/n;->b:Ljava/lang/String;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/flurry/android/n;->c:Lcom/flurry/android/FlurryAdSize;

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/android/bo;->a(Ljava/lang/String;IIZLcom/flurry/android/FlurryAdSize;)Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0
.end method


# virtual methods
.method protected final bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-direct {p0}, Lcom/flurry/android/n;->a()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected final bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 4

    check-cast p1, Ljava/util/List;

    :try_start_0
    iget-object v0, p0, Lcom/flurry/android/n;->g:Lcom/flurry/android/bo;

    iget-object v0, v0, Lcom/flurry/android/bo;->c:Lcom/flurry/android/aa;

    invoke-virtual {v0, p1}, Lcom/flurry/android/aa;->a(Ljava/util/List;)V

    iget-boolean v0, p0, Lcom/flurry/android/n;->f:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/flurry/android/n;->e:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/n;->g:Lcom/flurry/android/bo;

    iget-object v1, p0, Lcom/flurry/android/n;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/flurry/android/n;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/flurry/android/bo;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/flurry/android/n;->f:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/flurry/android/n;->e:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/n;->g:Lcom/flurry/android/bo;

    iget-object v1, p0, Lcom/flurry/android/n;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/flurry/android/n;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/flurry/android/n;->d:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1, v2, v3}, Lcom/flurry/android/bo;->a(Landroid/content/Context;Ljava/lang/String;Landroid/view/ViewGroup;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method
