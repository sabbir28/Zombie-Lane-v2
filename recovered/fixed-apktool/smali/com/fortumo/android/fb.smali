.class public final Lcom/fortumo/android/fb;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Lcom/fortumo/android/cy;

.field private b:Lorg/xmlpull/v1/XmlPullParser;

.field private c:Z

.field private d:Z

.field private e:I

.field private f:I

.field private g:Ljava/lang/String;

.field private h:Z

.field private i:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v0, p0, Lcom/fortumo/android/fb;->c:Z

    iput-boolean v0, p0, Lcom/fortumo/android/fb;->d:Z

    new-instance v0, Lcom/fortumo/android/cy;

    invoke-direct {v0, p1, p2}, Lcom/fortumo/android/cy;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    iput p3, p0, Lcom/fortumo/android/fb;->e:I

    iput p4, p0, Lcom/fortumo/android/fb;->f:I

    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Lcom/fortumo/android/cy;Lcom/fortumo/android/FortumoActivity;)Landroid/app/Dialog;
    .locals 16

    new-instance v3, Landroid/app/Dialog;

    const v1, 0x1030010

    move-object/from16 v0, p0

    invoke-direct {v3, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/high16 v1, 0x41a00000    # 20.0f

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v7

    invoke-static/range {p0 .. p0}, Lcom/fortumo/android/fb;->e(Landroid/content/Context;)Landroid/view/ViewGroup;

    move-result-object v8

    invoke-static/range {p0 .. p0}, Lcom/fortumo/android/fb;->f(Landroid/content/Context;)Landroid/view/ViewGroup;

    move-result-object v9

    new-instance v2, Landroid/widget/RelativeLayout;

    move-object/from16 v0, p0

    invoke-direct {v2, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v5, -0x2

    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v10, 0x41700000    # 15.0f

    move-object/from16 v0, p0

    invoke-static {v0, v10}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v4, v1, v5, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    new-instance v5, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x13

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v6, Landroid/widget/ImageView;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x9

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setId(I)V

    const-string v1, "logo_normal"

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/TextView;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v12, -0x2

    invoke-direct {v1, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x3

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setId(I)V

    const/4 v1, 0x2

    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {v10, v1, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v1, 0x5

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v1, -0x1

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x0

    invoke-virtual/range {p2 .. p2}, Lcom/fortumo/android/cy;->e()Z

    move-result v11

    if-eqz v11, :cond_0

    new-instance v1, Landroid/widget/Button;

    move-object/from16 v0, p0

    invoke-direct {v1, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const v11, 0x1080006

    invoke-virtual {v1, v11}, Landroid/widget/Button;->setBackgroundResource(I)V

    const/4 v11, 0x3

    invoke-virtual {v1, v11}, Landroid/widget/Button;->setGravity(I)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/4 v13, -0x2

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v11}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v11, 0x4

    invoke-virtual {v1, v11}, Landroid/widget/Button;->setId(I)V

    new-instance v11, Lcom/fortumo/android/fc;

    move-object/from16 v0, p3

    invoke-direct {v11, v0}, Lcom/fortumo/android/fc;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v1, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    new-instance v11, Landroid/widget/TextView;

    move-object/from16 v0, p0

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/4 v14, -0x2

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v12, 0x2

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setId(I)V

    const/4 v12, 0x2

    const/high16 v13, 0x41800000    # 16.0f

    invoke-virtual {v11, v12, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v12, -0x1

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v12, 0x3

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v12, Landroid/widget/TextView;

    move-object/from16 v0, p0

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/4 v15, -0x2

    invoke-direct {v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v13, 0x3

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setId(I)V

    const/4 v13, 0x2

    const/high16 v14, 0x41800000    # 16.0f

    invoke-virtual {v12, v13, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v13, -0x1

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v13, 0x3

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v13, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v14, -0x2

    const/4 v15, -0x2

    invoke-direct {v13, v14, v15}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0x9

    invoke-virtual {v13, v14}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v14, 0xf

    invoke-virtual {v13, v14}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v2, v6, v13}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual/range {p2 .. p2}, Lcom/fortumo/android/cy;->e()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v10, -0x2

    const/4 v11, -0x2

    invoke-direct {v1, v10, v11}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0xb

    invoke-virtual {v1, v10}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v10, 0xf

    invoke-virtual {v1, v10}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/4 v10, 0x1

    invoke-virtual {v6}, Landroid/widget/ImageView;->getId()I

    move-result v6

    invoke-virtual {v1, v10, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/high16 v6, 0x40a00000    # 5.0f

    move-object/from16 v0, p0

    invoke-static {v0, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual {v1, v6, v10, v11, v12}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v5, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x0

    const/4 v5, 0x0

    invoke-virtual {v2, v7, v1, v7, v5}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    invoke-virtual {v9, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    const/4 v4, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v2, v4}, Lcom/fortumo/android/fb;->a(Landroid/content/Context;IZ)Landroid/widget/Button;

    move-result-object v2

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v6, 0x2

    new-array v6, v6, [I

    fill-array-data v6, :array_0

    invoke-direct {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setDither(Z)V

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v10, 0x2

    new-array v10, v10, [I

    fill-array-data v10, :array_1

    invoke-direct {v5, v6, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setDither(Z)V

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v11, 0x2

    new-array v11, v11, [I

    fill-array-data v11, :array_2

    invoke-direct {v6, v10, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/4 v10, 0x0

    invoke-virtual {v6, v10}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Landroid/graphics/drawable/GradientDrawable;->setDither(Z)V

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-virtual {v6, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v10, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v10}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v11, 0x1

    new-array v11, v11, [I

    const/4 v12, 0x0

    const v13, 0x101009c

    aput v13, v11, v12

    invoke-virtual {v10, v11, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x1

    new-array v5, v5, [I

    const/4 v11, 0x0

    const v12, 0x10100a7

    aput v12, v5, v11

    invoke-virtual {v10, v5, v6}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x0

    new-array v5, v5, [I

    invoke-virtual {v10, v5, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v10}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v4, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v1, v4}, Lcom/fortumo/android/fb;->a(Landroid/content/Context;IZ)Landroid/widget/Button;

    move-result-object v5

    const/4 v4, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v1, v4}, Lcom/fortumo/android/fb;->a(Landroid/content/Context;IZ)Landroid/widget/Button;

    move-result-object v6

    new-instance v1, Lcom/fortumo/android/fd;

    move-object/from16 v4, p1

    invoke-direct/range {v1 .. v6}, Lcom/fortumo/android/fd;-><init>(Landroid/widget/Button;Landroid/app/Dialog;Landroid/content/DialogInterface$OnClickListener;Landroid/widget/Button;Landroid/widget/Button;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v5, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string/jumbo v1, "yes"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/String;

    move-object/from16 v0, p0

    invoke-static {v0, v1, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "info"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/String;

    move-object/from16 v0, p0

    invoke-static {v0, v1, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "no"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/String;

    move-object/from16 v0, p0

    invoke-static {v0, v1, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-static/range {p0 .. p0}, Lcom/fortumo/android/fb;->g(Landroid/content/Context;)Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v7, v2, v7, v4}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v9, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object/from16 v0, p0

    invoke-static {v0, v9}, Lcom/fortumo/android/fb;->b(Landroid/content/Context;Landroid/view/ViewGroup;)V

    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v8}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-object v3

    :array_0
    .array-data 4
        -0xa12ac7
        -0xd470fd
    .end array-data

    :array_1
    .array-data 4
        -0xa12ac7
        -0xd470fd
    .end array-data

    :array_2
    .array-data 4
        -0xdd94fd
        -0xd470fd
    .end array-data
.end method

.method static synthetic a(Landroid/content/Context;)Landroid/view/ViewGroup;
    .locals 1

    invoke-static {p0}, Lcom/fortumo/android/fb;->f(Landroid/content/Context;)Landroid/view/ViewGroup;

    move-result-object v0

    return-object v0
.end method

.method private static a(Landroid/content/Context;IZ)Landroid/widget/Button;
    .locals 11

    const/4 v10, 0x3

    const/high16 v7, 0x40c00000    # 6.0f

    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v1, 0x0

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p2, :cond_0

    move v0, v1

    :goto_0
    const/4 v4, -0x1

    invoke-direct {v3, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput p1, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    new-array v4, v9, [I

    fill-array-data v4, :array_0

    invoke-direct {v0, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setDither(Z)V

    invoke-virtual {v0, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    new-array v5, v9, [I

    fill-array-data v5, :array_1

    invoke-direct {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    invoke-virtual {v3, v8}, Landroid/graphics/drawable/GradientDrawable;->setDither(Z)V

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    new-array v6, v9, [I

    fill-array-data v6, :array_2

    invoke-direct {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    invoke-virtual {v4, v8}, Landroid/graphics/drawable/GradientDrawable;->setDither(Z)V

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    new-instance v5, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    new-array v6, v8, [I

    const v7, 0x101009c

    aput v7, v6, v1

    invoke-virtual {v5, v6, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v3, v8, [I

    const v6, 0x10100a7

    aput v6, v3, v1

    invoke-virtual {v5, v3, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v3, v1, [I

    invoke-virtual {v5, v3, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-array v0, v10, [[I

    new-array v3, v8, [I

    const v4, 0x101009c

    aput v4, v3, v1

    aput-object v3, v0, v1

    new-array v3, v8, [I

    const v4, 0x10100a7

    aput v4, v3, v1

    aput-object v3, v0, v8

    new-array v3, v1, [I

    aput-object v3, v0, v9

    new-instance v3, Landroid/content/res/ColorStateList;

    new-array v4, v10, [I

    fill-array-data v4, :array_3

    invoke-direct {v3, v0, v4}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(Landroid/content/res/ColorStateList;)V

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v0, 0x41900000    # 18.0f

    invoke-virtual {v2, v9, v0}, Landroid/widget/Button;->setTextSize(IF)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setSingleLine(Z)V

    return-object v2

    :cond_0
    const/4 v0, -0x2

    goto/16 :goto_0

    nop

    :array_0
    .array-data 4
        -0x5c5c5d
        -0xd1d1d2
    .end array-data

    :array_1
    .array-data 4
        -0x5c5c5d
        -0xd1d1d2
    .end array-data

    :array_2
    .array-data 4
        -0xb3b3b4
        -0xd1d1d2
    .end array-data

    :array_3
    .array-data 4
        -0xfefeff
        -0xfefeff
        -0x1
    .end array-data
.end method

.method private a()V
    .locals 5

    const/4 v4, 0x0

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const-string/jumbo v1, "status"

    invoke-interface {v0, v4, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const-string v2, "code"

    invoke-interface {v1, v4, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-eqz v1, :cond_0

    new-instance v2, Lcom/fortumo/android/ed;

    invoke-direct {v2, v3, v1, v0}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v2

    :catch_0
    move-exception v0

    new-instance v0, Lcom/fortumo/android/ed;

    const/4 v1, -0x5

    const-string v2, "couldn\'t parse XML"

    invoke-direct {v0, v3, v1, v2}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    :goto_0
    if-eq v0, v3, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic a(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/fortumo/android/fb;->b(Landroid/content/Context;Landroid/view/ViewGroup;)V

    return-void
.end method

.method private a(Lcom/fortumo/android/do;)V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const-string/jumbo v1, "shortcode"

    invoke-interface {v0, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/fortumo/android/do;->j(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const-string v1, "keyword"

    invoke-interface {v0, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/fortumo/android/do;->k(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const-string v1, "mt_pattern"

    invoke-interface {v0, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/fortumo/android/do;->l(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const-string v1, "optional"

    invoke-interface {v0, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/fortumo/android/do;->b(Z)V

    iget-object v0, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const-string v1, "mo_pattern"

    invoke-interface {v0, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/fortumo/android/do;->m(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/fortumo/android/fb;->c()V

    return-void
.end method

.method static synthetic b(Landroid/content/Context;)Landroid/view/ViewGroup;
    .locals 1

    invoke-static {p0}, Lcom/fortumo/android/fb;->e(Landroid/content/Context;)Landroid/view/ViewGroup;

    move-result-object v0

    return-object v0
.end method

.method private b()V
    .locals 20

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "id"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v3}, Lcom/fortumo/android/cy;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Lcom/fortumo/android/ed;

    const/4 v3, 0x1

    const/4 v4, -0x3

    const-string v5, "Service ID does not match the one received from server. discarding."

    invoke-direct {v2, v3, v4, v5}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v2

    :cond_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    :goto_0
    const/4 v3, 0x1

    if-eq v2, v3, :cond_27

    const/4 v3, 0x3

    if-eq v2, v3, :cond_27

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_28

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "countries"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_28

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    :goto_1
    const/4 v3, 0x1

    if-eq v2, v3, :cond_26

    const/4 v3, 0x3

    if-eq v2, v3, :cond_26

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_25

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "country"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_25

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v4, 0x0

    const-string/jumbo v5, "virtual_credit_sales"

    invoke-interface {v3, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->a(Z)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v4, 0x0

    const-string/jumbo v5, "vat"

    invoke-interface {v3, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->h(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const-string/jumbo v4, "timeout"

    invoke-static {v3, v4}, Lcom/fortumo/android/dn;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/fortumo/android/cy;->a(J)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "disabled"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "true"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/fortumo/android/fb;->h:Z

    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/fortumo/android/fb;->d:Z

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    :goto_2
    const/4 v3, 0x1

    if-eq v2, v3, :cond_24

    const/4 v3, 0x3

    if-eq v2, v3, :cond_24

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_22

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "prices"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    :goto_3
    const/4 v3, 0x1

    if-eq v2, v3, :cond_22

    const/4 v3, 0x3

    if-eq v2, v3, :cond_22

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_14

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "price"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    new-instance v14, Lcom/fortumo/android/do;

    invoke-direct {v14}, Lcom/fortumo/android/do;-><init>()V

    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "amount"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/fortumo/android/do;->a(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "currency"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/fortumo/android/do;->b(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "code"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/fortumo/android/do;->c(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "display"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/fortumo/android/do;->d(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string/jumbo v4, "sku"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/fortumo/android/do;->q(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string/jumbo v4, "vat_included"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v14, v2}, Lcom/fortumo/android/do;->a(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    :goto_4
    const/4 v3, 0x1

    if-eq v2, v3, :cond_12

    const/4 v3, 0x3

    if-eq v2, v3, :cond_12

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_11

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "message_profile"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    :try_start_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "all_operators"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/fortumo/android/fb;->d:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    :cond_1
    :goto_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "keyword"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string/jumbo v4, "shortcode"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    :goto_6
    const/4 v3, 0x1

    if-eq v2, v3, :cond_10

    const/4 v3, 0x3

    if-eq v2, v3, :cond_10

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "operators"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    :goto_7
    const/4 v3, 0x1

    if-eq v2, v3, :cond_e

    const/4 v3, 0x3

    if-eq v2, v3, :cond_e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_c

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "operator"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v13, 0x0

    const/4 v12, 0x0

    const/4 v11, 0x0

    const/4 v10, 0x0

    const/4 v9, 0x1

    const/4 v8, 0x0

    const/4 v7, 0x0

    const/4 v6, 0x0

    const/4 v5, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v17, "billing_type"

    move-object/from16 v0, v17

    invoke-interface {v2, v3, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v2, 0x0

    const-string v17, "cmcc"

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v2, 0x2

    :cond_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    move/from16 v19, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move v8, v9

    move-object v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move/from16 v13, v19

    :goto_8
    const/16 v17, 0x1

    move/from16 v0, v17

    if-eq v13, v0, :cond_b

    const/16 v17, 0x3

    move/from16 v0, v17

    if-eq v13, v0, :cond_b

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v13

    const/16 v17, 0x2

    move/from16 v0, v17

    if-ne v13, v0, :cond_3

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v17, "cmcc_config"

    move-object/from16 v0, v17

    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v4, 0x0

    const-string v5, "cpid"

    invoke-interface {v3, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v4, 0x0

    const-string/jumbo v13, "url"

    invoke-interface {v3, v4, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v13, 0x0

    const-string/jumbo v17, "shortcode"

    move-object/from16 v0, v17

    invoke-interface {v3, v13, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct/range {p0 .. p0}, Lcom/fortumo/android/fb;->c()V

    :cond_3
    :goto_9
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v13

    goto :goto_8

    :catch_0
    move-exception v2

    new-instance v2, Lcom/fortumo/android/ed;

    const/4 v3, 0x1

    const/4 v4, -0x5

    const-string v5, "Malformed price tag in XML"

    invoke-direct {v2, v3, v4, v5}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v2

    :cond_4
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v17, "mnc_codes"

    move-object/from16 v0, v17

    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_7

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v13

    :goto_a
    const/16 v17, 0x1

    move/from16 v0, v17

    if-eq v13, v0, :cond_3

    const/16 v17, 0x3

    move/from16 v0, v17

    if-eq v13, v0, :cond_3

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v13

    const/16 v17, 0x2

    move/from16 v0, v17

    if-ne v13, v0, :cond_6

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v17, "mnc"

    move-object/from16 v0, v17

    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_6

    :try_start_2
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/16 v17, 0x0

    const-string v18, "code"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-interface {v13, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    move-object/from16 v0, p0

    iget v0, v0, Lcom/fortumo/android/fb;->f:I

    move/from16 v17, v0

    move/from16 v0, v17

    if-ne v13, v0, :cond_5

    const/4 v13, 0x1

    move-object/from16 v0, p0

    iput-boolean v13, v0, Lcom/fortumo/android/fb;->d:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :cond_5
    invoke-direct/range {p0 .. p0}, Lcom/fortumo/android/fb;->c()V

    :cond_6
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v13

    goto :goto_a

    :catch_1
    move-exception v2

    new-instance v2, Lcom/fortumo/android/ed;

    const/4 v3, 0x1

    const/4 v4, -0x5

    const-string v5, "malformed mnc code"

    invoke-direct {v2, v3, v4, v5}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v2

    :cond_7
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v17, "credits"

    move-object/from16 v0, v17

    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_8

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v9, 0x0

    const-string v10, "name"

    invoke-interface {v8, v9, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v9, 0x0

    const-string v10, "amount"

    invoke-interface {v8, v9, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v9, 0x0

    const-string v10, "display"

    invoke-interface {v8, v9, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v9, 0x0

    const-string v13, "description"

    invoke-interface {v8, v9, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const-string v13, "multiplier"

    const/16 v17, 0x1

    move/from16 v0, v17

    invoke-static {v8, v13, v0}, Lcom/fortumo/android/dn;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Z)Z

    move-result v8

    invoke-direct/range {p0 .. p0}, Lcom/fortumo/android/fb;->c()V

    goto/16 :goto_9

    :cond_8
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v17, "confirmation_text"

    move-object/from16 v0, v17

    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_9

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v7}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_9

    :cond_9
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v17, "confirmation_html"

    move-object/from16 v0, v17

    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_a

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v6}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_9

    :cond_a
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v13}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v17, "opt_in_profile"

    move-object/from16 v0, v17

    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_3

    move-object/from16 v0, p0

    invoke-direct {v0, v14}, Lcom/fortumo/android/fb;->a(Lcom/fortumo/android/do;)V

    goto/16 :goto_9

    :cond_b
    move-object/from16 v0, p0

    iget-boolean v13, v0, Lcom/fortumo/android/fb;->d:Z

    if-eqz v13, :cond_c

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v13, v7}, Lcom/fortumo/android/cy;->i(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v7, v6}, Lcom/fortumo/android/cy;->s(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v6, v2}, Lcom/fortumo/android/cy;->b(I)V

    invoke-virtual {v14, v12}, Lcom/fortumo/android/do;->h(Ljava/lang/String;)V

    invoke-virtual {v14, v11}, Lcom/fortumo/android/do;->g(Ljava/lang/String;)V

    invoke-virtual {v14, v10}, Lcom/fortumo/android/do;->i(Ljava/lang/String;)V

    invoke-virtual {v14, v8}, Lcom/fortumo/android/do;->c(Z)V

    invoke-virtual {v14, v9}, Lcom/fortumo/android/do;->p(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v2, v5}, Lcom/fortumo/android/cy;->n(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v2, v4}, Lcom/fortumo/android/cy;->o(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->p(Ljava/lang/String;)V

    :cond_c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto/16 :goto_7

    :cond_d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "confirmation_profile"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "failed_pattern"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/fortumo/android/do;->n(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "confirmation_pattern"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lcom/fortumo/android/do;->o(Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/fortumo/android/fb;->c()V

    :cond_e
    :goto_b
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto/16 :goto_6

    :cond_f
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "opt_in_profile"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e

    move-object/from16 v0, p0

    invoke-direct {v0, v14}, Lcom/fortumo/android/fb;->a(Lcom/fortumo/android/do;)V

    goto :goto_b

    :cond_10
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/fortumo/android/fb;->d:Z

    if-eqz v2, :cond_11

    invoke-virtual {v14, v15}, Lcom/fortumo/android/do;->f(Ljava/lang/String;)V

    move-object/from16 v0, v16

    invoke-virtual {v14, v0}, Lcom/fortumo/android/do;->e(Ljava/lang/String;)V

    :cond_11
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto/16 :goto_4

    :cond_12
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/fortumo/android/fb;->d:Z

    if-eqz v2, :cond_14

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->g:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_13

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->g:Ljava/lang/String;

    invoke-virtual {v14}, Lcom/fortumo/android/do;->u()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    :cond_13
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v2, v14}, Lcom/fortumo/android/cy;->a(Lcom/fortumo/android/do;)V

    :cond_14
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto/16 :goto_3

    :cond_15
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "mcc_codes"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    :goto_c
    const/4 v3, 0x1

    if-eq v2, v3, :cond_22

    const/4 v3, 0x3

    if-eq v2, v3, :cond_22

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_17

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "mcc"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_17

    :try_start_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v3, 0x0

    const-string v4, "code"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/fortumo/android/fb;->e:I

    if-ne v2, v3, :cond_16

    const/4 v2, 0x1

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/fortumo/android/fb;->c:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :cond_16
    invoke-direct/range {p0 .. p0}, Lcom/fortumo/android/fb;->c()V

    :cond_17
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto :goto_c

    :catch_2
    move-exception v2

    new-instance v2, Lcom/fortumo/android/ed;

    const/4 v3, 0x1

    const/4 v4, -0x5

    const-string v5, "malformed mcc code"

    invoke-direct {v2, v3, v4, v5}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v2

    :cond_18
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "info_text"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    :goto_d
    const/4 v3, 0x1

    if-eq v2, v3, :cond_22

    const/4 v3, 0x3

    if-eq v2, v3, :cond_22

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_19

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "local"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->e(Ljava/lang/String;)V

    :cond_19
    :goto_e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto :goto_d

    :cond_1a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "english"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_19

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->d(Ljava/lang/String;)V

    goto :goto_e

    :cond_1b
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "legal_text"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1e

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    :goto_f
    const/4 v3, 0x1

    if-eq v2, v3, :cond_22

    const/4 v3, 0x3

    if-eq v2, v3, :cond_22

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1c

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "local"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1d

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->g(Ljava/lang/String;)V

    :cond_1c
    :goto_10
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto :goto_f

    :cond_1d
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "english"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->f(Ljava/lang/String;)V

    goto :goto_10

    :cond_1e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pending_text"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_21

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    :goto_11
    const/4 v3, 0x1

    if-eq v2, v3, :cond_22

    const/4 v3, 0x3

    if-eq v2, v3, :cond_22

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1f

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "local"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->r(Ljava/lang/String;)V

    :cond_1f
    :goto_12
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto :goto_11

    :cond_20
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "english"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->q(Ljava/lang/String;)V

    goto :goto_12

    :cond_21
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "support"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v4, 0x0

    const-string v5, "email"

    invoke-interface {v3, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->b(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v4, 0x0

    const-string v5, "phone"

    invoke-interface {v3, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->c(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v4, 0x0

    const-string/jumbo v5, "website"

    invoke-interface {v3, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->a(Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/fortumo/android/fb;->c()V

    :cond_22
    :goto_13
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto/16 :goto_2

    :cond_23
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "disabled_reason"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_22

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/fortumo/android/fb;->i:Ljava/lang/String;

    goto :goto_13

    :cond_24
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/fortumo/android/fb;->c:Z

    if-nez v2, :cond_26

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v2}, Lcom/fortumo/android/cy;->r()V

    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/fortumo/android/fb;->h:Z

    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/fortumo/android/fb;->i:Ljava/lang/String;

    :cond_25
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto/16 :goto_1

    :cond_26
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/fortumo/android/fb;->c:Z

    if-eqz v2, :cond_28

    :cond_27
    return-void

    :cond_28
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    goto/16 :goto_0

    :catch_3
    move-exception v2

    goto/16 :goto_5
.end method

.method private static b(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 9

    const/4 v1, -0x1

    const/4 v8, 0x0

    const/high16 v4, 0x40400000    # 3.0f

    const/4 v6, -0x2

    const/4 v7, 0x0

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41700000    # 15.0f

    invoke-static {p0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x15

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const-string v3, "#FF373636"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v3, 0x8

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {p0, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v7, v7, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    const-string v4, "powered_by"

    new-array v5, v7, [Ljava/lang/String;

    invoke-static {p0, v4, v5}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const-string v6, "fortumo_logo"

    invoke-static {p0, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v0

    invoke-virtual {p1, v7, v0, v7, v7}, Landroid/view/ViewGroup;->setPadding(IIII)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x41000000    # 8.0f
        0x41000000    # 8.0f
    .end array-data
.end method

.method static synthetic c(Landroid/content/Context;)Landroid/view/ViewGroup;
    .locals 1

    invoke-static {p0}, Lcom/fortumo/android/fb;->g(Landroid/content/Context;)Landroid/view/ViewGroup;

    move-result-object v0

    return-object v0
.end method

.method private c()V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    :goto_0
    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic d(Landroid/content/Context;)Landroid/widget/Button;
    .locals 2

    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/fortumo/android/fb;->a(Landroid/content/Context;IZ)Landroid/widget/Button;

    move-result-object v0

    return-object v0
.end method

.method private static e(Landroid/content/Context;)Landroid/view/ViewGroup;
    .locals 3

    const/4 v2, -0x1

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method private static f(Landroid/content/Context;)Landroid/view/ViewGroup;
    .locals 5

    const/4 v4, 0x1

    const/4 v2, -0x2

    const/high16 v3, 0x41200000    # 10.0f

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v3}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-static {p0, v3}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v3, 0x2

    new-array v3, v3, [I

    fill-array-data v3, :array_0

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {p0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v2

    const v3, -0xf9f9fa

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setDither(Z)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setGradientType(I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-object v0

    nop

    :array_0
    .array-data 4
        -0xb8b8b9
        -0xebebec    # -1.9683E38f
    .end array-data
.end method

.method private static g(Landroid/content/Context;)Landroid/view/ViewGroup;
    .locals 5

    const/4 v4, 0x0

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {p0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v4, v1, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method


# virtual methods
.method public final a(Ljava/io/InputStream;)Lcom/fortumo/android/cy;
    .locals 8

    const/4 v4, 0x2

    const/4 v0, 0x0

    const/4 v7, 0x1

    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v1

    invoke-virtual {v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    iput-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v2, 0x0

    invoke-interface {v1, p1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/fortumo/android/fb;->h:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/fortumo/android/fb;->i:Ljava/lang/String;

    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    :goto_0
    if-eq v1, v7, :cond_5

    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    if-ne v1, v4, :cond_4

    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "services_api_response"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    const/4 v2, 0x0

    const-string/jumbo v3, "version"

    invoke-interface {v1, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "7.0"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Lcom/fortumo/android/ed;

    const/4 v3, 0x1

    const/4 v4, -0x6

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "big XML has version="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", supported="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "7.0"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v4, v1}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    :catch_0
    move-exception v0

    throw v0

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    :goto_1
    if-eq v1, v7, :cond_3

    const/4 v2, 0x3

    if-eq v1, v2, :cond_3

    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    if-ne v1, v4, :cond_1

    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "status"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/fortumo/android/fb;->a()V

    :cond_1
    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "service"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/fortumo/android/fb;->b()V

    iget-boolean v1, p0, Lcom/fortumo/android/fb;->c:Z

    if-eqz v1, :cond_1

    :cond_3
    iget-boolean v1, p0, Lcom/fortumo/android/fb;->c:Z

    if-nez v1, :cond_5

    :cond_4
    iget-object v1, p0, Lcom/fortumo/android/fb;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    goto/16 :goto_0

    :cond_5
    iget-boolean v1, p0, Lcom/fortumo/android/fb;->h:Z

    if-eqz v1, :cond_6

    new-instance v1, Lcom/fortumo/android/ed;

    const/4 v2, 0x1

    const/16 v3, -0x9

    iget-object v4, p0, Lcom/fortumo/android/fb;->i:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;Z)V

    throw v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    :catch_1
    move-exception v0

    new-instance v1, Lcom/fortumo/android/ed;

    const/4 v2, -0x5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "xppe: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v7, v2, v0}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v1

    :cond_6
    :try_start_2
    iget-boolean v1, p0, Lcom/fortumo/android/fb;->c:Z

    if-nez v1, :cond_7

    new-instance v1, Lcom/fortumo/android/ed;

    const/4 v2, 0x1

    const/4 v3, 0x5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No country with mcc="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/fortumo/android/fb;->e:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " found"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    move-exception v1

    invoke-static {v1}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    :goto_2
    return-object v0

    :cond_7
    :try_start_3
    iget-boolean v1, p0, Lcom/fortumo/android/fb;->d:Z

    if-nez v1, :cond_8

    new-instance v1, Lcom/fortumo/android/ed;

    const/4 v2, 0x1

    const/4 v3, 0x7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No network with mnc="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/fortumo/android/fb;->f:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " found"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v1

    :cond_8
    iget-object v1, p0, Lcom/fortumo/android/fb;->g:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, p0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v1}, Lcom/fortumo/android/cy;->j()I

    move-result v1

    if-nez v1, :cond_9

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Product with SKU = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/fortumo/android/fb;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " isn\'t found."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    :cond_9
    iget-object v1, p0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v1}, Lcom/fortumo/android/cy;->a()V

    iget-object v0, p0, Lcom/fortumo/android/fb;->a:Lcom/fortumo/android/cy;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_2
.end method

.method public final a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/fb;->g:Ljava/lang/String;

    return-void
.end method
