.class final Lcom/flurry/android/ap;
.super Lcom/flurry/android/r;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Landroid/media/MediaPlayer$OnPreparedListener;
.implements Lcom/flurry/android/ao;


# instance fields
.field private A:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final e:Ljava/lang/String;

.field private f:Landroid/app/ProgressDialog;

.field private g:Lcom/flurry/android/az;

.field private h:Landroid/webkit/WebView;

.field private i:Landroid/webkit/WebChromeClient;

.field private j:Landroid/view/View;

.field private k:I

.field private l:Landroid/webkit/WebChromeClient$CustomViewCallback;

.field private m:Landroid/app/Dialog;

.field private n:Landroid/widget/FrameLayout;

.field private o:Landroid/app/Dialog;

.field private p:Landroid/widget/FrameLayout;

.field private q:Landroid/app/AlertDialog;

.field private r:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/AdFrame;",
            ">;"
        }
    .end annotation
.end field

.field private s:Z

.field private t:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/flurry/android/AdUnit;",
            ">;"
        }
    .end annotation
.end field

.field private u:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/flurry/android/bl;",
            ">;"
        }
    .end annotation
.end field

.field private v:Landroid/content/Context;

.field private w:Landroid/app/Activity;

.field private x:Lcom/flurry/android/bo;

.field private y:Lcom/flurry/android/aa;

.field private z:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/flurry/android/bo;Lcom/flurry/android/bl;Lcom/flurry/android/AdUnit;I)V
    .locals 3

    const/4 v1, 0x0

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/android/r;-><init>(Landroid/content/Context;Lcom/flurry/android/bo;Lcom/flurry/android/bl;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/android/ap;->e:Ljava/lang/String;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/flurry/android/ap;->z:Ljava/lang/String;

    iput-object p1, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    instance-of v2, p1, Landroid/app/Activity;

    if-eqz v2, :cond_0

    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Lcom/flurry/android/ap;->w:Landroid/app/Activity;

    :cond_0
    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->setClickable(Z)V

    iput-object p4, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iput p5, p0, Lcom/flurry/android/ap;->d:I

    iput-object p3, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iget-object v2, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v2}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/flurry/android/ap;->r:Ljava/util/List;

    iget-object v2, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v2}, Lcom/flurry/android/AdUnit;->d()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v0, :cond_3

    :goto_0
    iput-boolean v0, p0, Lcom/flurry/android/ap;->s:Z

    iget-boolean v0, p0, Lcom/flurry/android/ap;->s:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/ap;->u:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/ap;->t:Ljava/util/Map;

    iget-object v0, p0, Lcom/flurry/android/ap;->u:Ljava/util/Map;

    invoke-virtual {p3}, Lcom/flurry/android/bl;->b()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/flurry/android/ap;->t:Ljava/util/Map;

    invoke-virtual {p4}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->f()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iput-object p2, p0, Lcom/flurry/android/ap;->x:Lcom/flurry/android/bo;

    iget-object v0, p0, Lcom/flurry/android/ap;->x:Lcom/flurry/android/bo;

    iget-object v0, v0, Lcom/flurry/android/bo;->c:Lcom/flurry/android/aa;

    iput-object v0, p0, Lcom/flurry/android/ap;->y:Lcom/flurry/android/aa;

    iget-object v0, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iput-object v0, p0, Lcom/flurry/android/r;->c:Lcom/flurry/android/AdUnit;

    iget-object v0, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iput-object v0, p0, Lcom/flurry/android/r;->b:Lcom/flurry/android/bl;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/flurry/android/ap;->A:Ljava/util/List;

    :cond_2
    return-void

    :cond_3
    move v0, v1

    goto :goto_0
.end method

.method static synthetic a(Lcom/flurry/android/ap;I)I
    .locals 0

    iput p1, p0, Lcom/flurry/android/ap;->k:I

    return p1
.end method

.method static synthetic a(Lcom/flurry/android/ap;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/ap;->m:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic a(Lcom/flurry/android/ap;Landroid/view/View;)Landroid/view/View;
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/ap;->j:Landroid/view/View;

    return-object p1
.end method

.method static synthetic a(Lcom/flurry/android/ap;Landroid/webkit/WebChromeClient$CustomViewCallback;)Landroid/webkit/WebChromeClient$CustomViewCallback;
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/ap;->l:Landroid/webkit/WebChromeClient$CustomViewCallback;

    return-object p1
.end method

.method static synthetic a(Lcom/flurry/android/ap;Landroid/widget/FrameLayout;)Landroid/widget/FrameLayout;
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/ap;->n:Landroid/widget/FrameLayout;

    return-object p1
.end method

.method static synthetic a(Lcom/flurry/android/ap;Ljava/lang/String;)Lcom/flurry/android/AdUnit;
    .locals 1

    invoke-direct {p0, p1}, Lcom/flurry/android/ap;->b(Ljava/lang/String;)Lcom/flurry/android/AdUnit;

    move-result-object v0

    return-object v0
.end method

.method private a(Ljava/lang/String;)Lcom/flurry/android/bl;
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/ap;->u:Ljava/util/Map;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/ap;->u:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/bl;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/ap;->x:Lcom/flurry/android/bo;

    invoke-static {v0, p1}, Lcom/flurry/android/ac;->a(Lcom/flurry/android/bo;Ljava/lang/String;)Lcom/flurry/android/bl;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/ap;->u:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method private static a(Ljava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/AdUnit;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\'{\"adComponents\":["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdUnit;

    invoke-virtual {v0}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->c()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/flurry/android/ac;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const-string v0, "]}\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private a(II)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/AdUnit;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/android/ap;->y:Lcom/flurry/android/aa;

    iget-object v1, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v1}, Lcom/flurry/android/AdUnit;->a()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lcom/flurry/android/aa;->a(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdUnit;

    invoke-virtual {v0}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v4, p0, Lcom/flurry/android/ap;->t:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v1

    const/4 v5, 0x0

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flurry/android/AdFrame;

    invoke-virtual {v1}, Lcom/flurry/android/AdFrame;->f()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method static synthetic a(Lcom/flurry/android/ap;)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->r:Ljava/util/List;

    return-object v0
.end method

.method static synthetic b(Lcom/flurry/android/ap;)Landroid/webkit/WebView;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    return-object v0
.end method

.method private b(Ljava/lang/String;)Lcom/flurry/android/AdUnit;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->t:Ljava/util/Map;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/ap;->t:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdUnit;

    goto :goto_0
.end method

.method static synthetic b(Lcom/flurry/android/ap;Ljava/lang/String;)Lcom/flurry/android/bl;
    .locals 1

    invoke-direct {p0, p1}, Lcom/flurry/android/ap;->a(Ljava/lang/String;)Lcom/flurry/android/bl;

    move-result-object v0

    return-object v0
.end method

.method static synthetic c(Lcom/flurry/android/ap;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/android/ap;->s:Z

    return v0
.end method

.method static synthetic d(Lcom/flurry/android/ap;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->e:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic e(Lcom/flurry/android/ap;)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->A:Ljava/util/List;

    return-object v0
.end method

.method private e()V
    .locals 7

    invoke-virtual {p0}, Lcom/flurry/android/ap;->d()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "takeover"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    const-string v1, "adClosed"

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iget-object v4, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iget v5, p0, Lcom/flurry/android/ap;->d:I

    const/4 v6, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/ap;->a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "caught class cast exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/ap;->x:Lcom/flurry/android/bo;

    iget-object v1, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v1}, Lcom/flurry/android/AdUnit;->a()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/bo;->b(Ljava/lang/String;)V

    goto :goto_0
.end method

.method static synthetic f(Lcom/flurry/android/ap;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    return-object v0
.end method

.method private f()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/ap;->r:Ljava/util/List;

    iget v1, p0, Lcom/flurry/android/ap;->d:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->b()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic g(Lcom/flurry/android/ap;)Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->w:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic h(Lcom/flurry/android/ap;)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->j:Landroid/view/View;

    return-object v0
.end method

.method static synthetic i(Lcom/flurry/android/ap;)Landroid/webkit/WebChromeClient;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->i:Landroid/webkit/WebChromeClient;

    return-object v0
.end method

.method static synthetic j(Lcom/flurry/android/ap;)Landroid/widget/FrameLayout;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->n:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic k(Lcom/flurry/android/ap;)Landroid/app/Dialog;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->m:Landroid/app/Dialog;

    return-object v0
.end method

.method static synthetic l(Lcom/flurry/android/ap;)Landroid/app/Dialog;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    return-object v0
.end method

.method static synthetic m(Lcom/flurry/android/ap;)Landroid/webkit/WebChromeClient$CustomViewCallback;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->l:Landroid/webkit/WebChromeClient$CustomViewCallback;

    return-object v0
.end method

.method static synthetic n(Lcom/flurry/android/ap;)I
    .locals 1

    iget v0, p0, Lcom/flurry/android/ap;->k:I

    return v0
.end method

.method static synthetic o(Lcom/flurry/android/ap;)Lcom/flurry/android/az;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    return-object v0
.end method


# virtual methods
.method public final a(Lcom/flurry/android/y;Lcom/flurry/android/bo;I)V
    .locals 8

    iget-object v0, p1, Lcom/flurry/android/y;->a:Ljava/lang/String;

    iget-object v3, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v2, p1, Lcom/flurry/android/y;->b:Ljava/util/Map;

    const/16 v1, 0xa

    if-le p3, v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Maximum depth for event/action loop exceeded when performing action:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",triggered by:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v3, Lcom/flurry/android/bj;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :cond_0
    :goto_0
    return-void

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "performAction(action="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ",params="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p1, Lcom/flurry/android/y;->b:Ljava/util/Map;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ",triggering event="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, v3, Lcom/flurry/android/bj;->a:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ")"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const-string v1, "nextAdUnit"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :try_start_0
    invoke-virtual {p0}, Lcom/flurry/android/ap;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/x;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    :try_start_1
    iget-object v1, p1, Lcom/flurry/android/y;->b:Ljava/util/Map;

    const-string v3, "delay"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_1

    move-result v1

    :goto_1
    mul-int/lit16 v1, v1, 0x3e8

    :try_start_2
    invoke-virtual {v0, v1}, Lcom/flurry/android/x;->a(I)V

    iget-object v1, p0, Lcom/flurry/android/ap;->a:Lcom/flurry/android/bo;

    iget-object v1, v1, Lcom/flurry/android/bo;->d:Lcom/flurry/android/bn;

    invoke-virtual {v1, v0}, Lcom/flurry/android/bn;->a(Lcom/flurry/android/x;)V
    :try_end_2
    .catch Ljava/lang/ClassCastException; {:try_start_2 .. :try_end_2} :catch_1

    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/flurry/android/ap;->A:Ljava/util/List;

    iget-object v1, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v1, v1, Lcom/flurry/android/bj;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "javascript:flurryadapter.callComplete(\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v2, v2, Lcom/flurry/android/bj;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\');"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->A:Ljava/util/List;

    iget-object v1, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v1, v1, Lcom/flurry/android/bj;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :catch_0
    move-exception v1

    move v1, v2

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/ClassCastException;->toString()Ljava/lang/String;

    invoke-direct {p0}, Lcom/flurry/android/ap;->e()V

    goto :goto_2

    :cond_3
    const-string v1, "nextFrame"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    iget v0, p0, Lcom/flurry/android/ap;->d:I

    add-int/lit8 v1, v0, 0x1

    const-string v0, "offset"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_4

    const-string v2, "next"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget v0, p0, Lcom/flurry/android/ap;->d:I

    add-int/lit8 v0, v0, 0x1

    move v1, v0

    :cond_4
    :goto_3
    iget-boolean v0, p0, Lcom/flurry/android/ap;->s:Z

    if-nez v0, :cond_7

    iget v0, p0, Lcom/flurry/android/ap;->d:I

    if-eq v1, v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/ap;->r:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v0}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {p0}, Lcom/flurry/android/ap;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->d()Lcom/flurry/android/AdSpaceLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/android/AdSpaceLayout;->d()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string/jumbo v2, "takeover"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/ap;->x:Lcom/flurry/android/bo;

    iget-object v2, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    invoke-virtual {v0, v2}, Lcom/flurry/android/bo;->b(Lcom/flurry/android/bl;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->x:Lcom/flurry/android/bo;

    iget-object v2, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v0, v2}, Lcom/flurry/android/bo;->a(Lcom/flurry/android/AdUnit;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "frameIndex"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    const-class v2, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    :cond_5
    const-string v2, "current"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    :try_start_3
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_2

    move-result v0

    move v1, v0

    goto :goto_3

    :catch_2
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "caught: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto/16 :goto_3

    :cond_6
    iput v1, p0, Lcom/flurry/android/ap;->d:I

    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->initLayout(Landroid/content/Context;)V

    goto/16 :goto_2

    :cond_7
    iget-object v0, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v0, v0, Lcom/flurry/android/bj;->b:Ljava/util/Map;

    const-string v2, "guid"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-direct {p0, v0}, Lcom/flurry/android/ap;->b(Ljava/lang/String;)Lcom/flurry/android/AdUnit;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iget-object v0, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v0}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/ap;->r:Ljava/util/List;

    iget-object v0, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v0, v0, Lcom/flurry/android/bj;->e:Lcom/flurry/android/bl;

    iput-object v0, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    invoke-virtual {p0}, Lcom/flurry/android/ap;->d()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "takeover"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/flurry/android/ap;->x:Lcom/flurry/android/bo;

    iget-object v2, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v0, v2}, Lcom/flurry/android/bo;->a(Lcom/flurry/android/AdUnit;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->x:Lcom/flurry/android/bo;

    iget-object v2, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    invoke-virtual {v0, v2}, Lcom/flurry/android/bo;->b(Lcom/flurry/android/bl;)V

    :cond_8
    iput v1, p0, Lcom/flurry/android/ap;->d:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/android/ap;->s:Z

    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->initLayout(Landroid/content/Context;)V

    goto/16 :goto_2

    :cond_9
    const-string v1, "closeAd"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-direct {p0}, Lcom/flurry/android/ap;->e()V

    goto/16 :goto_2

    :cond_a
    const-string v1, "notifyUser"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-direct {v4, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "message"

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "confirmDisplay"

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "cancelDisplay"

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "message"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "confirmDisplay"

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v5, "cancelDisplay"

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    :goto_4
    invoke-virtual {v4, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v5, Lcom/flurry/android/av;

    invoke-direct {v5, p0, v3, p3}, Lcom/flurry/android/av;-><init>(Lcom/flurry/android/ap;Lcom/flurry/android/bj;I)V

    invoke-virtual {v0, v2, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/flurry/android/ar;

    invoke-direct {v2, p0, v3, p3}, Lcom/flurry/android/ar;-><init>(Lcom/flurry/android/ap;Lcom/flurry/android/bj;I)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/ap;->q:Landroid/app/AlertDialog;

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/flurry/android/ap;->b()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_b

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-virtual {v0}, Lcom/flurry/android/az;->pause()V

    :cond_b
    iget-object v0, p0, Lcom/flurry/android/ap;->q:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_2

    :cond_c
    const-string v0, "Are you sure?"

    const-string v1, "Cancel"

    const-string v2, "OK"

    goto :goto_4

    :cond_d
    const-string v1, "loadAdComponents"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v1, 0x1

    const/4 v0, 0x3

    const-string v3, "min"

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    const-string v3, "max"

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    :try_start_4
    const-string v0, "min"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const-string v0, "max"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_3

    move-result v0

    :cond_e
    :goto_5
    iget-object v2, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v2}, Lcom/flurry/android/AdUnit;->a()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lcom/flurry/android/ap;->a(II)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_10

    iget-object v1, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v1}, Lcom/flurry/android/AdUnit;->a()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    invoke-static {v0}, Lcom/flurry/android/ap;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "javascript:(function() {var multiadwraps=document.getElementsByClassName(\'multiAdWrap\');if(multiadwraps.length>0){var template=document.getElementsByClassName(\'multiAdWrap\')[0];var compiled=Hogan.compile(template.innerHTML);template.innerHTML=\'\';template.innerHTML=compiled.render(JSON.parse("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "));}})();"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    const-string v2, "javascript:flurryadapter.callComplete();"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/flurry/android/AdUnit;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v1, "guid"

    invoke-virtual {v3}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v0

    const/4 v4, 0x0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->f()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rendered"

    invoke-virtual {v3}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v0

    const/4 v4, 0x0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->f()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/flurry/android/ap;->a(Ljava/lang/String;)Lcom/flurry/android/bl;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/ap;->a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V

    goto :goto_6

    :catch_3
    move-exception v0

    const/4 v1, 0x1

    const/4 v0, 0x3

    goto/16 :goto_5

    :cond_f
    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->a(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->addView(Landroid/view/View;)V

    goto/16 :goto_2

    :cond_10
    const-string v1, "renderFailed"

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iget-object v4, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iget v5, p0, Lcom/flurry/android/ap;->d:I

    const/4 v6, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/ap;->a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V

    goto/16 :goto_2

    :cond_11
    const-string v1, "doExpand"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-static {v0}, Lcom/flurry/android/ac;->a(Landroid/content/Context;)I

    move-result v1

    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-static {v0}, Lcom/flurry/android/ac;->b(Landroid/content/Context;)I

    move-result v0

    iget-object v2, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v2, v2, Lcom/flurry/android/bj;->b:Ljava/util/Map;

    const-string/jumbo v3, "width"

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    iget-object v2, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v2, v2, Lcom/flurry/android/bj;->b:Ljava/util/Map;

    const-string v3, "height"

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    :try_start_5
    iget-object v1, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    iget-object v0, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v0, v0, Lcom/flurry/android/bj;->b:Ljava/util/Map;

    const-string/jumbo v2, "width"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v1

    iget-object v2, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    iget-object v0, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v0, v0, Lcom/flurry/android/bj;->b:Ljava/util/Map;

    const-string v3, "height"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v2, v0}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_5

    move-result v0

    move v2, v1

    move v1, v0

    :goto_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "expand to width = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " height = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :try_start_6
    invoke-virtual {p0}, Lcom/flurry/android/ap;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/x;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    if-nez v0, :cond_14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "expand("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    if-eqz v0, :cond_12

    const/4 v0, -0x1

    iget-object v1, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {p0, v1}, Lcom/flurry/android/ap;->indexOfChild(Landroid/view/View;)I

    move-result v1

    if-eq v0, v1, :cond_12

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->removeView(Landroid/view/View;)V

    :cond_12
    iget-object v0, p0, Lcom/flurry/android/ap;->p:Landroid/widget/FrameLayout;

    if-nez v0, :cond_13

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/flurry/android/ap;->p:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/flurry/android/ap;->p:Landroid/widget/FrameLayout;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/flurry/android/ap;->p:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/16 v5, 0x11

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_13
    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    if-nez v0, :cond_14

    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    const v2, 0x103000a

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    iget-object v1, p0, Lcom/flurry/android/ap;->p:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    new-instance v1, Lcom/flurry/android/au;

    invoke-direct {v1, p0}, Lcom/flurry/android/au;-><init>(Lcom/flurry/android/ap;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_14
    iget-object v0, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v0, v0, Lcom/flurry/android/bj;->b:Ljava/util/Map;

    const-string/jumbo v1, "url"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    iget-object v0, v0, Lcom/flurry/android/bj;->b:Ljava/util/Map;

    const-string/jumbo v1, "url"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/flurry/android/ap;->z:Ljava/lang/String;

    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->initLayout(Landroid/content/Context;)V
    :try_end_6
    .catch Ljava/lang/ClassCastException; {:try_start_6 .. :try_end_6} :catch_4

    goto/16 :goto_2

    :catch_4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/ClassCastException;->getMessage()Ljava/lang/String;

    goto/16 :goto_2

    :catch_5
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-static {v0}, Lcom/flurry/android/ac;->a(Landroid/content/Context;)I

    move-result v1

    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-static {v0}, Lcom/flurry/android/ac;->b(Landroid/content/Context;)I

    move-result v0

    move v2, v1

    move v1, v0

    goto/16 :goto_7

    :cond_15
    const-string v1, "doCollapse"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/flurry/android/ap;->r:Ljava/util/List;

    iget v1, p0, Lcom/flurry/android/ap;->d:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->d()Lcom/flurry/android/AdSpaceLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/android/AdSpaceLayout;->a()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v0, p0, Lcom/flurry/android/ap;->r:Ljava/util/List;

    iget v2, p0, Lcom/flurry/android/ap;->d:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->d()Lcom/flurry/android/AdSpaceLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/android/AdSpaceLayout;->b()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v1

    iget-object v2, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/flurry/android/ac;->a(Landroid/content/Context;I)I

    move-result v2

    iget-object v0, p0, Lcom/flurry/android/ap;->z:Ljava/lang/String;

    if-eqz v0, :cond_16

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/ap;->z:Ljava/lang/String;

    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->initLayout(Landroid/content/Context;)V

    :cond_16
    :try_start_7
    invoke-virtual {p0}, Lcom/flurry/android/ap;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/x;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "collapse("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->hide()V

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_17
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/flurry/android/ap;->p:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    if-eqz v0, :cond_18

    const/4 v0, -0x1

    iget-object v1, p0, Lcom/flurry/android/ap;->p:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    if-eq v0, v1, :cond_18

    iget-object v0, p0, Lcom/flurry/android/ap;->p:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_18
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/ap;->p:Landroid/widget/FrameLayout;

    :cond_19
    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->addView(Landroid/view/View;)V
    :try_end_7
    .catch Ljava/lang/ClassCastException; {:try_start_7 .. :try_end_7} :catch_6

    goto/16 :goto_2

    :catch_6
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "action doCollapse failed:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/ClassCastException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto/16 :goto_2

    :cond_1a
    iget-object v0, p0, Lcom/flurry/android/ap;->a:Lcom/flurry/android/bo;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/android/bo;->a(Lcom/flurry/android/y;Lcom/flurry/android/bo;I)V

    goto/16 :goto_2

    :cond_1b
    move v2, v1

    move v1, v0

    goto/16 :goto_7
.end method

.method final a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/flurry/android/AdUnit;",
            "Lcom/flurry/android/bl;",
            "II)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fireEvent(event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",params="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v7, p0, Lcom/flurry/android/ap;->a:Lcom/flurry/android/bo;

    new-instance v0, Lcom/flurry/android/bj;

    iget-object v3, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/flurry/android/bj;-><init>(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;I)V

    invoke-virtual {v7, v0, p0, p6}, Lcom/flurry/android/bo;->a(Lcom/flurry/android/bj;Lcom/flurry/android/ao;I)V

    return-void
.end method

.method final a()Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    if-eqz v2, :cond_0

    move v2, v0

    :goto_0
    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/flurry/android/ap;->m:Landroid/app/Dialog;

    if-eqz v2, :cond_1

    move v2, v0

    :goto_1
    if-nez v2, :cond_2

    :goto_2
    return v0

    :cond_0
    move v2, v1

    goto :goto_0

    :cond_1
    move v2, v1

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_2
.end method

.method final a(Landroid/view/View;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    if-ne v0, p0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method final b()I
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/ap;->r:Ljava/util/List;

    iget v1, p0, Lcom/flurry/android/ap;->d:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->a()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method final c()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/ap;->r:Ljava/util/List;

    iget v1, p0, Lcom/flurry/android/ap;->d:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->c()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method final d()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/ap;->r:Ljava/util/List;

    iget v1, p0, Lcom/flurry/android/ap;->d:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdFrame;

    invoke-virtual {v0}, Lcom/flurry/android/AdFrame;->d()Lcom/flurry/android/AdSpaceLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/android/AdSpaceLayout;->d()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final initLayout(Landroid/content/Context;)V
    .locals 8

    const/4 v7, -0x1

    const/4 v3, 0x1

    const/4 v6, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/ap;->removeAllViews()V

    invoke-virtual {p0}, Lcom/flurry/android/ap;->b()I

    move-result v1

    :try_start_0
    iget-object v0, p0, Lcom/flurry/android/ap;->v:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    invoke-virtual {p0, v3}, Lcom/flurry/android/ap;->setFocusable(Z)V

    invoke-virtual {p0, v3}, Lcom/flurry/android/ap;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0}, Lcom/flurry/android/ap;->b()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    const-string v1, "renderFailed"

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iget-object v4, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iget v5, p0, Lcom/flurry/android/ap;->d:I

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/ap;->a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V

    :goto_1
    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/ClassCastException;->toString()Ljava/lang/String;

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    if-nez v0, :cond_1

    new-instance v0, Lcom/flurry/android/az;

    invoke-direct {v0, p1}, Lcom/flurry/android/az;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-virtual {v0, p0}, Lcom/flurry/android/az;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-virtual {v0, p0}, Lcom/flurry/android/az;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-virtual {v0, p0}, Lcom/flurry/android/az;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    new-instance v1, Landroid/widget/MediaController;

    invoke-direct {v1, p1}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/flurry/android/az;->setMediaController(Landroid/widget/MediaController;)V

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-direct {p0}, Lcom/flurry/android/ap;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/az;->setVideoURI(Landroid/net/Uri;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->e:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "URI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Lcom/flurry/android/ap;->f()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/flurry/android/bm;->a(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/flurry/android/az;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-virtual {v0}, Lcom/flurry/android/az;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setGravity(I)V

    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v6}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    const-string v1, "Loading..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    goto/16 :goto_1

    :pswitch_1
    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    if-nez v0, :cond_2

    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    new-instance v1, Lcom/flurry/android/ax;

    invoke-direct {v1, p0}, Lcom/flurry/android/ax;-><init>(Lcom/flurry/android/ap;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {v0, v6}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {v0, v6}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {v0, v6}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    new-instance v0, Lcom/flurry/android/bf;

    invoke-direct {v0, p0}, Lcom/flurry/android/bf;-><init>(Lcom/flurry/android/ap;)V

    iput-object v0, p0, Lcom/flurry/android/ap;->i:Landroid/webkit/WebChromeClient;

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/flurry/android/ap;->i:Landroid/webkit/WebChromeClient;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    :cond_2
    invoke-virtual {p0}, Lcom/flurry/android/ap;->b()I

    move-result v0

    if-ne v0, v3, :cond_5

    iget-object v0, p0, Lcom/flurry/android/ap;->z:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/flurry/android/ap;->z:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_3
    :goto_2
    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_1

    :cond_4
    invoke-direct {p0}, Lcom/flurry/android/ap;->f()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Lcom/flurry/android/ap;->b()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    const-string v1, "base://url/"

    invoke-direct {p0}, Lcom/flurry/android/ap;->f()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "text/html"

    const-string/jumbo v4, "utf-8"

    const-string v5, "base://url/"

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .locals 7

    const-string/jumbo v1, "videoCompleted"

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iget-object v4, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iget v5, p0, Lcom/flurry/android/ap;->d:I

    const/4 v6, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/ap;->a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V

    return-void
.end method

.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 7

    const/4 v6, 0x0

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_0
    const-string v1, "renderFailed"

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iget-object v4, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iget v5, p0, Lcom/flurry/android/ap;->d:I

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/ap;->a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-virtual {p0, v0}, Lcom/flurry/android/ap;->removeView(Landroid/view/View;)V

    return v6
.end method

.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 7

    const/4 v6, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onkey,keycode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    if-ne p1, v0, :cond_0

    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    const-string v1, "adWillClose"

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iget-object v4, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iget v5, p0, Lcom/flurry/android/ap;->d:I

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/ap;->a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    const/4 v6, 0x1

    :cond_0
    return v6
.end method

.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .locals 7

    const/4 v6, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/ap;->b()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/ap;->q:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/ap;->q:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-virtual {v0}, Lcom/flurry/android/az;->start()V

    :cond_2
    const-string v1, "rendered"

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iget-object v4, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iget v5, p0, Lcom/flurry/android/ap;->d:I

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/ap;->a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V

    const-string/jumbo v1, "videoStart"

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iget-object v4, p0, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iget v5, p0, Lcom/flurry/android/ap;->d:I

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/ap;->a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V

    :cond_3
    return-void
.end method

.method public final stop()V
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/ap;->b()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/ap;->f:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-virtual {v0}, Lcom/flurry/android/az;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/ap;->g:Lcom/flurry/android/az;

    invoke-virtual {v0}, Lcom/flurry/android/az;->stopPlayback()V

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/android/ap;->b()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/flurry/android/ap;->b()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_6

    :cond_2
    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/flurry/android/ap;->m:Landroid/app/Dialog;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/flurry/android/ap;->m:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/flurry/android/ap;->m:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->hide()V

    iget-object v0, p0, Lcom/flurry/android/ap;->m:Landroid/app/Dialog;

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->m:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_3
    iput-object v2, p0, Lcom/flurry/android/ap;->m:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/flurry/android/ap;->j:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/flurry/android/ap;->i:Landroid/webkit/WebChromeClient;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/flurry/android/ap;->i:Landroid/webkit/WebChromeClient;

    invoke-virtual {v0}, Landroid/webkit/WebChromeClient;->onHideCustomView()V

    :cond_4
    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->hide()V

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_5
    iput-object v2, p0, Lcom/flurry/android/ap;->o:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/flurry/android/ap;->h:Landroid/webkit/WebView;

    const-string v1, "javascript:if(window.mraid){window.mraid.close();};"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_6
    return-void
.end method
