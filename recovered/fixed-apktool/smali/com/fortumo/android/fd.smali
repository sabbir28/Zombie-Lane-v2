.class final Lcom/fortumo/android/fd;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private synthetic a:Landroid/widget/Button;

.field private synthetic b:Landroid/app/Dialog;

.field private synthetic c:Landroid/content/DialogInterface$OnClickListener;

.field private synthetic d:Landroid/widget/Button;

.field private synthetic e:Landroid/widget/Button;


# direct methods
.method constructor <init>(Landroid/widget/Button;Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;Landroid/widget/Button;Landroid/widget/Button;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/fd;->a:Landroid/widget/Button;

    iput-object p2, p0, Lcom/fortumo/android/fd;->b:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/fortumo/android/fd;->c:Landroid/content/DialogInterface$OnClickListener;

    iput-object p4, p0, Lcom/fortumo/android/fd;->d:Landroid/widget/Button;

    iput-object p5, p0, Lcom/fortumo/android/fd;->e:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/fortumo/android/fd;->a:Landroid/widget/Button;

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/fd;->b:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, p0, Lcom/fortumo/android/fd;->c:Landroid/content/DialogInterface$OnClickListener;

    iget-object v1, p0, Lcom/fortumo/android/fd;->b:Landroid/app/Dialog;

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/fd;->d:Landroid/widget/Button;

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/fd;->c:Landroid/content/DialogInterface$OnClickListener;

    iget-object v1, p0, Lcom/fortumo/android/fd;->b:Landroid/app/Dialog;

    const/4 v2, -0x3

    invoke-interface {v0, v1, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/fortumo/android/fd;->e:Landroid/widget/Button;

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/fd;->c:Landroid/content/DialogInterface$OnClickListener;

    iget-object v1, p0, Lcom/fortumo/android/fd;->b:Landroid/app/Dialog;

    const/4 v2, -0x2

    invoke-interface {v0, v1, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    goto :goto_0
.end method
