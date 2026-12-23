.class final Lcom/flurry/android/x;
.super Landroid/widget/RelativeLayout;
.source "SourceFile"


# instance fields
.field private a:Lcom/flurry/android/bo;

.field private b:Landroid/content/Context;

.field private c:Ljava/lang/String;

.field private d:Lcom/flurry/android/FlurryAdSize;

.field private e:Landroid/view/ViewGroup;

.field private f:I

.field private g:Z


# direct methods
.method constructor <init>(Lcom/flurry/android/bo;Landroid/content/Context;Ljava/lang/String;Landroid/view/ViewGroup;)V
    .locals 6

    sget-object v5, Lcom/flurry/android/FlurryAdSize;->BANNER_BOTTOM:Lcom/flurry/android/FlurryAdSize;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/flurry/android/x;-><init>(Lcom/flurry/android/bo;Landroid/content/Context;Ljava/lang/String;Landroid/view/ViewGroup;Lcom/flurry/android/FlurryAdSize;)V

    return-void
.end method

.method private constructor <init>(Lcom/flurry/android/bo;Landroid/content/Context;Ljava/lang/String;Landroid/view/ViewGroup;Lcom/flurry/android/FlurryAdSize;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/flurry/android/x;->a:Lcom/flurry/android/bo;

    iput-object p2, p0, Lcom/flurry/android/x;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/flurry/android/x;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/flurry/android/x;->e:Landroid/view/ViewGroup;

    iput v0, p0, Lcom/flurry/android/x;->f:I

    iput-boolean v0, p0, Lcom/flurry/android/x;->g:Z

    iput-object p5, p0, Lcom/flurry/android/x;->d:Lcom/flurry/android/FlurryAdSize;

    return-void
.end method


# virtual methods
.method final a()I
    .locals 1

    iget v0, p0, Lcom/flurry/android/x;->f:I

    return v0
.end method

.method final a(I)V
    .locals 0

    iput p1, p0, Lcom/flurry/android/x;->f:I

    return-void
.end method

.method final a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/flurry/android/x;->g:Z

    return-void
.end method

.method final b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/android/x;->g:Z

    return v0
.end method

.method final c()Landroid/view/ViewGroup;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/x;->e:Landroid/view/ViewGroup;

    return-object v0
.end method

.method final d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/x;->c:Ljava/lang/String;

    return-object v0
.end method

.method final e()Lcom/flurry/android/r;
    .locals 3

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/x;->getChildCount()I

    move-result v0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_0

    move-object v0, v1

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/flurry/android/x;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    :try_start_0
    check-cast v0, Lcom/flurry/android/r;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v0, v1

    goto :goto_0
.end method

.method final f()V
    .locals 7

    invoke-virtual {p0}, Lcom/flurry/android/x;->e()Lcom/flurry/android/r;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/flurry/android/r;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/x;->a:Lcom/flurry/android/bo;

    iget-object v1, p0, Lcom/flurry/android/x;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/flurry/android/x;->c:Ljava/lang/String;

    iget-object v3, p0, Lcom/flurry/android/x;->d:Lcom/flurry/android/FlurryAdSize;

    iget-object v4, p0, Lcom/flurry/android/x;->e:Landroid/view/ViewGroup;

    const-wide/16 v5, 0x1

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/bo;->a(Landroid/content/Context;Ljava/lang/String;Lcom/flurry/android/FlurryAdSize;Landroid/view/ViewGroup;J)Z

    :cond_0
    return-void
.end method
