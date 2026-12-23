.class final Lcom/flurry/android/u;
.super Lcom/flurry/android/an;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/flurry/android/a;


# direct methods
.method constructor <init>(Lcom/flurry/android/a;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/u;->a:Lcom/flurry/android/a;

    invoke-direct {p0}, Lcom/flurry/android/an;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/u;->a:Lcom/flurry/android/a;

    iget-object v0, v0, Lcom/flurry/android/a;->b:Lcom/flurry/android/FlurryAgent;

    iget-object v1, p0, Lcom/flurry/android/u;->a:Lcom/flurry/android/a;

    iget-object v1, v1, Lcom/flurry/android/a;->a:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->b(Lcom/flurry/android/FlurryAgent;Landroid/content/Context;)V

    return-void
.end method
