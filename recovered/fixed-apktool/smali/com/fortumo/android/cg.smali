.class public final Lcom/fortumo/android/cg;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/fortumo/android/cl;


# static fields
.field private static b:I


# instance fields
.field protected final a:Ljava/util/ArrayList;

.field private c:Landroid/content/DialogInterface$OnClickListener;

.field private d:Landroid/content/DialogInterface$OnCancelListener;

.field private e:Lcom/fortumo/android/cl;

.field private f:Landroid/app/Dialog;

.field private g:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x64

    sput v0, Lcom/fortumo/android/cg;->b:I

    return-void
.end method

.method protected constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Landroid/os/Bundle;)V
    .locals 7

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    const-string v0, "com.fortumo.android.key.PANE_COUNT"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    move v3, v4

    :goto_0
    if-ge v3, v5, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "com.fortumo.android.key.PANE_TYPE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "com.fortumo.android.bundle.PANE"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    packed-switch v0, :pswitch_data_0

    move-object v1, v2

    :goto_1
    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_0

    :pswitch_0
    new-instance v1, Lcom/fortumo/android/cq;

    invoke-direct {v1, v6}, Lcom/fortumo/android/cq;-><init>(Landroid/os/Bundle;)V

    goto :goto_1

    :pswitch_1
    new-instance v1, Lcom/fortumo/android/cm;

    invoke-direct {v1, v6}, Lcom/fortumo/android/cm;-><init>(Landroid/os/Bundle;)V

    goto :goto_1

    :pswitch_2
    new-instance v1, Lcom/fortumo/android/cf;

    invoke-direct {v1, v6}, Lcom/fortumo/android/cf;-><init>(Landroid/os/Bundle;)V

    goto :goto_1

    :pswitch_3
    new-instance v1, Lcom/fortumo/android/co;

    invoke-direct {v1, v6}, Lcom/fortumo/android/co;-><init>(Landroid/os/Bundle;)V

    goto :goto_1

    :pswitch_4
    new-instance v1, Lcom/fortumo/android/cr;

    invoke-direct {v1, v6}, Lcom/fortumo/android/cr;-><init>(Landroid/os/Bundle;)V

    move-object v0, v1

    check-cast v0, Lcom/fortumo/android/cr;

    invoke-virtual {v0, p0}, Lcom/fortumo/android/cr;->a(Lcom/fortumo/android/cl;)V

    goto :goto_1

    :pswitch_5
    new-instance v1, Lcom/fortumo/android/cp;

    invoke-direct {v1, v6}, Lcom/fortumo/android/cp;-><init>(Landroid/os/Bundle;)V

    goto :goto_1

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method protected static a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "com.fortumo.android.PREFS_USER_INPUTS"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "msisdn"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/fortumo/android/eu;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method static synthetic a(Lcom/fortumo/android/cg;)V
    .locals 5

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    if-nez v0, :cond_2

    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/cg;->c:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/cg;->c:Landroid/content/DialogInterface$OnClickListener;

    iget-object v1, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_1
    return-void

    :cond_2
    iget-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    iget v1, p0, Lcom/fortumo/android/cg;->g:I

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v2

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/cn;

    invoke-virtual {v0, v3}, Lcom/fortumo/android/cn;->c(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    move v0, v2

    :goto_2
    move v1, v0

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    goto :goto_2

    :cond_4
    move v2, v1

    goto :goto_0
.end method

.method static synthetic b(Lcom/fortumo/android/cg;)Landroid/content/DialogInterface$OnCancelListener;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cg;->d:Landroid/content/DialogInterface$OnCancelListener;

    return-object v0
.end method

.method private b(Landroid/content/Context;)Landroid/view/View;
    .locals 4

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {}, Lcom/fortumo/android/cg;->c()I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/cg;->g:I

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setId(I)V

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p1, v0}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v0

    mul-int/lit8 v2, v0, 0x2

    invoke-virtual {v1, v0, v0, v2, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/cn;

    invoke-virtual {v0, p1}, Lcom/fortumo/android/cn;->a(Landroid/content/Context;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, p1}, Lcom/fortumo/android/cn;->a(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method protected static c()I
    .locals 2

    sget v0, Lcom/fortumo/android/cg;->b:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/fortumo/android/cg;->b:I

    return v0
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Landroid/app/Dialog;
    .locals 3

    const-string v0, ""

    const-string v1, "piggybank"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/fortumo/android/fe;

    invoke-direct {v0, p1}, Lcom/fortumo/android/fe;-><init>(Landroid/content/Context;)V

    :goto_0
    invoke-direct {p0, p1}, Lcom/fortumo/android/cg;->b(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    const-string v1, "ok"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-static {p1, v1, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    return-object v0

    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    goto :goto_0
.end method

.method public final a()Landroid/os/Bundle;
    .locals 8

    const/4 v3, 0x0

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    if-eqz v1, :cond_8

    iget-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    iget v1, p0, Lcom/fortumo/android/cg;->g:I

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v1, v0

    :goto_0
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    const-string v0, "com.fortumo.android.key.PANE_COUNT"

    iget-object v2, p0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v5, v0, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    move v2, v3

    :goto_1
    iget-object v0, p0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_6

    iget-object v0, p0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/cn;

    instance-of v4, v0, Lcom/fortumo/android/cq;

    if-eqz v4, :cond_0

    const/4 v4, 0x2

    :goto_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "com.fortumo.android.key.PANE_TYPE"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    if-eqz v1, :cond_5

    invoke-virtual {v0, v1}, Lcom/fortumo/android/cn;->b(Landroid/view/View;)Landroid/os/Bundle;

    move-result-object v0

    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "com.fortumo.android.bundle.PANE"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    :cond_0
    instance-of v4, v0, Lcom/fortumo/android/cm;

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_2

    :cond_1
    instance-of v4, v0, Lcom/fortumo/android/cf;

    if-eqz v4, :cond_2

    const/4 v4, 0x3

    goto :goto_2

    :cond_2
    instance-of v4, v0, Lcom/fortumo/android/co;

    if-eqz v4, :cond_3

    const/4 v4, 0x4

    goto :goto_2

    :cond_3
    instance-of v4, v0, Lcom/fortumo/android/cr;

    if-eqz v4, :cond_4

    const/4 v4, 0x5

    goto :goto_2

    :cond_4
    instance-of v4, v0, Lcom/fortumo/android/cp;

    if-eqz v4, :cond_7

    const/4 v4, 0x6

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, Lcom/fortumo/android/cn;->b()Landroid/os/Bundle;

    move-result-object v0

    goto :goto_3

    :cond_6
    return-object v5

    :cond_7
    move v4, v3

    goto :goto_2

    :cond_8
    move-object v1, v0

    goto/16 :goto_0
.end method

.method public final a(Landroid/content/Context;Landroid/app/Dialog;)V
    .locals 7

    const/4 v4, 0x0

    const/4 v1, -0x1

    iget-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    if-eq p2, v0, :cond_0

    invoke-direct {p0, p1}, Lcom/fortumo/android/cg;->b(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    :cond_0
    move-object v0, p2

    check-cast v0, Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    if-nez v2, :cond_2

    invoke-virtual {p2}, Landroid/app/Dialog;->show()V

    move-object v0, p2

    check-cast v0, Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    if-nez v2, :cond_2

    const-string v0, "ok"

    new-array v1, v4, [Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/util/Stack;

    invoke-direct {v6}, Ljava/util/Stack;-><init>()V

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-virtual {v6}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v6}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/ViewGroup;

    move v3, v4

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v3, v1, :cond_1

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v1, v2, Landroid/widget/Button;

    if-eqz v1, :cond_3

    move-object v1, v2

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    check-cast v2, Landroid/widget/Button;

    :cond_2
    :goto_1
    new-instance v0, Lcom/fortumo/android/ch;

    invoke-direct {v0, p0}, Lcom/fortumo/android/ch;-><init>(Lcom/fortumo/android/cg;)V

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/fortumo/android/ci;

    invoke-direct {v0, p0}, Lcom/fortumo/android/ci;-><init>(Lcom/fortumo/android/cg;)V

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    return-void

    :cond_3
    invoke-virtual {v6, v2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    goto :goto_1
.end method

.method public final a(Landroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cg;->d:Landroid/content/DialogInterface$OnCancelListener;

    return-void
.end method

.method public final a(Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cg;->c:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method public final a(Lcom/fortumo/android/cl;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cg;->e:Lcom/fortumo/android/cl;

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cg;->e:Lcom/fortumo/android/cl;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/cg;->e:Lcom/fortumo/android/cl;

    invoke-interface {v0, p1}, Lcom/fortumo/android/cl;->a(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final b()Ljava/util/Map;
    .locals 8

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iget-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    if-nez v0, :cond_0

    move-object v0, v1

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    iget v2, p0, Lcom/fortumo/android/cg;->g:I

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/fortumo/android/cg;->f:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "com.fortumo.android.PREFS_USER_INPUTS"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iget-object v0, p0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/cn;

    invoke-virtual {v0}, Lcom/fortumo/android/cn;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v2}, Lcom/fortumo/android/cn;->a(Landroid/view/View;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v0}, Lcom/fortumo/android/cn;->c()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_3
    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_4
    invoke-static {v3}, Lcom/fortumo/android/es;->a(Landroid/content/SharedPreferences$Editor;)V

    :cond_5
    move-object v0, v1

    goto :goto_0
.end method
