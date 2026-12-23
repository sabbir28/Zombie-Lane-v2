.class final Lcom/fortumo/android/bb;
.super Ljava/lang/Thread;
.source "SourceFile"


# instance fields
.field private synthetic a:Ljava/lang/String;

.field private synthetic b:Lcom/fortumo/android/ba;


# direct methods
.method constructor <init>(Lcom/fortumo/android/ba;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/bb;->b:Lcom/fortumo/android/ba;

    iput-object p2, p0, Lcom/fortumo/android/bb;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    const-string v0, "msisdn"

    iget-object v1, p0, Lcom/fortumo/android/bb;->b:Lcom/fortumo/android/ba;

    iget-object v1, v1, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->q(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/bb;->b:Lcom/fortumo/android/ba;

    iget-object v0, v0, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    iget-object v1, p0, Lcom/fortumo/android/bb;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/bb;->b:Lcom/fortumo/android/ba;

    iget-object v0, v0, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    iget-object v1, p0, Lcom/fortumo/android/bb;->b:Lcom/fortumo/android/ba;

    iget-object v1, v1, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->q(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/fortumo/android/bb;->a:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
