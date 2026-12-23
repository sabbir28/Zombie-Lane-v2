.class final Lcom/fortumo/android/ff;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private synthetic a:Landroid/content/DialogInterface$OnClickListener;

.field private synthetic b:Lcom/fortumo/android/fe;


# direct methods
.method constructor <init>(Lcom/fortumo/android/fe;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ff;->b:Lcom/fortumo/android/fe;

    iput-object p2, p0, Lcom/fortumo/android/ff;->a:Landroid/content/DialogInterface$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/fortumo/android/ff;->b:Lcom/fortumo/android/fe;

    invoke-static {v0}, Lcom/fortumo/android/fe;->a(Lcom/fortumo/android/fe;)Lcom/fortumo/android/fi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fortumo/android/fi;->dismiss()V

    iget-object v0, p0, Lcom/fortumo/android/ff;->a:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ff;->a:Landroid/content/DialogInterface$OnClickListener;

    iget-object v1, p0, Lcom/fortumo/android/ff;->b:Lcom/fortumo/android/fe;

    invoke-static {v1}, Lcom/fortumo/android/fe;->a(Lcom/fortumo/android/fe;)Lcom/fortumo/android/fi;

    move-result-object v1

    const/4 v2, -0x2

    invoke-interface {v0, v1, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method
