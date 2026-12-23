.class public Lcom/fortumo/android/FortumoActivity;
.super Landroid/app/Activity;
.source "SourceFile"

# interfaces
.implements Lcom/fortumo/android/dm;
.implements Lcom/fortumo/android/ds;


# static fields
.field public static final EXTRA_APP_SECRET:Ljava/lang/String; = "com.fortumo.android.extra.APP_SECRET"

.field public static final EXTRA_CREDITS_MULT:Ljava/lang/String; = "com.fortumo.android.extra.CREDITS_MULT"

.field public static final EXTRA_DISPLAY_STRING:Ljava/lang/String; = "com.fortumo.android.extra.DISPLAY_STRING"

.field public static final EXTRA_PRODUCT_NAME:Ljava/lang/String; = "com.fortumo.android.extra.PRODUCT_NAME"

.field public static final EXTRA_PRODUCT_TYPE:Ljava/lang/String; = "com.fortumo.android.extra.PRODUCT_TYPE"

.field public static final EXTRA_SERVICE_ID:Ljava/lang/String; = "com.fortumo.android.extra.SERVICE_ID"

.field public static final EXTRA_SKU:Ljava/lang/String; = "com.fortumo.android.extra.PRODUCT_ID"

.field public static final RESULT_BILLINGSTATUS:Ljava/lang/String; = "com.fortumo.android.result.BILLINGSTATUS"

.field public static final RESULT_CREDIT_AMOUNT:Ljava/lang/String; = "com.fortumo.android.result.CREDIT_AMOUNT"

.field public static final RESULT_CREDIT_NAME:Ljava/lang/String; = "com.fortumo.android.result.CREDIT_NAME"

.field public static final RESULT_MESSAGEID:Ljava/lang/String; = "com.fortumo.android.result.MESSAGEID"

.field public static final RESULT_PAYMENT_CODE:Ljava/lang/String; = "com.fortumo.android.result.PAYMENT_CODE"

.field public static final RESULT_PRICE_AMOUNT:Ljava/lang/String; = "com.fortumo.android.result.PRICE_AMOUNT"

.field public static final RESULT_PRICE_CURRENCY:Ljava/lang/String; = "com.fortumo.android.result.PRICE_CURRENCY"

.field public static final RESULT_PRODUCT_NAME:Ljava/lang/String; = "com.fortumo.android.result.PRODUCT_NAME"

.field public static final RESULT_SERVICE_ID:Ljava/lang/String; = "com.fortumo.android.result.SERVICE_ID"

.field public static final RESULT_SKU:Ljava/lang/String; = "com.fortumo.android.result.SKU"

.field public static final RESULT_USER_ID:Ljava/lang/String; = "com.fortumo.android.result.USER_ID"

.field private static final y:Landroid/content/DialogInterface$OnKeyListener;


# instance fields
.field private A:Landroid/content/DialogInterface$OnClickListener;

.field private B:Landroid/content/DialogInterface$OnClickListener;

.field private a:Lcom/fortumo/android/cg;

.field private b:Lcom/fortumo/android/dp;

.field private c:Lcom/fortumo/android/df;

.field private d:Lcom/fortumo/android/cy;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:I

.field private j:D

.field private k:Landroid/os/Handler;

.field private l:[Ljava/lang/String;

.field private m:I

.field private n:Lcom/fortumo/android/FortumoService;

.field private volatile o:Z

.field private p:Ljava/lang/String;

.field private q:Ljava/lang/String;

.field private r:Ljava/lang/String;

.field private s:Ljava/lang/String;

.field private t:Ljava/lang/String;

.field private u:Z

.field private v:I

.field private w:Landroid/app/Dialog;

.field private x:Z

.field private z:Landroid/content/ServiceConnection;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/fortumo/android/ae;

    invoke-direct {v0}, Lcom/fortumo/android/ae;-><init>()V

    sput-object v0, Lcom/fortumo/android/FortumoActivity;->y:Landroid/content/DialogInterface$OnKeyListener;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput-object v1, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    iput v0, p0, Lcom/fortumo/android/FortumoActivity;->m:I

    iput-boolean v0, p0, Lcom/fortumo/android/FortumoActivity;->o:Z

    iput-object v1, p0, Lcom/fortumo/android/FortumoActivity;->w:Landroid/app/Dialog;

    iput-boolean v0, p0, Lcom/fortumo/android/FortumoActivity;->x:Z

    new-instance v0, Lcom/fortumo/android/ap;

    invoke-direct {v0, p0}, Lcom/fortumo/android/ap;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->z:Landroid/content/ServiceConnection;

    new-instance v0, Lcom/fortumo/android/be;

    invoke-direct {v0, p0}, Lcom/fortumo/android/be;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->A:Landroid/content/DialogInterface$OnClickListener;

    new-instance v0, Lcom/fortumo/android/bg;

    invoke-direct {v0, p0}, Lcom/fortumo/android/bg;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->B:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/FortumoActivity;I)I
    .locals 0

    iput p1, p0, Lcom/fortumo/android/FortumoActivity;->m:I

    return p1
.end method

.method private a(I)Landroid/app/Dialog;
    .locals 7

    const/4 v4, 0x0

    const/4 v3, -0x2

    const-string v0, "piggybank"

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v1, Lcom/fortumo/android/fe;

    invoke-direct {v1, p0}, Lcom/fortumo/android/fe;-><init>(Landroid/content/Context;)V

    move-object v0, v1

    check-cast v0, Lcom/fortumo/android/fe;

    invoke-virtual {v0}, Lcom/fortumo/android/fe;->b()Landroid/app/AlertDialog$Builder;

    move-object v6, v1

    :goto_0
    const-string v0, "ok"

    new-array v1, v4, [Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/fortumo/android/av;

    invoke-direct {v1, p0, p1}, Lcom/fortumo/android/av;-><init>(Lcom/fortumo/android/FortumoActivity;I)V

    invoke-virtual {v6, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lcom/fortumo/android/aw;

    invoke-direct {v0, p0, p1}, Lcom/fortumo/android/aw;-><init>(Lcom/fortumo/android/FortumoActivity;I)V

    invoke-virtual {v6, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->i()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v2}, Lcom/fortumo/android/cy;->h()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    if-eqz v0, :cond_0

    const-string v2, "en"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->h()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :goto_1
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v4}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x1060001

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    const-string v1, ""

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<font color=\"rgb("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")\">"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "</font>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "text/html"

    const-string v4, "UTF-8"

    const-string v5, ""

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v6, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    return-object v0

    :cond_2
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    move-object v6, v1

    goto/16 :goto_0

    :cond_3
    move-object v2, v0

    goto :goto_1
.end method

.method private a(Ljava/lang/String;)Landroid/app/Dialog;
    .locals 3

    const-string v0, "piggybank"

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/fortumo/android/fe;

    invoke-direct {v0, p0}, Lcom/fortumo/android/fe;-><init>(Landroid/content/Context;)V

    :goto_0
    const-string v1, "ok"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-static {p0, v1, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/fortumo/android/ak;

    invoke-direct {v2, p0}, Lcom/fortumo/android/ak;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v1, Lcom/fortumo/android/al;

    invoke-direct {v1, p0}, Lcom/fortumo/android/al;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    return-object v0

    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    goto :goto_0
.end method

.method static synthetic a(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/FortumoService;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    return-object v0
.end method

.method static synthetic a(Lcom/fortumo/android/FortumoActivity;Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/FortumoService;
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    return-object p1
.end method

.method private a(Landroid/app/AlertDialog;I)V
    .locals 4

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->k:Landroid/os/Handler;

    new-instance v1, Lcom/fortumo/android/ah;

    invoke-direct {v1, p0, p1, p2}, Lcom/fortumo/android/ah;-><init>(Lcom/fortumo/android/FortumoActivity;Landroid/app/AlertDialog;I)V

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/FortumoActivity;Landroid/app/AlertDialog;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/fortumo/android/FortumoActivity;->a(Landroid/app/AlertDialog;I)V

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/FortumoActivity;Ljava/lang/String;)V
    .locals 3

    const-string v0, "Fortumo"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/fortumo/android/FortumoActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "com.fortumo.android.preference.PHONE_NUMBER"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "com.fortumo.android.preference.SUBSCRIBER_ID"

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/fortumo/android/eu;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-static {v0}, Lcom/fortumo/android/es;->a(Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/FortumoActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "Fortumo"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/fortumo/android/FortumoActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "com.fortumo.android.preferences"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-static {v0}, Lcom/fortumo/android/es;->a(Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method

.method private a(Z)V
    .locals 4

    const/4 v3, 0x0

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.fortumo.android.result.PRODUCT_NAME"

    iget-object v2, p0, Lcom/fortumo/android/FortumoActivity;->g:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v3, v0}, Lcom/fortumo/android/FortumoActivity;->setResult(ILandroid/content/Intent;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "activity.cancel() : offerUrl = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->q()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->q()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Offers dialog displayed"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    invoke-virtual {v0}, Lcom/fortumo/android/FortumoService;->b()V

    :goto_1
    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    iget-boolean v0, p0, Lcom/fortumo/android/FortumoActivity;->x:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->e:Ljava/lang/String;

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->g:Ljava/lang/String;

    invoke-static {p0, v3, v0, v1}, Lcom/fortumo/android/df;->a(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/FortumoActivity;->x:Z

    :cond_2
    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->finish()V

    goto :goto_1
.end method

.method private a([Lcom/fortumo/android/cz;Landroid/app/Dialog;)V
    .locals 6

    const/4 v5, -0x1

    const/4 v4, 0x0

    new-instance v0, Landroid/widget/RelativeLayout;

    invoke-direct {v0, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v4, v1, v4, v4}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    const/16 v0, 0x29

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_0

    array-length v1, p1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const/16 v0, 0x2c

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    check-cast v1, Lcom/fortumo/android/da;

    invoke-virtual {v1, p1}, Lcom/fortumo/android/da;->a([Lcom/fortumo/android/cz;)V

    new-instance v1, Lcom/fortumo/android/bf;

    invoke-direct {v1, p0}, Lcom/fortumo/android/bf;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput v5, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v5, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/FortumoActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/fortumo/android/FortumoActivity;->o:Z

    return p1
.end method

.method static synthetic b(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cy;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    return-object v0
.end method

.method static synthetic b(Lcom/fortumo/android/FortumoActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/fortumo/android/FortumoActivity;->a(Z)V

    return-void
.end method

.method static synthetic c()Landroid/content/DialogInterface$OnKeyListener;
    .locals 1

    sget-object v0, Lcom/fortumo/android/FortumoActivity;->y:Landroid/content/DialogInterface$OnKeyListener;

    return-object v0
.end method

.method static synthetic c(Lcom/fortumo/android/FortumoActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/fortumo/android/FortumoActivity;->o:Z

    return v0
.end method

.method private d()Landroid/app/Dialog;
    .locals 7

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->j()I

    move-result v2

    new-array v3, v2, [Ljava/lang/String;

    new-array v4, v2, [Ljava/lang/String;

    move v0, v1

    :goto_0
    if-ge v0, v2, :cond_0

    iget-object v5, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v5, v0}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v5

    invoke-virtual {v5}, Lcom/fortumo/android/do;->s()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v0

    invoke-virtual {v5}, Lcom/fortumo/android/do;->p()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->j()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v1, Lcom/fortumo/android/ex;

    invoke-direct {v1, p0, v3, v4}, Lcom/fortumo/android/ex;-><init>(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;)V

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v3, Lcom/fortumo/android/ay;

    invoke-direct {v3, p0}, Lcom/fortumo/android/ay;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v2, v1, v0, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/fortumo/android/ax;

    invoke-direct {v1, p0}, Lcom/fortumo/android/ax;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    return-object v0
.end method

.method static synthetic d(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/dp;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    return-object v0
.end method

.method private e()V
    .locals 5

    const/4 v4, 0x3

    const/4 v0, -0x1

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.fortumo.android.result.PRODUCT_NAME"

    iget-object v3, p0, Lcom/fortumo/android/FortumoActivity;->g:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.fortumo.android.result.BILLINGSTATUS"

    invoke-virtual {v1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/fortumo/android/FortumoActivity;->setResult(ILandroid/content/Intent;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->e:Ljava/lang/String;

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->g:Ljava/lang/String;

    invoke-static {p0, v4, v0, v1}, Lcom/fortumo/android/df;->a(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->finish()V

    return-void
.end method

.method static synthetic e(Lcom/fortumo/android/FortumoActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/fortumo/android/FortumoActivity;->e()V

    return-void
.end method

.method static synthetic f(Lcom/fortumo/android/FortumoActivity;)I
    .locals 1

    iget v0, p0, Lcom/fortumo/android/FortumoActivity;->i:I

    return v0
.end method

.method private f()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    invoke-virtual {v0, v2}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/ds;)V

    iput-object v2, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    invoke-virtual {v0}, Lcom/fortumo/android/FortumoService;->a()Lcom/fortumo/android/dm;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    invoke-virtual {v0}, Lcom/fortumo/android/FortumoService;->a()Lcom/fortumo/android/dm;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    invoke-virtual {v0, v2}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/dm;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    invoke-virtual {v0}, Lcom/fortumo/android/FortumoService;->stopSelf()V

    iput-object v2, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    :cond_1
    return-void
.end method

.method static synthetic g(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->g:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic h(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->e:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic i(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->f:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic j(Lcom/fortumo/android/FortumoActivity;)V
    .locals 6

    new-instance v0, Lcom/fortumo/android/dg;

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-direct {v0, v1}, Lcom/fortumo/android/dg;-><init>(Lcom/fortumo/android/cy;)V

    iget v1, p0, Lcom/fortumo/android/FortumoActivity;->m:I

    invoke-virtual {v0, v1}, Lcom/fortumo/android/dg;->a(I)Lcom/fortumo/android/dg;

    invoke-static {p0}, Lcom/fortumo/android/eu;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/dg;->a(Ljava/lang/String;)Lcom/fortumo/android/dg;

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->g:Ljava/lang/String;

    iget v2, p0, Lcom/fortumo/android/FortumoActivity;->i:I

    invoke-virtual {v0, v1, v2}, Lcom/fortumo/android/dg;->a(Ljava/lang/String;I)Lcom/fortumo/android/dg;

    invoke-virtual {v0}, Lcom/fortumo/android/dg;->a()Lcom/fortumo/android/df;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoService;->b(Lcom/fortumo/android/df;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    invoke-virtual {v0}, Lcom/fortumo/android/df;->k()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/fortumo/android/eu;->c(Landroid/content/Context;)Lcom/fortumo/android/ew;

    move-result-object v1

    iget v2, v1, Lcom/fortumo/android/ew;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iget v1, v1, Lcom/fortumo/android/ew;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v3}, Lcom/fortumo/android/cy;->b()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    const-string v5, "Double opt-in"

    invoke-virtual {v4, v5, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "mcc"

    invoke-virtual {v4, v0, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "mnc"

    invoke-virtual {v4, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v0, "service id"

    invoke-virtual {v4, v0, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Payment accepted"

    invoke-static {v0, v4}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static synthetic k(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/df;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    return-object v0
.end method

.method static synthetic l(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cg;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    return-object v0
.end method

.method static synthetic m(Lcom/fortumo/android/FortumoActivity;)Landroid/app/Dialog;
    .locals 1

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/fortumo/android/FortumoActivity;->a(I)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method static synthetic n(Lcom/fortumo/android/FortumoActivity;)V
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lcom/fortumo/android/FortumoActivity;->x:Z

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->n:Lcom/fortumo/android/FortumoService;

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoService;->c(Lcom/fortumo/android/df;)V

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0, v1}, Lcom/fortumo/android/FortumoActivity;->a(Z)V

    goto :goto_0
.end method

.method static synthetic o(Lcom/fortumo/android/FortumoActivity;)[Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->l:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic p(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->r:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic q(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->p:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic r(Lcom/fortumo/android/FortumoActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/fortumo/android/FortumoActivity;->u:Z

    return v0
.end method

.method static synthetic s(Lcom/fortumo/android/FortumoActivity;)I
    .locals 1

    iget v0, p0, Lcom/fortumo/android/FortumoActivity;->m:I

    return v0
.end method

.method static synthetic t(Lcom/fortumo/android/FortumoActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/fortumo/android/FortumoActivity;->f()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/fortumo/android/cg;)V
    .locals 1

    iput-object p1, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    return-void
.end method

.method public final a(Lcom/fortumo/android/cy;)V
    .locals 7

    const/4 v6, 0x1

    const/4 v1, 0x0

    iput-object p1, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    iput-boolean v1, p0, Lcom/fortumo/android/FortumoActivity;->o:Z

    iget-wide v2, p0, Lcom/fortumo/android/FortumoActivity;->j:D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v2, v4

    if-eqz v0, :cond_0

    const-string v0, "Set credits multiplier to %.2f"

    new-array v2, v6, [Ljava/lang/Object;

    iget-wide v3, p0, Lcom/fortumo/android/FortumoActivity;->j:D

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/String;)I

    move v0, v1

    :goto_0
    invoke-virtual {p1}, Lcom/fortumo/android/cy;->j()I

    move-result v2

    if-ge v0, v2, :cond_0

    invoke-virtual {p1, v0}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v2

    iget-wide v3, p0, Lcom/fortumo/android/FortumoActivity;->j:D

    invoke-virtual {v2, v3, v4}, Lcom/fortumo/android/do;->a(D)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/fortumo/android/FortumoService;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "com.fortumo.android.extra.SERVICE"

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->p()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->j()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/FortumoActivity;->m:I

    :cond_1
    invoke-virtual {p0, v1}, Lcom/fortumo/android/FortumoActivity;->removeDialog(I)V

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/fortumo/android/FortumoActivity;->i:I

    if-ne v0, v6, :cond_3

    const-string v0, "Could not make payment since non-consumable payments are not supported for services with virtual credit sales"

    invoke-static {v0}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/df;)V

    :cond_2
    :goto_1
    return-void

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Price count: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->j()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->j()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {p0, v6}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    const-string v0, "Payment dialog displayed"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "localInfo: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "localLegal: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->i()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "engInfo: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "engLegal: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Lcom/fortumo/android/cy;->q()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    goto/16 :goto_1
.end method

.method public final a(Lcom/fortumo/android/df;)V
    .locals 1

    new-instance v0, Lcom/fortumo/android/bd;

    invoke-direct {v0, p0, p1}, Lcom/fortumo/android/bd;-><init>(Lcom/fortumo/android/FortumoActivity;Lcom/fortumo/android/df;)V

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final a(Ljava/io/IOException;)V
    .locals 5

    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/fortumo/android/FortumoActivity;->o:Z

    invoke-virtual {p0, v4}, Lcom/fortumo/android/FortumoActivity;->removeDialog(I)V

    new-instance v1, Ljava/util/Hashtable;

    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    instance-of v0, p1, Lcom/fortumo/android/ed;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/fortumo/android/ed;

    invoke-virtual {p1}, Lcom/fortumo/android/ed;->c()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    const-string v0, "Fetching failed (generic)"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v0, "fetching_fail_generic"

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string v2, "Reason"

    invoke-virtual {p1}, Lcom/fortumo/android/ed;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Service fetch failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Lcom/fortumo/android/ed;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/fortumo/android/eo;->a(Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const-string/jumbo v0, "service id"

    iget-object v2, p0, Lcom/fortumo/android/FortumoActivity;->e:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Fetching failed"

    invoke-static {v0, v1}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;Ljava/util/Map;)V

    invoke-direct {p0}, Lcom/fortumo/android/FortumoActivity;->e()V

    return-void

    :sswitch_0
    const-string v0, "Fetching failed (no data)"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v0, "fetching_fail_no_data"

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_1
    const-string v0, "Fetching failed (no SIM)"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v0, "fetching_fail_no_sim"

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_2
    const-string v0, "Fetching failed (no network)"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v0, "fetching_fail_no_network"

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_3
    const-string v0, "Fetching failed (airplane mode)"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v0, "fetching_fail_airplane_mode_enabled"

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_4
    const-string v0, "Fetching failed (unsupported country)"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v0, "fetching_fail_unsupported_country"

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_5
    const-string v0, "Fetching failed (cant detect MCC and MNC)"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v0, "fetching_fail_unknown_simop"

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :sswitch_6
    const-string v0, "Fetching failed (unsupported network)"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v0, "fetching_fail_unsupported_network"

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :sswitch_7
    const-string v0, "Fetching failed (disabled country)"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/fortumo/android/ed;->d()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_0
    const-string v0, "Reason"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IO error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Fetching failed (generic)"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v0, "fetching_fail_generic"

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Service fetch failed"

    invoke-static {v2, p1}, Lcom/fortumo/android/eo;->a(Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x49 -> :sswitch_2
        -0x48 -> :sswitch_3
        -0x47 -> :sswitch_1
        -0x9 -> :sswitch_7
        -0x7 -> :sswitch_5
        -0x2 -> :sswitch_0
        0x5 -> :sswitch_4
        0x6 -> :sswitch_4
        0x7 -> :sswitch_6
        0x1f -> :sswitch_4
        0x20 -> :sswitch_4
        0x33 -> :sswitch_4
        0x48 -> :sswitch_6
    .end sparse-switch
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 1

    iput-object p1, p0, Lcom/fortumo/android/FortumoActivity;->p:Ljava/lang/String;

    iput-object p2, p0, Lcom/fortumo/android/FortumoActivity;->q:Ljava/lang/String;

    iput-object p3, p0, Lcom/fortumo/android/FortumoActivity;->r:Ljava/lang/String;

    iput-object p4, p0, Lcom/fortumo/android/FortumoActivity;->s:Ljava/lang/String;

    iput-object p5, p0, Lcom/fortumo/android/FortumoActivity;->t:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/fortumo/android/FortumoActivity;->u:Z

    iput p7, p0, Lcom/fortumo/android/FortumoActivity;->v:I

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    return-void
.end method

.method public final a([Lcom/fortumo/android/cz;)V
    .locals 4

    const/16 v3, 0xd

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    array-length v0, p1

    if-eqz v0, :cond_1

    const-string v0, "Offers fetched"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0, p1}, Lcom/fortumo/android/cy;->a([Lcom/fortumo/android/cz;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->w:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->w:Landroid/app/Dialog;

    invoke-direct {p0, p1, v0}, Lcom/fortumo/android/FortumoActivity;->a([Lcom/fortumo/android/cz;Landroid/app/Dialog;)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0, v3}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->v()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->v()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_1
    invoke-virtual {p0, v3}, Lcom/fortumo/android/FortumoActivity;->dismissDialog(I)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/fortumo/android/FortumoActivity;->a(Z)V

    goto :goto_0

    :cond_2
    const-string v0, "getjar_fetch_fail"

    new-array v1, v2, [Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1
.end method

.method protected final a()Z
    .locals 2

    new-instance v0, Lcom/fortumo/android/dp;

    invoke-direct {v0}, Lcom/fortumo/android/dp;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/dp;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    invoke-virtual {v0, p0}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/ds;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->e:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->f:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {}, Lcom/fortumo/android/er;->a()Lcom/fortumo/android/er;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, v0, Lcom/fortumo/android/er;->a:Ljava/lang/String;

    iput-object v1, p0, Lcom/fortumo/android/FortumoActivity;->e:Ljava/lang/String;

    iget-object v0, v0, Lcom/fortumo/android/er;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->f:Ljava/lang/String;

    :cond_1
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_2
    const-string v0, "No valid serviceId/appsecret found in bundled res or intent extras"

    invoke-static {v0}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final b()V
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->j()I

    move-result v0

    if-le v0, v1, :cond_0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    invoke-virtual {p0, v1}, Lcom/fortumo/android/FortumoActivity;->dismissDialog(I)V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6

    const/4 v1, 0x1

    const/4 v2, 0x0

    const v0, 0x1030010

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/fortumo/android/eu;->g(Landroid/content/Context;)V

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "processing2"

    new-array v4, v2, [Ljava/lang/String;

    invoke-static {p0, v3, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    const-string v3, "processing3"

    new-array v4, v2, [Ljava/lang/String;

    invoke-static {p0, v3, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->l:[Ljava/lang/String;

    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->k:Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "com.fortumo.android.extra.PRODUCT_NAME"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->g:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "com.fortumo.android.extra.PRODUCT_TYPE"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/FortumoActivity;->i:I

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "com.fortumo.android.extra.PRODUCT_ID"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->h:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "com.fortumo.android.extra.CREDITS_MULT"

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v3, v4, v5}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide v3

    iput-wide v3, p0, Lcom/fortumo/android/FortumoActivity;->j:D

    if-eqz p1, :cond_1

    const-string v0, "com.fortumo.android.key.FETCHING"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/fortumo/android/FortumoActivity;->o:Z

    const-string v0, "com.fortumo.android.extra.SERVICE_ID"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->e:Ljava/lang/String;

    const-string v0, "com.fortumo.android.extra.APP_SECRET"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->f:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.SERVICE"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v3, Lcom/fortumo/android/cy;

    invoke-direct {v3, p0, v0}, Lcom/fortumo/android/cy;-><init>(Landroid/content/Context;Landroid/os/Bundle;)V

    iput-object v3, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    :cond_0
    const-string v0, "com.fortumo.android.key.CREDIT_PRICE_INDEX"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/FortumoActivity;->m:I

    const-string v0, "com.fortumo.android.key.INPUT_PARAM"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->p:Ljava/lang/String;

    const-string v0, "com.fortumo.android.key.INPUT_LABEL"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->q:Ljava/lang/String;

    const-string v0, "com.fortumo.android.key.INPUT_PATTERN"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->r:Ljava/lang/String;

    const-string v0, "com.fortumo.android.key.INPUT_ERRORLABEL"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->s:Ljava/lang/String;

    const-string v0, "com.fortumo.android.key.INPUT_DISPLAYERROR"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->t:Ljava/lang/String;

    const-string v0, "com.fortumo.android.key.INPUT_REMEMBER"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/fortumo/android/FortumoActivity;->u:Z

    const-string v0, "com.fortumo.android.key.INPUT_TYPE"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/FortumoActivity;->v:I

    const-string v0, "com.fortumo.android.bundle.DCB_DIALOG"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v3, Lcom/fortumo/android/cg;

    invoke-direct {v3, v0}, Lcom/fortumo/android/cg;-><init>(Landroid/os/Bundle;)V

    iput-object v3, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    :cond_1
    invoke-static {}, Lcom/fortumo/android/aa;->a()V

    invoke-static {}, Lcom/fortumo/android/aa;->b()V

    invoke-static {p0}, Lcom/fortumo/android/aa;->a(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v3, Lcom/fortumo/android/FortumoService;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v3, p0, Lcom/fortumo/android/FortumoActivity;->z:Landroid/content/ServiceConnection;

    const/4 v4, 0x1

    invoke-virtual {p0, v0, v3, v4}, Lcom/fortumo/android/FortumoActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    instance-of v3, v0, Lcom/fortumo/android/bm;

    if-eqz v3, :cond_6

    check-cast v0, Lcom/fortumo/android/bm;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "serviceFetcher null? "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0}, Lcom/fortumo/android/bm;->a(Lcom/fortumo/android/bm;)Lcom/fortumo/android/dp;

    move-result-object v3

    if-nez v3, :cond_4

    move v3, v1

    :goto_0
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "message null? "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/fortumo/android/bm;->b(Lcom/fortumo/android/bm;)Lcom/fortumo/android/df;

    move-result-object v4

    if-nez v4, :cond_5

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    invoke-static {v0}, Lcom/fortumo/android/bm;->a(Lcom/fortumo/android/bm;)Lcom/fortumo/android/dp;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-static {v0}, Lcom/fortumo/android/bm;->a(Lcom/fortumo/android/bm;)Lcom/fortumo/android/dp;

    move-result-object v1

    iput-object v1, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    invoke-virtual {v1, p0}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/ds;)V

    :cond_2
    invoke-static {v0}, Lcom/fortumo/android/bm;->b(Lcom/fortumo/android/bm;)Lcom/fortumo/android/df;

    move-result-object v1

    iput-object v1, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    invoke-static {v0}, Lcom/fortumo/android/bm;->c(Lcom/fortumo/android/bm;)[Lcom/fortumo/android/cz;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-static {v0}, Lcom/fortumo/android/bm;->c(Lcom/fortumo/android/bm;)[Lcom/fortumo/android/cz;

    move-result-object v1

    array-length v1, v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-static {v0}, Lcom/fortumo/android/bm;->c(Lcom/fortumo/android/bm;)[Lcom/fortumo/android/cz;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/fortumo/android/cy;->a([Lcom/fortumo/android/cz;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    :goto_2
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fortumo/android/ee;->a:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    return-void

    :cond_4
    move v3, v2

    goto :goto_0

    :cond_5
    move v1, v2

    goto :goto_1

    :cond_6
    const/4 v0, 0x0

    :try_start_1
    iput-boolean v0, p0, Lcom/fortumo/android/FortumoActivity;->o:Z

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.fortumo.android.extra.SERVICE_ID"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->e:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.fortumo.android.extra.APP_SECRET"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/FortumoActivity;->f:Ljava/lang/String;

    const-string v0, "Fetching started"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/df;)V

    goto :goto_2
.end method

.method public onCreateDialog(I)Landroid/app/Dialog;
    .locals 11

    const/4 v0, 0x0

    const/4 v10, -0x1

    const/4 v7, 0x1

    const/4 v8, -0x2

    const/4 v9, 0x0

    if-nez p1, :cond_2

    const-string v0, "piggybank"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v1, Lcom/fortumo/android/fj;

    invoke-direct {v1, p0}, Lcom/fortumo/android/fj;-><init>(Landroid/content/Context;)V

    :goto_0
    const-string v0, "loading"

    new-array v2, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v7}, Landroid/app/AlertDialog;->setCancelable(Z)V

    new-instance v0, Lcom/fortumo/android/af;

    invoke-direct {v0, p0}, Lcom/fortumo/android/af;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    :goto_1
    move-object v0, v1

    :cond_0
    if-eqz v0, :cond_1b

    sget-object v1, Lcom/fortumo/android/FortumoActivity;->y:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    :goto_2
    return-object v0

    :cond_1
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    move-object v0, v1

    check-cast v0, Landroid/app/ProgressDialog;

    invoke-virtual {v0, v7}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    goto :goto_0

    :cond_2
    if-ne p1, v7, :cond_4

    const-string v0, "piggybank"

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->B:Landroid/content/DialogInterface$OnClickListener;

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-static {p0, v0, v1, p0}, Lcom/fortumo/android/fb;->a(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Lcom/fortumo/android/cy;Lcom/fortumo/android/FortumoActivity;)Landroid/app/Dialog;

    move-result-object v0

    :goto_3
    new-instance v1, Lcom/fortumo/android/ao;

    invoke-direct {v1, p0}, Lcom/fortumo/android/ao;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    move-object v1, v0

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->B:Landroid/content/DialogInterface$OnClickListener;

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-static {p0, v0, v1, p0}, Lcom/fortumo/android/ez;->a(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Lcom/fortumo/android/cy;Lcom/fortumo/android/FortumoActivity;)Landroid/app/Dialog;

    move-result-object v0

    goto :goto_3

    :cond_4
    const/4 v1, 0x2

    if-ne p1, v1, :cond_6

    const-string v0, "piggybank"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v1, Lcom/fortumo/android/fj;

    invoke-direct {v1, p0}, Lcom/fortumo/android/fj;-><init>(Landroid/content/Context;)V

    :goto_4
    const-string v0, "processing1"

    new-array v2, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v7}, Landroid/app/AlertDialog;->setCancelable(Z)V

    new-instance v0, Lcom/fortumo/android/ag;

    invoke-direct {v0, p0}, Lcom/fortumo/android/ag;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-direct {p0, v1, v9}, Lcom/fortumo/android/FortumoActivity;->a(Landroid/app/AlertDialog;I)V

    goto :goto_1

    :cond_5
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    move-object v0, v1

    check-cast v0, Landroid/app/ProgressDialog;

    invoke-virtual {v0, v7}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    goto :goto_4

    :cond_6
    const/4 v1, 0x3

    if-ne p1, v1, :cond_a

    const-string v0, "piggybank"

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    new-instance v1, Lcom/fortumo/android/fe;

    invoke-direct {v1, p0}, Lcom/fortumo/android/fe;-><init>(Landroid/content/Context;)V

    move-object v0, v1

    check-cast v0, Lcom/fortumo/android/fe;

    invoke-virtual {v0}, Lcom/fortumo/android/fe;->b()Landroid/app/AlertDialog$Builder;

    move-object v6, v1

    :goto_5
    const-string v0, "ok"

    new-array v1, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/fortumo/android/as;

    invoke-direct {v1, p0}, Lcom/fortumo/android/as;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v6, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string/jumbo v0, "terms_and_conditions"

    new-array v1, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/fortumo/android/at;

    invoke-direct {v1, p0}, Lcom/fortumo/android/at;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v6, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lcom/fortumo/android/au;

    invoke-direct {v0, p0}, Lcom/fortumo/android/au;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v6, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->g()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v2}, Lcom/fortumo/android/cy;->f()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1d

    if-eqz v0, :cond_7

    const-string v2, "en"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    :cond_7
    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->f()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :goto_6
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v9}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    if-eqz v2, :cond_8

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x1060001

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    const-string v1, ""

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<font color=\"rgb("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")\">"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "</font>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "text/html"

    const-string v4, "UTF-8"

    const-string v5, ""

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    invoke-virtual {v6, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    goto/16 :goto_1

    :cond_9
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    move-object v6, v1

    goto/16 :goto_5

    :cond_a
    const/4 v1, 0x4

    if-ne p1, v1, :cond_b

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/fortumo/android/FortumoActivity;->a(I)Landroid/app/Dialog;

    move-result-object v1

    goto/16 :goto_1

    :cond_b
    const/4 v1, 0x5

    if-ne p1, v1, :cond_c

    invoke-direct {p0}, Lcom/fortumo/android/FortumoActivity;->d()Landroid/app/Dialog;

    move-result-object v1

    goto/16 :goto_1

    :cond_c
    const/4 v1, 0x6

    if-ne p1, v1, :cond_f

    const-string v0, "piggybank"

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lcom/fortumo/android/fe;

    invoke-direct {v0, p0}, Lcom/fortumo/android/fe;-><init>(Landroid/content/Context;)V

    move-object v6, v0

    :goto_7
    const-string/jumbo v0, "yes"

    new-array v1, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->A:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v0, "no"

    new-array v1, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->A:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lcom/fortumo/android/ai;

    invoke-direct {v0, p0}, Lcom/fortumo/android/ai;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v6, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->B()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->o()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :goto_8
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v9}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    if-eqz v2, :cond_d

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x1060001

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    const-string v1, ""

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<font color=\"rgb("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")\">"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "</font>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "text/html"

    const-string v4, "UTF-8"

    const-string v5, ""

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    new-instance v1, Lcom/fortumo/android/aj;

    invoke-direct {v1, p0}, Lcom/fortumo/android/aj;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    invoke-virtual {v6, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    goto/16 :goto_1

    :cond_e
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    move-object v6, v0

    goto/16 :goto_7

    :cond_f
    const/4 v1, 0x7

    if-ne p1, v1, :cond_12

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    if-eqz v1, :cond_10

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->z()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->y()Ljava/lang/String;

    move-result-object v0

    :cond_10
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v0, "payment_pending"

    new-array v1, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_11
    invoke-direct {p0, v0}, Lcom/fortumo/android/FortumoActivity;->a(Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v1

    goto/16 :goto_1

    :cond_12
    const/16 v1, 0x8

    if-ne p1, v1, :cond_13

    const-string v0, "payment_failed"

    new-array v1, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/fortumo/android/FortumoActivity;->a(Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v1

    goto/16 :goto_1

    :cond_13
    const/16 v1, 0xa

    if-ne p1, v1, :cond_15

    const-string v0, "piggybank"

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    new-instance v1, Lcom/fortumo/android/fe;

    invoke-direct {v1, p0}, Lcom/fortumo/android/fe;-><init>(Landroid/content/Context;)V

    move-object v0, v1

    check-cast v0, Lcom/fortumo/android/fe;

    invoke-virtual {v0}, Lcom/fortumo/android/fe;->a()Landroid/app/AlertDialog$Builder;

    :goto_9
    new-instance v0, Lcom/fortumo/android/az;

    invoke-direct {v0, p0}, Lcom/fortumo/android/az;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x2b

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setId(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x2

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {p0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v9, v9, v9, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x2a

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setId(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v4, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v0, "ok"

    new-array v2, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/fortumo/android/ba;

    invoke-direct {v2, p0, v3}, Lcom/fortumo/android/ba;-><init>(Lcom/fortumo/android/FortumoActivity;Landroid/widget/EditText;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    goto/16 :goto_1

    :cond_14
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    goto :goto_9

    :cond_15
    const/16 v1, 0xb

    if-ne p1, v1, :cond_17

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->s:Ljava/lang/String;

    const-string v0, "piggybank"

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    new-instance v0, Lcom/fortumo/android/fe;

    invoke-direct {v0, p0}, Lcom/fortumo/android/fe;-><init>(Landroid/content/Context;)V

    :goto_a
    const-string v2, "ok"

    new-array v3, v9, [Ljava/lang/String;

    invoke-static {p0, v2, v3}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/fortumo/android/am;

    invoke-direct {v3, p0}, Lcom/fortumo/android/am;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v1, Lcom/fortumo/android/an;

    invoke-direct {v1, p0}, Lcom/fortumo/android/an;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    goto/16 :goto_1

    :cond_16
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    goto :goto_a

    :cond_17
    const/16 v1, 0xd

    if-ne p1, v1, :cond_19

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v7}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p0, v0}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;F)I

    move-result v2

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x28

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setId(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->w()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Landroid/widget/ListView;

    invoke-direct {v5, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x2c

    invoke-virtual {v5, v0}, Landroid/widget/ListView;->setId(I)V

    const-string v0, "getjar_title"

    new-array v6, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v6, v7, [Ljava/lang/Object;

    aput-object v4, v6, v9

    invoke-static {v0, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v6, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v6}, Lcom/fortumo/android/cy;->u()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_18

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->u()Ljava/lang/String;

    move-result-object v0

    :cond_18
    new-instance v6, Lcom/fortumo/android/da;

    invoke-direct {v6, p0, v4, v0}, Lcom/fortumo/android/da;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v6}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x11

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v4, 0x29

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setId(I)V

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/ProgressBar;

    invoke-direct {v6, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "Loading... "

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41900000    # 18.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v7, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x11

    invoke-direct {v2, v10, v10, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v10, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0x3e8

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v0, "cancel"

    new-array v2, v9, [Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/fortumo/android/bh;

    invoke-direct {v2, p0}, Lcom/fortumo/android/bh;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lcom/fortumo/android/bi;

    invoke-direct {v0, p0}, Lcom/fortumo/android/bi;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/fortumo/android/FortumoActivity;->w:Landroid/app/Dialog;

    goto/16 :goto_1

    :cond_19
    const/16 v1, 0xc

    if-ne p1, v1, :cond_0

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    if-eqz v1, :cond_1a

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    invoke-virtual {v0, p0}, Lcom/fortumo/android/cg;->a(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v1

    goto/16 :goto_1

    :cond_1a
    move-object v1, v0

    goto/16 :goto_1

    :cond_1b
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object v0

    goto/16 :goto_2

    :cond_1c
    move-object v2, v0

    goto/16 :goto_8

    :cond_1d
    move-object v2, v0

    goto/16 :goto_6
.end method

.method protected onDestroy()V
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/fortumo/android/FortumoActivity;->f()V

    invoke-static {p0}, Lcom/fortumo/android/aa;->b(Landroid/content/Context;)V

    :cond_0
    new-instance v0, Lcom/fortumo/android/dn;

    invoke-direct {v0, p0}, Lcom/fortumo/android/dn;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/fortumo/android/dn;->h()V

    invoke-virtual {v0}, Lcom/fortumo/android/dn;->a()I

    move-result v0

    if-lez v0, :cond_1

    invoke-static {p0}, Lcom/fortumo/android/StatusUpdateService;->a(Landroid/content/Context;)V

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->z:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->unbindService(Landroid/content/ServiceConnection;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/ds;)V

    iget-boolean v0, p0, Lcom/fortumo/android/FortumoActivity;->o:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/fortumo/android/FortumoActivity;->removeDialog(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    sget-object v0, Lcom/fortumo/android/FortumoActivity;->y:Landroid/content/DialogInterface$OnKeyListener;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1, p2}, Landroid/content/DialogInterface$OnKeyListener;->onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onPrepareDialog(ILandroid/app/Dialog;)V
    .locals 11

    const/16 v4, 0x8

    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    if-ne p1, v8, :cond_8

    const-string v0, "piggybank"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.fortumo.android.extra.DISPLAY_STRING"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    iget v3, p0, Lcom/fortumo/android/FortumoActivity;->m:I

    invoke-virtual {p2, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v1, :cond_1

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    invoke-virtual {p2, v9}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/do;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v5

    invoke-virtual {v5}, Lcom/fortumo/android/do;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2, v7}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v5

    invoke-virtual {v5}, Lcom/fortumo/android/do;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v2, v7}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v5

    invoke-virtual {v5}, Lcom/fortumo/android/do;->d()Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, "pay"

    new-array v6, v7, [Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v1, v5, v7

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "phone_bill"

    new-array v5, v7, [Ljava/lang/String;

    invoke-static {v1, v4, v5}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Lcom/fortumo/android/cy;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/do;->s()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    :goto_3
    return-void

    :cond_1
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_0

    :cond_2
    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/do;->e()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    const-string v5, "pay_vat"

    new-array v6, v7, [Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v9, [Ljava/lang/Object;

    aput-object v1, v5, v7

    invoke-virtual {v2}, Lcom/fortumo/android/cy;->n()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v8

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.fortumo.android.extra.DISPLAY_STRING"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    iget v3, p0, Lcom/fortumo/android/FortumoActivity;->m:I

    invoke-virtual {p2, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v1, :cond_5

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_4
    invoke-virtual {p2, v9}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/do;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v5

    invoke-virtual {v5}, Lcom/fortumo/android/do;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2, v7}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v5

    invoke-virtual {v5}, Lcom/fortumo/android/do;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_5
    invoke-virtual {v2, v7}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v5

    invoke-virtual {v5}, Lcom/fortumo/android/do;->d()Z

    move-result v5

    if-eqz v5, :cond_7

    const-string v5, "pay"

    new-array v6, v7, [Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v1, v5, v7

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_6
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "phone_bill"

    new-array v5, v7, [Ljava/lang/String;

    invoke-static {v1, v4, v5}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Lcom/fortumo/android/cy;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/do;->s()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_3

    :cond_5
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_4

    :cond_6
    invoke-virtual {v2, v3}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/do;->e()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_7
    const-string v5, "pay_vat"

    new-array v6, v7, [Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v9, [Ljava/lang/Object;

    aput-object v1, v5, v7

    invoke-virtual {v2}, Lcom/fortumo/android/cy;->n()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v8

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_8
    const/16 v0, 0xa

    if-ne p1, v0, :cond_f

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->p:Ljava/lang/String;

    iget-object v2, p0, Lcom/fortumo/android/FortumoActivity;->q:Ljava/lang/String;

    iget-object v3, p0, Lcom/fortumo/android/FortumoActivity;->t:Ljava/lang/String;

    iget-boolean v4, p0, Lcom/fortumo/android/FortumoActivity;->u:Z

    iget v5, p0, Lcom/fortumo/android/FortumoActivity;->v:I

    const/16 v0, 0x2b

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_c

    if-eqz v0, :cond_9

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_9
    :goto_7
    const/16 v0, 0x2a

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    if-eqz v4, :cond_d

    const-string v2, "msisdn"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_d

    const-string v1, "Fortumo"

    invoke-virtual {p0, v1, v7}, Lcom/fortumo/android/FortumoActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/fortumo/android/eu;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lcom/fortumo/android/eu;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "com.fortumo.android.preference.SUBSCRIBER_ID"

    const/4 v6, 0x0

    invoke-interface {v2, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a

    const-string v1, "com.fortumo.android.preference.PHONE_NUMBER"

    invoke-static {p0}, Lcom/fortumo/android/eu;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_a
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_b
    :goto_8
    if-nez v0, :cond_e

    const-string/jumbo v0, "setEditTextInputType() - EditText was null"

    invoke-static {v0}, Lcom/fortumo/android/eo;->c(Ljava/lang/String;)I

    goto/16 :goto_3

    :cond_c
    if-eqz v0, :cond_9

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    :cond_d
    if-eqz v4, :cond_b

    const-string v2, "Fortumo"

    invoke-virtual {p0, v2, v7}, Lcom/fortumo/android/FortumoActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "com.fortumo.android.preferences"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    :cond_e
    packed-switch v5, :pswitch_data_0

    :pswitch_0
    invoke-virtual {v0, v8}, Landroid/widget/EditText;->setInputType(I)V

    goto/16 :goto_3

    :pswitch_1
    invoke-virtual {v0, v8}, Landroid/widget/EditText;->setInputType(I)V

    goto/16 :goto_3

    :pswitch_2
    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setInputType(I)V

    goto/16 :goto_3

    :pswitch_3
    invoke-virtual {v0, v10}, Landroid/widget/EditText;->setInputType(I)V

    goto/16 :goto_3

    :pswitch_4
    const/16 v1, 0x21

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    goto/16 :goto_3

    :pswitch_5
    const/16 v1, 0x2061

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    goto/16 :goto_3

    :pswitch_6
    const/16 v1, 0x71

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    goto/16 :goto_3

    :pswitch_7
    const/16 v1, 0x81

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    goto/16 :goto_3

    :pswitch_8
    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setInputType(I)V

    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    goto/16 :goto_3

    :cond_f
    const/16 v0, 0xd

    if-ne p1, v0, :cond_10

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->s()[Lcom/fortumo/android/cz;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/fortumo/android/FortumoActivity;->a([Lcom/fortumo/android/cz;Landroid/app/Dialog;)V

    iput-object p2, p0, Lcom/fortumo/android/FortumoActivity;->w:Landroid/app/Dialog;

    goto/16 :goto_3

    :cond_10
    const/16 v0, 0xc

    if-ne p1, v0, :cond_11

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    invoke-virtual {v0, p0, p2}, Lcom/fortumo/android/cg;->a(Landroid/content/Context;Landroid/app/Dialog;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    new-instance v1, Lcom/fortumo/android/bj;

    invoke-direct {v1, p0}, Lcom/fortumo/android/bj;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v1}, Lcom/fortumo/android/cg;->a(Landroid/content/DialogInterface$OnClickListener;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    new-instance v1, Lcom/fortumo/android/bk;

    invoke-direct {v1, p0}, Lcom/fortumo/android/bk;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v1}, Lcom/fortumo/android/cg;->a(Landroid/content/DialogInterface$OnCancelListener;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    new-instance v1, Lcom/fortumo/android/bl;

    invoke-direct {v1, p0}, Lcom/fortumo/android/bl;-><init>(Lcom/fortumo/android/FortumoActivity;)V

    invoke-virtual {v0, v1}, Lcom/fortumo/android/cg;->a(Lcom/fortumo/android/cl;)V

    goto/16 :goto_3

    :cond_11
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onPrepareDialog(ILandroid/app/Dialog;)V

    goto/16 :goto_3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_8
    .end packed-switch
.end method

.method protected onRestart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public onRetainNonConfigurationInstance()Ljava/lang/Object;
    .locals 4

    new-instance v1, Lcom/fortumo/android/bm;

    iget-object v2, p0, Lcom/fortumo/android/FortumoActivity;->b:Lcom/fortumo/android/dp;

    iget-object v3, p0, Lcom/fortumo/android/FortumoActivity;->c:Lcom/fortumo/android/df;

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->s()[Lcom/fortumo/android/cz;

    move-result-object v0

    :goto_0
    invoke-direct {v1, v2, v3, v0}, Lcom/fortumo/android/bm;-><init>(Lcom/fortumo/android/dp;Lcom/fortumo/android/df;[Lcom/fortumo/android/cz;)V

    return-object v1

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "com.fortumo.android.key.FETCHING"

    iget-boolean v1, p0, Lcom/fortumo/android/FortumoActivity;->o:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "com.fortumo.android.extra.SERVICE_ID"

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->e:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.extra.APP_SECRET"

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->f:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    if-eqz v0, :cond_0

    const-string v0, "com.fortumo.android.bundle.SERVICE"

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->d:Lcom/fortumo/android/cy;

    invoke-virtual {v1}, Lcom/fortumo/android/cy;->p()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const-string v0, "com.fortumo.android.key.CREDIT_PRICE_INDEX"

    iget v1, p0, Lcom/fortumo/android/FortumoActivity;->m:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "com.fortumo.android.key.INPUT_PARAM"

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->p:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.key.INPUT_LABEL"

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->q:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.key.INPUT_PATTERN"

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->r:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.key.INPUT_ERRORLABEL"

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->s:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.key.INPUT_DISPLAYERROR"

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->t:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.key.INPUT_REMEMBER"

    iget-boolean v1, p0, Lcom/fortumo/android/FortumoActivity;->u:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "com.fortumo.android.key.INPUT_TYPE"

    iget v1, p0, Lcom/fortumo/android/FortumoActivity;->v:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    if-eqz v0, :cond_1

    const-string v0, "com.fortumo.android.bundle.DCB_DIALOG"

    iget-object v1, p0, Lcom/fortumo/android/FortumoActivity;->a:Lcom/fortumo/android/cg;

    invoke-virtual {v1}, Lcom/fortumo/android/cg;->a()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_1
    return-void
.end method

.method public onSearchRequested()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
