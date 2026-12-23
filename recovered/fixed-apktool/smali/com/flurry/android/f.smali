.class final Lcom/flurry/android/f;
.super Lcom/flurry/android/an;
.source "SourceFile"


# instance fields
.field private synthetic a:Landroid/content/Context;

.field private synthetic b:Lcom/flurry/android/bo;


# direct methods
.method constructor <init>(Lcom/flurry/android/bo;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/f;->b:Lcom/flurry/android/bo;

    iput-object p2, p0, Lcom/flurry/android/f;->a:Landroid/content/Context;

    invoke-direct {p0}, Lcom/flurry/android/an;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    iget-object v0, p0, Lcom/flurry/android/f;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/flurry/android/ac;->c(Landroid/content/Context;)I

    move-result v2

    iget-object v0, p0, Lcom/flurry/android/f;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/flurry/android/ac;->d(Landroid/content/Context;)I

    move-result v3

    iget-object v0, p0, Lcom/flurry/android/f;->b:Lcom/flurry/android/bo;

    const-string v1, ""

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/android/bo;->a(Ljava/lang/String;IIZLcom/flurry/android/FlurryAdSize;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/f;->b:Lcom/flurry/android/bo;

    invoke-virtual {v1, v0}, Lcom/flurry/android/bo;->b(Ljava/util/List;)V

    return-void
.end method
