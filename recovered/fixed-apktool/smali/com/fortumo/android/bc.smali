.class final Lcom/fortumo/android/bc;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/ba;


# direct methods
.method constructor <init>(Lcom/fortumo/android/ba;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/bc;->a:Lcom/fortumo/android/ba;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "User entered an invalid value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/bc;->a:Lcom/fortumo/android/ba;

    iget-object v1, v1, Lcom/fortumo/android/ba;->a:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " for param="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/bc;->a:Lcom/fortumo/android/ba;

    iget-object v1, v1, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->q(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/bc;->a:Lcom/fortumo/android/ba;

    iget-object v0, v0, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    return-void
.end method
