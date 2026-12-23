.class final Lcom/fortumo/android/bj;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private synthetic a:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/bj;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/bj;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/FortumoService;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/bj;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->l(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cg;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/cg;->b()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoService;->a(Ljava/util/Map;)V

    iget-object v0, p0, Lcom/fortumo/android/bj;->a:Lcom/fortumo/android/FortumoActivity;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoActivity;->dismissDialog(I)V

    return-void
.end method
