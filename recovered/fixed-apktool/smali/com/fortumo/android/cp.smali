.class public final Lcom/fortumo/android/cp;
.super Lcom/fortumo/android/cn;
.source "SourceFile"


# instance fields
.field private a:[Lcom/fortumo/android/ck;

.field private b:I

.field private c:Ljava/lang/String;

.field private d:I

.field private e:Ljava/lang/String;

.field private f:Z

.field private g:I

.field private h:I


# direct methods
.method protected constructor <init>(Landroid/os/Bundle;)V
    .locals 7

    const/4 v1, -0x1

    invoke-direct {p0}, Lcom/fortumo/android/cn;-><init>()V

    iput v1, p0, Lcom/fortumo/android/cp;->g:I

    iput v1, p0, Lcom/fortumo/android/cp;->h:I

    const-string v0, "com.fortumo.android.key.PARAM"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cp;->c:Ljava/lang/String;

    const-string v0, "com.fortumo.android.key.SELECTED"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/cp;->b:I

    const-string v0, "com.fortumo.android.key.EXPECTED"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/cp;->d:I

    const-string v0, "com.fortumo.android.key.ERROR_LABEL"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cp;->e:Ljava/lang/String;

    const-string v0, "com.fortumo.android.key.REMEMBER"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/fortumo/android/cp;->f:Z

    const-string v0, "com.fortumo.android.key.COUNT"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    new-array v0, v1, [Lcom/fortumo/android/ck;

    iput-object v0, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    iget-object v2, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    new-instance v3, Lcom/fortumo/android/ck;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "com.fortumo.android.key.LABEL"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "com.fortumo.android.key.VALUE"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/fortumo/android/ck;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;[Lcom/fortumo/android/ck;IILjava/lang/String;Z)V
    .locals 1

    const/4 v0, -0x1

    invoke-direct {p0}, Lcom/fortumo/android/cn;-><init>()V

    iput v0, p0, Lcom/fortumo/android/cp;->g:I

    iput v0, p0, Lcom/fortumo/android/cp;->h:I

    iput-object p1, p0, Lcom/fortumo/android/cp;->c:Ljava/lang/String;

    iput-object p2, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    iput p3, p0, Lcom/fortumo/android/cp;->b:I

    iput p4, p0, Lcom/fortumo/android/cp;->d:I

    iput-object p5, p0, Lcom/fortumo/android/cp;->e:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/fortumo/android/cp;->f:Z

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Landroid/view/View;
    .locals 5

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/fortumo/android/cp;->c:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/fortumo/android/cg;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "stored valie: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/String;)I

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    array-length v3, v3

    if-ge v0, v3, :cond_0

    iget-object v3, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    aget-object v3, v3, v0

    iget-object v3, v3, Lcom/fortumo/android/ck;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iput v0, p0, Lcom/fortumo/android/cp;->b:I

    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/Spinner;

    invoke-direct {v2, p1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lcom/fortumo/android/cg;->c()I

    move-result v3

    iput v3, p0, Lcom/fortumo/android/cp;->g:I

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setId(I)V

    iget-object v3, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    array-length v3, v3

    new-array v3, v3, [Ljava/lang/String;

    :goto_1
    array-length v4, v3

    if-ge v1, v4, :cond_2

    iget-object v4, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    aget-object v4, v4, v1

    iget-object v4, v4, Lcom/fortumo/android/ck;->a:Ljava/lang/String;

    aput-object v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    new-instance v1, Landroid/widget/ArrayAdapter;

    const v4, 0x1090008

    invoke-direct {v1, p1, v4, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v3, 0x1090009

    invoke-virtual {v1, v3}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    invoke-virtual {v2, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    iget v1, p0, Lcom/fortumo/android/cp;->b:I

    if-ltz v1, :cond_3

    iget v1, p0, Lcom/fortumo/android/cp;->b:I

    iget-object v3, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    array-length v3, v3

    if-ge v1, v3, :cond_3

    iget v1, p0, Lcom/fortumo/android/cp;->b:I

    invoke-virtual {v2, v1}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_3
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/fortumo/android/cp;->e:Ljava/lang/String;

    if-eqz v1, :cond_4

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v2, -0x10000

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lcom/fortumo/android/cp;->e:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/fortumo/android/cg;->c()I

    move-result v2

    iput v2, p0, Lcom/fortumo/android/cp;->h:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setId(I)V

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_4
    return-object v0
.end method

.method public final a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cp;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final a(Landroid/view/View;)Ljava/lang/String;
    .locals 2

    iget v0, p0, Lcom/fortumo/android/cp;->g:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    aget-object v0, v1, v0

    iget-object v0, v0, Lcom/fortumo/android/ck;->b:Ljava/lang/String;

    goto :goto_0
.end method

.method public final b()Landroid/os/Bundle;
    .locals 4

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "com.fortumo.android.key.PARAM"

    iget-object v2, p0, Lcom/fortumo/android/cp;->c:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.key.SELECTED"

    iget v2, p0, Lcom/fortumo/android/cp;->b:I

    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "com.fortumo.android.key.EXPECTED"

    iget v2, p0, Lcom/fortumo/android/cp;->d:I

    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "com.fortumo.android.key.ERROR_LABEL"

    iget-object v2, p0, Lcom/fortumo/android/cp;->e:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.key.REMEMBER"

    iget-boolean v2, p0, Lcom/fortumo/android/cp;->f:Z

    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "com.fortumo.android.key.COUNT"

    iget-object v2, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    array-length v2, v2

    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "com.fortumo.android.key.LABEL"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    aget-object v3, v3, v0

    iget-object v3, v3, Lcom/fortumo/android/ck;->a:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "com.fortumo.android.key.VALUE"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/fortumo/android/cp;->a:[Lcom/fortumo/android/ck;

    aget-object v3, v3, v0

    iget-object v3, v3, Lcom/fortumo/android/ck;->b:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public final b(Landroid/view/View;)Landroid/os/Bundle;
    .locals 1

    iget v0, p0, Lcom/fortumo/android/cp;->g:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/cp;->b:I

    :cond_0
    invoke-virtual {p0}, Lcom/fortumo/android/cp;->b()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method public final c()Z
    .locals 1

    iget-boolean v0, p0, Lcom/fortumo/android/cp;->f:Z

    return v0
.end method

.method public final c(Landroid/view/View;)Z
    .locals 6

    const/4 v3, 0x0

    const/4 v2, 0x1

    iget v0, p0, Lcom/fortumo/android/cp;->g:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iget v1, p0, Lcom/fortumo/android/cp;->h:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    if-nez v0, :cond_1

    :cond_0
    move v0, v2

    :goto_0
    return v0

    :cond_1
    iget v4, p0, Lcom/fortumo/android/cp;->d:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_3

    iget-object v4, p0, Lcom/fortumo/android/cp;->e:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    iget v4, p0, Lcom/fortumo/android/cp;->d:I

    if-ne v0, v4, :cond_2

    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    move v0, v2

    goto :goto_0

    :cond_2
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    move v0, v3

    goto :goto_0

    :cond_3
    move v0, v2

    goto :goto_0
.end method
