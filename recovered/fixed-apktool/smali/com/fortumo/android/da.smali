.class public final Lcom/fortumo/android/da;
.super Landroid/widget/BaseAdapter;
.source "SourceFile"

# interfaces
.implements Lcom/fortumo/android/ej;


# instance fields
.field private a:[Lcom/fortumo/android/cz;

.field private b:Landroid/content/Context;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;)V
    .locals 1

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/fortumo/android/cz;

    iput-object v0, p0, Lcom/fortumo/android/da;->a:[Lcom/fortumo/android/cz;

    iput-object p1, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    iput-object p2, p0, Lcom/fortumo/android/da;->c:Ljava/lang/String;

    iput-object p3, p0, Lcom/fortumo/android/da;->d:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final a(ILandroid/graphics/Bitmap;)V
    .locals 2

    if-lez p1, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/da;->a:[Lcom/fortumo/android/cz;

    array-length v0, v0

    if-gt p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/fortumo/android/da;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/cz;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/fortumo/android/cz;->a(Z)V

    invoke-virtual {v0, p2}, Lcom/fortumo/android/cz;->a(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0}, Lcom/fortumo/android/da;->notifyDataSetChanged()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GetJarOfferAdapter.onIconFetched(int, Bitmap) - offer at position "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " doesn\'t exist."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_0
.end method

.method public final a([Lcom/fortumo/android/cz;)V
    .locals 0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/fortumo/android/da;->a:[Lcom/fortumo/android/cz;

    :cond_0
    invoke-virtual {p0}, Lcom/fortumo/android/da;->notifyDataSetChanged()V

    return-void
.end method

.method public final areAllItemsEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final getCount()I
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/da;->a:[Lcom/fortumo/android/cz;

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final getItem(I)Ljava/lang/Object;
    .locals 2

    if-lez p1, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/da;->a:[Lcom/fortumo/android/cz;

    array-length v0, v0

    if-gt p1, v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/da;->a:[Lcom/fortumo/android/cz;

    add-int/lit8 v1, p1, -0x1

    aget-object v0, v0, v1

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final getItemId(I)J
    .locals 2

    if-lez p1, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/da;->a:[Lcom/fortumo/android/cz;

    array-length v0, v0

    if-gt p1, v0, :cond_0

    add-int/lit8 v0, p1, -0x1

    int-to-long v0, v0

    :goto_0
    return-wide v0

    :cond_0
    const-wide/16 v0, -0x1

    goto :goto_0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11

    const/16 v10, 0x10

    const/high16 v6, 0x41900000    # 18.0f

    const/4 v9, 0x1

    const/4 v7, -0x2

    const/4 v8, 0x0

    if-nez p1, :cond_3

    if-eqz p2, :cond_0

    instance-of v0, p2, Landroid/widget/TextView;

    if-nez v0, :cond_2

    :cond_0
    new-instance p2, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v6}, Landroid/widget/TextView;->setTextSize(F)V

    :goto_0
    iget-object v0, p0, Lcom/fortumo/android/da;->d:Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_1
    return-object p2

    :cond_2
    check-cast p2, Landroid/widget/TextView;

    goto :goto_0

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/fortumo/android/db;

    if-nez v0, :cond_7

    :cond_4
    new-instance v1, Landroid/widget/RelativeLayout;

    iget-object v0, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-direct {v1, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v1, v8, v0, v8, v8}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Lcom/fortumo/android/db;

    invoke-direct {v2}, Lcom/fortumo/android/db;-><init>()V

    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, v2, Lcom/fortumo/android/db;->d:Landroid/widget/ImageView;

    iget-object v3, v2, Lcom/fortumo/android/db;->d:Landroid/widget/ImageView;

    const/16 v4, 0x4d2

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setId(I)V

    const/high16 v3, 0x40a00000    # 5.0f

    iget-object v4, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    invoke-static {v9, v3, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    iget-object v4, v2, Lcom/fortumo/android/db;->d:Landroid/widget/ImageView;

    invoke-virtual {v4, v8, v3, v3, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    const/high16 v3, 0x42480000    # 50.0f

    iget-object v4, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    invoke-static {v9, v3, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int v3, v3

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v2, Lcom/fortumo/android/db;->b:Landroid/widget/TextView;

    iget-object v3, v2, Lcom/fortumo/android/db;->b:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v3, v2, Lcom/fortumo/android/db;->b:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v2, Lcom/fortumo/android/db;->a:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x929

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setId(I)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v5, v2, Lcom/fortumo/android/db;->d:Landroid/widget/ImageView;

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x929

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setId(I)V

    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v5, v2, Lcom/fortumo/android/db;->b:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v5, v2, Lcom/fortumo/android/db;->a:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v2, Lcom/fortumo/android/db;->c:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v5, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x3

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getId()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v6, v2, Lcom/fortumo/android/db;->c:Landroid/widget/TextView;

    invoke-virtual {v6, v8, v8, v8, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object v0, v1

    check-cast v0, Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v3, v4}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    check-cast v0, Landroid/widget/RelativeLayout;

    iget-object v3, v2, Lcom/fortumo/android/db;->c:Landroid/widget/TextView;

    invoke-virtual {v0, v3, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object p2, v1

    move-object v1, v2

    :goto_2
    invoke-virtual {p0, p1}, Lcom/fortumo/android/da;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/cz;

    if-nez v0, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "item at position "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is null"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :cond_5
    if-nez v1, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "viewholder at position "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is null"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :cond_6
    iget-object v2, v1, Lcom/fortumo/android/db;->b:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/fortumo/android/cz;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/fortumo/android/db;->a:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "+"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/fortumo/android/cz;->h()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fortumo/android/da;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Lcom/fortumo/android/db;->c:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/fortumo/android/cz;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Lcom/fortumo/android/cz;->f()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_8

    iget-object v1, v1, Lcom/fortumo/android/db;->d:Landroid/widget/ImageView;

    invoke-virtual {v0}, Lcom/fortumo/android/cz;->f()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_1

    :cond_7
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/db;

    move-object v1, v0

    goto/16 :goto_2

    :cond_8
    iget-object v1, v1, Lcom/fortumo/android/db;->d:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    const-string v3, "icon_getjar"

    invoke-static {v2, v3}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0}, Lcom/fortumo/android/cz;->g()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/fortumo/android/cz;->i()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0, v9}, Lcom/fortumo/android/cz;->a(Z)V

    new-instance v1, Lcom/fortumo/android/ei;

    iget-object v2, p0, Lcom/fortumo/android/da;->b:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/fortumo/android/ei;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/fortumo/android/cz;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p0, p1, v0}, Lcom/fortumo/android/ei;->a(Lcom/fortumo/android/ej;ILjava/lang/String;)V

    goto/16 :goto_1
.end method

.method public final isEnabled(I)Z
    .locals 1

    if-lez p1, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/da;->a:[Lcom/fortumo/android/cz;

    array-length v0, v0

    if-gt p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
