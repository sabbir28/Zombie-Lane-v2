.class final Lcom/fortumo/android/ba;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Landroid/widget/EditText;

.field final synthetic b:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;Landroid/widget/EditText;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    iput-object p2, p0, Lcom/fortumo/android/ba;->a:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    const/4 v6, 0x0

    const/4 v5, 0x1

    iget-object v0, p0, Lcom/fortumo/android/ba;->a:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->p(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ba;->a:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->p(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_0
    move-object v0, p1

    check-cast v0, Landroid/app/Dialog;

    const/16 v1, 0x2a

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    check-cast p1, Landroid/app/Dialog;

    const/16 v1, 0x2b

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "User entered a value="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " for param="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v4}, Lcom/fortumo/android/FortumoActivity;->q(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3, v5}, Ljava/util/HashMap;-><init>(I)V

    iget-object v4, p0, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v4}, Lcom/fortumo/android/FortumoActivity;->q(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, p0, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v4}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/FortumoService;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/fortumo/android/FortumoService;->a(Ljava/util/Map;)V

    iget-object v3, p0, Lcom/fortumo/android/ba;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v3}, Lcom/fortumo/android/FortumoActivity;->r(Lcom/fortumo/android/FortumoActivity;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Lcom/fortumo/android/bb;

    invoke-direct {v3, p0, v2}, Lcom/fortumo/android/bb;-><init>(Lcom/fortumo/android/ba;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/fortumo/android/bb;->start()V

    :cond_1
    if-eqz v0, :cond_2

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v5}, Landroid/widget/EditText;->setInputType(I)V

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    :cond_2
    if-eqz v1, :cond_3

    const-string v0, ""

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_0
    return-void

    :cond_4
    iget-object v0, p0, Lcom/fortumo/android/ba;->a:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/fortumo/android/bc;

    invoke-direct {v1, p0}, Lcom/fortumo/android/bc;-><init>(Lcom/fortumo/android/ba;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method
