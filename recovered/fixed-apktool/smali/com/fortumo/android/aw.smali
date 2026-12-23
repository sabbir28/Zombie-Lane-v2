.class final Lcom/fortumo/android/aw;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field private synthetic a:I

.field private synthetic b:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;I)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/aw;->b:Lcom/fortumo/android/FortumoActivity;

    iput p2, p0, Lcom/fortumo/android/aw;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 2

    iget v0, p0, Lcom/fortumo/android/aw;->a:I

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/aw;->b:Lcom/fortumo/android/FortumoActivity;

    iget v1, p0, Lcom/fortumo/android/aw;->a:I

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    :cond_0
    return-void
.end method
