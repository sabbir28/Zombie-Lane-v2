.class final Lcom/fortumo/android/ci;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field private synthetic a:Lcom/fortumo/android/cg;


# direct methods
.method constructor <init>(Lcom/fortumo/android/cg;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ci;->a:Lcom/fortumo/android/cg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/ci;->a:Lcom/fortumo/android/cg;

    invoke-static {v0}, Lcom/fortumo/android/cg;->b(Lcom/fortumo/android/cg;)Landroid/content/DialogInterface$OnCancelListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ci;->a:Lcom/fortumo/android/cg;

    invoke-static {v0}, Lcom/fortumo/android/cg;->b(Lcom/fortumo/android/cg;)Landroid/content/DialogInterface$OnCancelListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnCancelListener;->onCancel(Landroid/content/DialogInterface;)V

    :cond_0
    return-void
.end method
