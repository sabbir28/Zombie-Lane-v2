.class final Lcom/flurry/android/d;
.super Lcom/flurry/android/an;
.source "SourceFile"


# instance fields
.field private synthetic a:Landroid/content/Context;

.field private synthetic b:Ljava/lang/String;

.field private synthetic c:Lcom/flurry/android/bo;


# direct methods
.method constructor <init>(Lcom/flurry/android/bo;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/d;->c:Lcom/flurry/android/bo;

    iput-object p2, p0, Lcom/flurry/android/d;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/flurry/android/d;->b:Ljava/lang/String;

    invoke-direct {p0}, Lcom/flurry/android/an;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, Lcom/flurry/android/d;->c:Lcom/flurry/android/bo;

    iget-object v1, p0, Lcom/flurry/android/d;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/flurry/android/d;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/flurry/android/bo;->c(Landroid/content/Context;Ljava/lang/String;)Z

    return-void
.end method
