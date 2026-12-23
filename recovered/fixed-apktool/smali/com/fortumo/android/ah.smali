.class final Lcom/fortumo/android/ah;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Landroid/app/AlertDialog;

.field private synthetic b:I

.field private synthetic c:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;Landroid/app/AlertDialog;I)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ah;->c:Lcom/fortumo/android/FortumoActivity;

    iput-object p2, p0, Lcom/fortumo/android/ah;->a:Landroid/app/AlertDialog;

    iput p3, p0, Lcom/fortumo/android/ah;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/fortumo/android/ah;->a:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/fortumo/android/ah;->b:I

    iget-object v1, p0, Lcom/fortumo/android/ah;->c:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->o(Lcom/fortumo/android/FortumoActivity;)[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ah;->a:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/fortumo/android/ah;->c:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->o(Lcom/fortumo/android/FortumoActivity;)[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/fortumo/android/ah;->b:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/fortumo/android/ah;->c:Lcom/fortumo/android/FortumoActivity;

    iget-object v1, p0, Lcom/fortumo/android/ah;->a:Landroid/app/AlertDialog;

    iget v2, p0, Lcom/fortumo/android/ah;->b:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;Landroid/app/AlertDialog;I)V

    :cond_0
    return-void
.end method
