.class final Lcom/flurry/android/h;
.super Lcom/flurry/android/an;
.source "SourceFile"


# instance fields
.field private synthetic a:Landroid/content/Context;

.field private synthetic b:Ljava/lang/String;

.field private synthetic c:Lcom/flurry/android/FlurryAdSize;

.field private synthetic d:Lcom/flurry/android/bo;


# direct methods
.method constructor <init>(Lcom/flurry/android/bo;Landroid/content/Context;Ljava/lang/String;Lcom/flurry/android/FlurryAdSize;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/h;->d:Lcom/flurry/android/bo;

    iput-object p2, p0, Lcom/flurry/android/h;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/flurry/android/h;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/flurry/android/h;->c:Lcom/flurry/android/FlurryAdSize;

    invoke-direct {p0}, Lcom/flurry/android/an;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    iget-object v0, p0, Lcom/flurry/android/h;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/flurry/android/ac;->c(Landroid/content/Context;)I

    move-result v2

    iget-object v0, p0, Lcom/flurry/android/h;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/flurry/android/ac;->d(Landroid/content/Context;)I

    move-result v3

    iget-object v0, p0, Lcom/flurry/android/h;->d:Lcom/flurry/android/bo;

    iget-object v1, p0, Lcom/flurry/android/h;->b:Ljava/lang/String;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/flurry/android/h;->c:Lcom/flurry/android/FlurryAdSize;

    invoke-virtual/range {v0 .. v5}, Lcom/flurry/android/bo;->a(Ljava/lang/String;IIZLcom/flurry/android/FlurryAdSize;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/h;->d:Lcom/flurry/android/bo;

    invoke-virtual {v1, v0}, Lcom/flurry/android/bo;->b(Ljava/util/List;)V

    return-void
.end method
