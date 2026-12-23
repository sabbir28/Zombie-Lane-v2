.class public final Lcom/fortumo/android/cf;
.super Lcom/fortumo/android/cn;
.source "SourceFile"


# instance fields
.field private a:Z

.field private b:Z

.field private c:I

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:I


# direct methods
.method protected constructor <init>(Landroid/os/Bundle;)V
    .locals 2

    invoke-direct {p0}, Lcom/fortumo/android/cn;-><init>()V

    const-string v0, "com.fortumo.android.key.LABEL"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cf;->f:Ljava/lang/String;

    const-string v0, "com.fortumo.android.key.PARAM"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cf;->e:Ljava/lang/String;

    const-string v0, "com.fortumo.android.key.CHECKED"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/fortumo/android/cf;->b:Z

    const-string v0, "com.fortumo.adnroid.key.EXPECTED"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/cf;->c:I

    const-string v0, "com.fortumo.android.key.ERROR_LABEL"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cf;->d:Ljava/lang/String;

    const-string v0, "com.fortumo.android.key.REMEMBER"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/fortumo/android/cf;->a:Z

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Lcom/fortumo/android/cn;-><init>()V

    iput-object p1, p0, Lcom/fortumo/android/cf;->f:Ljava/lang/String;

    iput-object p2, p0, Lcom/fortumo/android/cf;->e:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/fortumo/android/cf;->b:Z

    iput p4, p0, Lcom/fortumo/android/cf;->c:I

    iput-object p5, p0, Lcom/fortumo/android/cf;->d:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/fortumo/android/cf;->a:Z

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/cf;->e:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/fortumo/android/cg;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/fortumo/android/cf;->b:Z

    :cond_0
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/fortumo/android/cf;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v1, p0, Lcom/fortumo/android/cf;->b:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    invoke-static {}, Lcom/fortumo/android/cg;->c()I

    move-result v1

    iput v1, p0, Lcom/fortumo/android/cf;->g:I

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setId(I)V

    return-object v0
.end method

.method public final a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cf;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final a(Landroid/view/View;)Ljava/lang/String;
    .locals 1

    iget v0, p0, Lcom/fortumo/android/cf;->g:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final b()Landroid/os/Bundle;
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "com.fortumo.android.key.LABEL"

    iget-object v2, p0, Lcom/fortumo/android/cf;->f:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.key.PARAM"

    iget-object v2, p0, Lcom/fortumo/android/cf;->e:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.key.CHECKED"

    iget-boolean v2, p0, Lcom/fortumo/android/cf;->b:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "com.fortumo.adnroid.key.EXPECTED"

    iget v2, p0, Lcom/fortumo/android/cf;->c:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "com.fortumo.android.key.ERROR_LABEL"

    iget-object v2, p0, Lcom/fortumo/android/cf;->d:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.key.REMEMBER"

    iget-boolean v2, p0, Lcom/fortumo/android/cf;->a:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object v0
.end method

.method public final b(Landroid/view/View;)Landroid/os/Bundle;
    .locals 1

    iget v0, p0, Lcom/fortumo/android/cf;->g:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    iput-boolean v0, p0, Lcom/fortumo/android/cf;->b:Z

    :cond_0
    invoke-virtual {p0}, Lcom/fortumo/android/cf;->b()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method public final c()Z
    .locals 1

    iget-boolean v0, p0, Lcom/fortumo/android/cf;->a:Z

    return v0
.end method

.method public final c(Landroid/view/View;)Z
    .locals 6

    const/4 v3, 0x0

    const/4 v2, 0x1

    iget v0, p0, Lcom/fortumo/android/cf;->g:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iget v1, p0, Lcom/fortumo/android/cf;->c:I

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/fortumo/android/cf;->d:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/fortumo/android/cf;->c:I

    if-ne v1, v2, :cond_2

    move v1, v2

    :goto_0
    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v4

    if-nez v4, :cond_3

    iget v4, p0, Lcom/fortumo/android/cf;->c:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_3

    move v4, v2

    :goto_1
    if-nez v1, :cond_0

    if-eqz v4, :cond_4

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setError(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_2
    return v2

    :cond_2
    move v1, v3

    goto :goto_0

    :cond_3
    move v4, v3

    goto :goto_1

    :cond_4
    iget-object v1, p0, Lcom/fortumo/android/cf;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setError(Ljava/lang/CharSequence;)V

    move v2, v3

    goto :goto_2
.end method
