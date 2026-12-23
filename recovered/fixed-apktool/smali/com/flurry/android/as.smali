.class final Lcom/flurry/android/as;
.super Lcom/flurry/android/an;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/flurry/android/x;

.field private synthetic b:Lcom/flurry/android/bn;


# direct methods
.method constructor <init>(Lcom/flurry/android/bn;Lcom/flurry/android/x;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/as;->b:Lcom/flurry/android/bn;

    iput-object p2, p0, Lcom/flurry/android/as;->a:Lcom/flurry/android/x;

    invoke-direct {p0}, Lcom/flurry/android/an;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/as;->b:Lcom/flurry/android/bn;

    iget-object v1, p0, Lcom/flurry/android/as;->a:Lcom/flurry/android/x;

    invoke-virtual {v0, v1}, Lcom/flurry/android/bn;->b(Lcom/flurry/android/x;)V

    iget-object v0, p0, Lcom/flurry/android/as;->a:Lcom/flurry/android/x;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/flurry/android/x;->a(Z)V

    return-void
.end method
