.class public Lcom/facebook/internal/LikeButton;
.super Landroid/widget/Button;


# instance fields
.field private isLiked:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-boolean p2, p0, Lcom/facebook/internal/LikeButton;->isLiked:Z

    invoke-direct {p0}, Lcom/facebook/internal/LikeButton;->initialize()V

    return-void
.end method

.method private initialize()V
    .locals 5

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/facebook/internal/LikeButton;->setGravity(I)V

    invoke-virtual {p0}, Lcom/facebook/internal/LikeButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070008

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/facebook/internal/LikeButton;->setTextColor(I)V

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/facebook/internal/LikeButton;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060012

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/facebook/internal/LikeButton;->setTextSize(IF)V

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, v0}, Lcom/facebook/internal/LikeButton;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p0}, Lcom/facebook/internal/LikeButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060011

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/facebook/internal/LikeButton;->setCompoundDrawablePadding(I)V

    invoke-virtual {p0}, Lcom/facebook/internal/LikeButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06000d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/facebook/internal/LikeButton;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06000f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {p0}, Lcom/facebook/internal/LikeButton;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f06000e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {p0}, Lcom/facebook/internal/LikeButton;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f060010

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/facebook/internal/LikeButton;->setPadding(IIII)V

    invoke-direct {p0}, Lcom/facebook/internal/LikeButton;->updateForLikeStatus()V

    return-void
.end method

.method private updateForLikeStatus()V
    .locals 2

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/facebook/internal/LikeButton;->isLiked:Z

    if-eqz v0, :cond_0

    const v0, 0x7f020013

    invoke-virtual {p0, v0}, Lcom/facebook/internal/LikeButton;->setBackgroundResource(I)V

    const v0, 0x7f020011

    invoke-virtual {p0, v0, v1, v1, v1}, Lcom/facebook/internal/LikeButton;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    invoke-virtual {p0}, Lcom/facebook/internal/LikeButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080004

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/facebook/internal/LikeButton;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void

    :cond_0
    const v0, 0x7f02000d

    invoke-virtual {p0, v0}, Lcom/facebook/internal/LikeButton;->setBackgroundResource(I)V

    const v0, 0x7f020010

    invoke-virtual {p0, v0, v1, v1, v1}, Lcom/facebook/internal/LikeButton;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    invoke-virtual {p0}, Lcom/facebook/internal/LikeButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080003

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/facebook/internal/LikeButton;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method


# virtual methods
.method public setLikeState(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/facebook/internal/LikeButton;->isLiked:Z

    if-eq p1, v0, :cond_0

    iput-boolean p1, p0, Lcom/facebook/internal/LikeButton;->isLiked:Z

    invoke-direct {p0}, Lcom/facebook/internal/LikeButton;->updateForLikeStatus()V

    :cond_0
    return-void
.end method
