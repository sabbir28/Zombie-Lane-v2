.class public final Lcom/fortumo/android/fe;
.super Landroid/app/AlertDialog$Builder;
.source "SourceFile"


# instance fields
.field private a:Lcom/fortumo/android/fi;

.field private b:Landroid/content/Context;

.field private c:Landroid/view/View;

.field private d:Landroid/view/View;

.field private e:Landroid/view/View;

.field private f:Landroid/view/View;

.field private g:Landroid/content/DialogInterface$OnCancelListener;

.field private h:Ljava/lang/CharSequence;

.field private i:Ljava/lang/CharSequence;

.field private j:F

.field private k:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/fortumo/android/fi;

    invoke-direct {v0, p1}, Lcom/fortumo/android/fi;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fortumo/android/fe;->a:Lcom/fortumo/android/fi;

    iput-object p1, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    const/4 v0, 0x0

    iput v0, p0, Lcom/fortumo/android/fe;->j:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/fe;->k:Z

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/fe;)Lcom/fortumo/android/fi;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/fe;->a:Lcom/fortumo/android/fi;

    return-object v0
.end method


# virtual methods
.method public final a()Landroid/app/AlertDialog$Builder;
    .locals 1

    const/high16 v0, 0x42f00000    # 120.0f

    iput v0, p0, Lcom/fortumo/android/fe;->j:F

    return-object p0
.end method

.method public final b()Landroid/app/AlertDialog$Builder;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/fe;->k:Z

    return-object p0
.end method

.method public final create()Landroid/app/AlertDialog;
    .locals 11

    const/4 v10, -0x1

    const/high16 v6, 0x41a00000    # 20.0f

    const/high16 v9, 0x41800000    # 16.0f

    const/4 v8, -0x2

    const/4 v7, 0x0

    iget-object v0, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/fortumo/android/fb;->b(Landroid/content/Context;)Landroid/view/ViewGroup;

    move-result-object v1

    iget-object v0, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/fortumo/android/fb;->a(Landroid/content/Context;)Landroid/view/ViewGroup;

    move-result-object v2

    iget-object v0, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/fortumo/android/fb;->c(Landroid/content/Context;)Landroid/view/ViewGroup;

    move-result-object v3

    iget-boolean v0, p0, Lcom/fortumo/android/fe;->k:Z

    if-eqz v0, :cond_0

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-static {v4, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v4, v7, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x3f800000    # 1.0f

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iget-boolean v5, p0, Lcom/fortumo/android/fe;->k:Z

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-static {v5, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v5, v7, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    :cond_1
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v4, p0, Lcom/fortumo/android/fe;->j:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2

    iget-object v4, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    const/high16 v5, 0x43160000    # 150.0f

    invoke-static {v4, v5}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setMinimumWidth(I)V

    :cond_2
    iget-object v4, p0, Lcom/fortumo/android/fe;->c:Landroid/view/View;

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/fortumo/android/fe;->c:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_3
    iget-object v4, p0, Lcom/fortumo/android/fe;->d:Landroid/view/View;

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/fortumo/android/fe;->d:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_4
    iget-object v4, p0, Lcom/fortumo/android/fe;->e:Landroid/view/View;

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/fortumo/android/fe;->e:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_5
    iget-object v4, p0, Lcom/fortumo/android/fe;->i:Ljava/lang/CharSequence;

    if-eqz v4, :cond_6

    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setId(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v5, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {v5, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v7, v7, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v5, 0x2

    invoke-virtual {v4, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v5, p0, Lcom/fortumo/android/fe;->i:Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_6
    iget-object v4, p0, Lcom/fortumo/android/fe;->h:Ljava/lang/CharSequence;

    if-eqz v4, :cond_7

    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x2

    invoke-virtual {v4, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v5, p0, Lcom/fortumo/android/fe;->h:Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_7
    iget-object v4, p0, Lcom/fortumo/android/fe;->f:Landroid/view/View;

    if-eqz v4, :cond_8

    iget-object v4, p0, Lcom/fortumo/android/fe;->f:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_8
    iget-object v4, p0, Lcom/fortumo/android/fe;->g:Landroid/content/DialogInterface$OnCancelListener;

    if-eqz v4, :cond_9

    iget-object v4, p0, Lcom/fortumo/android/fe;->a:Lcom/fortumo/android/fi;

    iget-object v5, p0, Lcom/fortumo/android/fe;->g:Landroid/content/DialogInterface$OnCancelListener;

    invoke-virtual {v4, v5}, Lcom/fortumo/android/fi;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    :cond_9
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-boolean v0, p0, Lcom/fortumo/android/fe;->k:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-static {v0, v2}, Lcom/fortumo/android/fb;->a(Landroid/content/Context;Landroid/view/ViewGroup;)V

    :cond_a
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/fortumo/android/fe;->a:Lcom/fortumo/android/fi;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/fi;->setView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/fortumo/android/fe;->a:Lcom/fortumo/android/fi;

    return-object v0
.end method

.method public final setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/fe;->h:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public final setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/fortumo/android/fb;->d(Landroid/content/Context;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/fortumo/android/ff;

    invoke-direct {v1, p0, p2}, Lcom/fortumo/android/ff;-><init>(Lcom/fortumo/android/fe;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setId(I)V

    iput-object v0, p0, Lcom/fortumo/android/fe;->e:Landroid/view/View;

    return-object p0
.end method

.method public final setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/fortumo/android/fb;->d(Landroid/content/Context;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/fortumo/android/fg;

    invoke-direct {v1, p0, p2}, Lcom/fortumo/android/fg;-><init>(Lcom/fortumo/android/fe;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setId(I)V

    iput-object v0, p0, Lcom/fortumo/android/fe;->d:Landroid/view/View;

    return-object p0
.end method

.method public final setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/fe;->g:Landroid/content/DialogInterface$OnCancelListener;

    return-object p0
.end method

.method public final setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/fe;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/fortumo/android/fb;->d(Landroid/content/Context;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/fortumo/android/fh;

    invoke-direct {v1, p0, p2}, Lcom/fortumo/android/fh;-><init>(Lcom/fortumo/android/fe;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setId(I)V

    iput-object v0, p0, Lcom/fortumo/android/fe;->c:Landroid/view/View;

    return-object p0
.end method

.method public final setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    .locals 0

    invoke-super {p0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    iput-object p1, p0, Lcom/fortumo/android/fe;->i:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public final setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/fe;->f:Landroid/view/View;

    return-object p0
.end method
