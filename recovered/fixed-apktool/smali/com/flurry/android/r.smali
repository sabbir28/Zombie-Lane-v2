.class abstract Lcom/flurry/android/r;
.super Landroid/widget/RelativeLayout;
.source "SourceFile"


# instance fields
.field a:Lcom/flurry/android/bo;

.field b:Lcom/flurry/android/bl;

.field c:Lcom/flurry/android/AdUnit;

.field d:I

.field private e:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, v0, v0}, Lcom/flurry/android/r;->a(Landroid/content/Context;Lcom/flurry/android/bo;Lcom/flurry/android/bl;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/flurry/android/bo;Lcom/flurry/android/bl;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/android/r;->a(Landroid/content/Context;Lcom/flurry/android/bo;Lcom/flurry/android/bl;)V

    return-void
.end method

.method private a(Landroid/content/Context;Lcom/flurry/android/bo;Lcom/flurry/android/bl;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/r;->e:Landroid/content/Context;

    iput-object p2, p0, Lcom/flurry/android/r;->a:Lcom/flurry/android/bo;

    iput-object p3, p0, Lcom/flurry/android/r;->b:Lcom/flurry/android/bl;

    return-void
.end method


# virtual methods
.method final a(Landroid/view/ViewGroup;Lcom/flurry/android/x;)V
    .locals 7

    const/4 v6, 0x1

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/flurry/android/r;->c:Lcom/flurry/android/AdUnit;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/r;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v0}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v0, v6, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/r;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v0}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->d()Lcom/flurry/android/AdSpaceLayout;

    move-result-object v1

    const/4 v0, 0x0

    instance-of v2, p1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lcom/flurry/android/r;->e:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/flurry/android/AdSpaceLayout;->a()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v2

    iget-object v3, p0, Lcom/flurry/android/r;->e:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/flurry/android/AdSpaceLayout;->b()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v3, v1}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    :cond_2
    :goto_1
    if-eqz v0, :cond_b

    invoke-virtual {p2, v0}, Lcom/flurry/android/x;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_3
    instance-of v2, p1, Landroid/widget/AbsoluteLayout;

    if-eqz v2, :cond_4

    new-instance v0, Landroid/widget/AbsoluteLayout$LayoutParams;

    iget-object v2, p0, Lcom/flurry/android/r;->e:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/flurry/android/AdSpaceLayout;->a()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v2

    iget-object v3, p0, Lcom/flurry/android/r;->e:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/flurry/android/AdSpaceLayout;->b()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v3, v1}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v1

    invoke-direct {v0, v2, v1, v5, v5}, Landroid/widget/AbsoluteLayout$LayoutParams;-><init>(IIII)V

    goto :goto_1

    :cond_4
    instance-of v2, p1, Landroid/widget/FrameLayout;

    if-eqz v2, :cond_5

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v2, p0, Lcom/flurry/android/r;->e:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/flurry/android/AdSpaceLayout;->a()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v2

    iget-object v3, p0, Lcom/flurry/android/r;->e:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/flurry/android/AdSpaceLayout;->b()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v3, v1}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v1

    invoke-direct {v0, v2, v1, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    goto :goto_1

    :cond_5
    instance-of v2, p1, Landroid/widget/RelativeLayout;

    if-eqz v2, :cond_2

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v2, p0, Lcom/flurry/android/r;->e:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/flurry/android/AdSpaceLayout;->a()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v2, v3}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v2

    iget-object v3, p0, Lcom/flurry/android/r;->e:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/flurry/android/AdSpaceLayout;->b()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v3, v4}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1}, Lcom/flurry/android/AdSpaceLayout;->e()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    aget-object v2, v1, v5

    const-string v3, "b"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    :cond_6
    :goto_2
    aget-object v2, v1, v6

    const-string v3, "c"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto/16 :goto_1

    :cond_7
    aget-object v2, v1, v5

    const-string/jumbo v3, "t"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_2

    :cond_8
    aget-object v2, v1, v5

    const-string v3, "m"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/16 v2, 0xf

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_2

    :cond_9
    aget-object v2, v1, v6

    const-string v3, "l"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto/16 :goto_1

    :cond_a
    aget-object v1, v1, v6

    const-string v2, "r"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto/16 :goto_1

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ad space layout and alignment from the server is being ignored for ViewGroup subclass "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto/16 :goto_0
.end method

.method final a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AppSpotBannerView.onEvent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v0, p0, Lcom/flurry/android/r;->a:Lcom/flurry/android/bo;

    iget-object v1, p0, Lcom/flurry/android/r;->b:Lcom/flurry/android/bl;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p1, v2, p2}, Lcom/flurry/android/bo;->a(Lcom/flurry/android/bl;Ljava/lang/String;ZLjava/util/Map;)Lcom/flurry/android/bl;

    iget-object v0, p0, Lcom/flurry/android/r;->c:Lcom/flurry/android/AdUnit;

    if-eqz v0, :cond_0

    iget-object v7, p0, Lcom/flurry/android/r;->a:Lcom/flurry/android/bo;

    new-instance v0, Lcom/flurry/android/bj;

    iget-object v3, p0, Lcom/flurry/android/r;->e:Landroid/content/Context;

    iget-object v4, p0, Lcom/flurry/android/r;->c:Lcom/flurry/android/AdUnit;

    iget-object v5, p0, Lcom/flurry/android/r;->b:Lcom/flurry/android/bl;

    iget v6, p0, Lcom/flurry/android/r;->d:I

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/flurry/android/bj;-><init>(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;I)V

    iget-object v1, p0, Lcom/flurry/android/r;->a:Lcom/flurry/android/bo;

    const/4 v2, 0x0

    invoke-virtual {v7, v0, v1, v2}, Lcom/flurry/android/bo;->a(Lcom/flurry/android/bj;Lcom/flurry/android/ao;I)V

    :cond_0
    return-void
.end method

.method a()Z
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/r;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v0}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/flurry/android/r;->d:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->d()Lcom/flurry/android/AdSpaceLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/android/AdSpaceLayout;->d()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "takeover"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public abstract initLayout(Landroid/content/Context;)V
.end method

.method public stop()V
    .locals 0

    return-void
.end method
