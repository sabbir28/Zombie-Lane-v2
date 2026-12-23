.class final Lcom/fortumo/android/be;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private synthetic a:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/be;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    packed-switch p2, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/be;->a:Lcom/fortumo/android/FortumoActivity;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    const-string v0, "Payment confirmation accepted"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/be;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->j(Lcom/fortumo/android/FortumoActivity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    iget-object v0, p0, Lcom/fortumo/android/be;->a:Lcom/fortumo/android/FortumoActivity;

    iget-object v1, p0, Lcom/fortumo/android/be;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->k(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/df;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/df;)V

    goto :goto_0

    :pswitch_1
    :try_start_1
    iget-object v0, p0, Lcom/fortumo/android/be;->a:Lcom/fortumo/android/FortumoActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;Z)V

    const-string v0, "Payment confirmation declined"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v0, "Payment declined"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :pswitch_data_0
    .packed-switch -0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
