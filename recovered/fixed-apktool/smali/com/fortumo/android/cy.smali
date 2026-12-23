.class public final Lcom/fortumo/android/cy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private A:Ljava/lang/String;

.field private B:Ljava/lang/String;

.field private C:Ljava/lang/String;

.field private D:Ljava/util/ArrayList;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:I

.field private e:Ljava/util/LinkedList;

.field private f:Lcom/fortumo/android/bx;

.field private g:Z

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:J

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;

.field private q:Ljava/lang/String;

.field private r:Ljava/lang/String;

.field private s:Ljava/lang/String;

.field private t:Ljava/lang/String;

.field private u:Ljava/lang/String;

.field private v:Ljava/lang/String;

.field private w:[Lcom/fortumo/android/cz;

.field private x:Lcom/fortumo/android/cd;

.field private y:Ljava/lang/String;

.field private z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Bundle;)V
    .locals 6

    const-wide/16 v2, 0xb4

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v1, p0, Lcom/fortumo/android/cy;->d:I

    iput-wide v2, p0, Lcom/fortumo/android/cy;->j:J

    iput-object v0, p0, Lcom/fortumo/android/cy;->B:Ljava/lang/String;

    iput-object v0, p0, Lcom/fortumo/android/cy;->C:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    if-eqz p2, :cond_5

    const-string v0, "com.fortumo.android.bundle.SERVICEID"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->a:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.APPID"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->b:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.NAME"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->c:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.VIRTUAL_CREDIT_SALES"

    invoke-virtual {p2, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/fortumo/android/cy;->g:Z

    const-string v0, "com.fortumo.android.bundle.VAT"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->i:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.TIMEOUT"

    invoke-virtual {p2, v0, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/fortumo/android/cy;->j:J

    const-string v0, "com.fortumo.android.bundle.CREDIT_NAME"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->h:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.SUPPORTWEBSITE"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->k:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.SUPPORTEMAIL"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->l:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.SUPPORTPHONE"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->m:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.ENGLISHINFO"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->n:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.LOCALINFO"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->o:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.ENGLISHLEGAL"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->p:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.LOCALLEGAL"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->q:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.ENGLISHPENDING"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->r:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.LOCALPENDING"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->s:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.KEY_CONFIRMATION_TEXT"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->B:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.KEY_CONFIRMATION_HTML"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->C:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.PRICES"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    const-string v0, "com.fortumo.android.bundle.KEY_OFFERS_ERROR"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->t:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.KEY_OFFERS_DESCRIPTION"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->u:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.KEY_OFFERS_URL"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->v:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.KEY_OFFER_TRIGGER"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "com.fortumo.android.bundle.KEY_OFFER_TRIGGER"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lcom/fortumo/android/bz;->a(Landroid/content/Context;Lcom/fortumo/android/cy;Landroid/os/Bundle;)Lcom/fortumo/android/bx;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/cd;

    iput-object v0, p0, Lcom/fortumo/android/cy;->x:Lcom/fortumo/android/cd;

    :cond_0
    const-string v0, "com.fortumo.android.bundle.KEY_CMCC_SERVICEID"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->y:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.KEY_CMCC_URL"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->z:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.KEY_CMCC_SHORTCODE"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->A:Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.KEY_OFFER_COUNT"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    new-array v2, v0, [Lcom/fortumo/android/cz;

    move v0, v1

    :goto_0
    array-length v3, v2

    if-ge v0, v3, :cond_1

    new-instance v3, Lcom/fortumo/android/cz;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "com.fortumo.android.bundle.KEY_OFFER_PREFIX"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/fortumo/android/cz;-><init>(Landroid/os/Bundle;)V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iput-object v2, p0, Lcom/fortumo/android/cy;->w:[Lcom/fortumo/android/cz;

    const-string v0, "com.fortumo.android.bundle.PRICE_COUNT"

    invoke-virtual {p2, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v0, "com.fortumo.android.bundle.DCB_CANCEL"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {p1, p0, v0}, Lcom/fortumo/android/bz;->a(Landroid/content/Context;Lcom/fortumo/android/cy;Landroid/os/Bundle;)Lcom/fortumo/android/bx;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cy;->f:Lcom/fortumo/android/bx;

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FortumoService reading "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " actions"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move v0, v1

    :goto_1
    if-ge v0, v2, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "com.fortumo.android.bundle.DCB_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    invoke-static {p1, p0, v3}, Lcom/fortumo/android/bz;->a(Landroid/content/Context;Lcom/fortumo/android/cy;Landroid/os/Bundle;)Lcom/fortumo/android/bx;

    move-result-object v3

    if-eqz v3, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Adding "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v3}, Lcom/fortumo/android/bx;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " to dcbActions"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v4, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    invoke-virtual {v4, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DcbActions count: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const-string v0, "com.fortumo.android.bundle.IS_DCB"

    invoke-virtual {p2, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/cy;->d:I

    :cond_5
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/fortumo/android/cy;->d:I

    const-wide/16 v0, 0xb4

    iput-wide v0, p0, Lcom/fortumo/android/cy;->j:J

    iput-object v2, p0, Lcom/fortumo/android/cy;->B:Ljava/lang/String;

    iput-object v2, p0, Lcom/fortumo/android/cy;->C:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/fortumo/android/cy;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/fortumo/android/cy;->b:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public final A()Lcom/fortumo/android/bx;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->f:Lcom/fortumo/android/bx;

    return-object v0
.end method

.method public final B()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->C:Ljava/lang/String;

    return-object v0
.end method

.method public final a(I)Lcom/fortumo/android/do;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/do;

    return-object v0
.end method

.method public final a()V
    .locals 4

    const/4 v0, 0x0

    const/4 v3, -0x4

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/fortumo/android/cy;->v:Ljava/lang/String;

    if-eqz v2, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-object v2, p0, Lcom/fortumo/android/cy;->a:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v0, Lcom/fortumo/android/ed;

    const-string v2, "Service validation error: service field id is empty"

    invoke-direct {v0, v1, v3, v2}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v0

    :cond_2
    iget-object v2, p0, Lcom/fortumo/android/cy;->b:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v0, Lcom/fortumo/android/ed;

    const-string v2, "Service validation error: service field appId is empty"

    invoke-direct {v0, v1, v3, v2}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v0

    :cond_3
    iget-object v2, p0, Lcom/fortumo/android/cy;->o:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/fortumo/android/cy;->n:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    move v2, v1

    :goto_0
    if-eqz v2, :cond_5

    new-instance v0, Lcom/fortumo/android/ed;

    const-string v2, "Service validation error: service info text should be specified"

    invoke-direct {v0, v1, v3, v2}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v0

    :cond_4
    move v2, v0

    goto :goto_0

    :cond_5
    iget-object v2, p0, Lcom/fortumo/android/cy;->q:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/fortumo/android/cy;->p:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    move v0, v1

    :cond_6
    if-eqz v0, :cond_7

    new-instance v0, Lcom/fortumo/android/ed;

    const-string v2, "Service validation error: service legal text should be specified"

    invoke-direct {v0, v1, v3, v2}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v0

    :cond_7
    iget-object v0, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/fortumo/android/cy;->v:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Lcom/fortumo/android/ed;

    const-string v2, "Service validation error: service price list is empty"

    invoke-direct {v0, v1, v3, v2}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v0

    :cond_8
    iget v0, p0, Lcom/fortumo/android/cy;->d:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/fortumo/android/ed;

    const-string v2, "Service validation error: if dcb active, service dcb actions can\'t be empty"

    invoke-direct {v0, v1, v3, v2}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v0
.end method

.method public final a(J)V
    .locals 0

    iput-wide p1, p0, Lcom/fortumo/android/cy;->j:J

    return-void
.end method

.method public final a(Lcom/fortumo/android/bx;)V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final a(Lcom/fortumo/android/cd;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->x:Lcom/fortumo/android/cd;

    return-void
.end method

.method public final a(Lcom/fortumo/android/do;)V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->k:Ljava/lang/String;

    return-void
.end method

.method public final a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/fortumo/android/cy;->g:Z

    return-void
.end method

.method public final a([Lcom/fortumo/android/cz;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->w:[Lcom/fortumo/android/cz;

    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final b(I)V
    .locals 0

    iput p1, p0, Lcom/fortumo/android/cy;->d:I

    return-void
.end method

.method public final b(Lcom/fortumo/android/bx;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->f:Lcom/fortumo/android/bx;

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->l:Ljava/lang/String;

    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final c(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->m:Ljava/lang/String;

    return-void
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final d(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->n:Ljava/lang/String;

    return-void
.end method

.method public final e(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->o:Ljava/lang/String;

    return-void
.end method

.method public final e()Z
    .locals 1

    iget-boolean v0, p0, Lcom/fortumo/android/cy;->g:Z

    return v0
.end method

.method public final f()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->n:Ljava/lang/String;

    return-object v0
.end method

.method public final f(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->p:Ljava/lang/String;

    return-void
.end method

.method public final g()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->o:Ljava/lang/String;

    return-object v0
.end method

.method public final g(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->q:Ljava/lang/String;

    return-void
.end method

.method public final h()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->p:Ljava/lang/String;

    return-object v0
.end method

.method public final h(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->i:Ljava/lang/String;

    return-void
.end method

.method public final i()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->q:Ljava/lang/String;

    return-object v0
.end method

.method public final i(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->B:Ljava/lang/String;

    return-void
.end method

.method public final j()I
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public final j(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->v:Ljava/lang/String;

    return-void
.end method

.method public final k()I
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    return v0
.end method

.method public final k(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->u:Ljava/lang/String;

    return-void
.end method

.method public final l()Lcom/fortumo/android/bx;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/bx;

    return-object v0
.end method

.method public final l(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->t:Ljava/lang/String;

    return-void
.end method

.method public final m()I
    .locals 1

    iget v0, p0, Lcom/fortumo/android/cy;->d:I

    return v0
.end method

.method public final m(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->h:Ljava/lang/String;

    return-void
.end method

.method public final n()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->i:Ljava/lang/String;

    return-object v0
.end method

.method public final n(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->y:Ljava/lang/String;

    return-void
.end method

.method public final o()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->B:Ljava/lang/String;

    return-object v0
.end method

.method public final o(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->z:Ljava/lang/String;

    return-void
.end method

.method public final p()Landroid/os/Bundle;
    .locals 5

    const/4 v1, 0x0

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v0, "com.fortumo.android.bundle.SERVICEID"

    iget-object v3, p0, Lcom/fortumo/android/cy;->a:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.APPID"

    iget-object v3, p0, Lcom/fortumo/android/cy;->b:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.NAME"

    iget-object v3, p0, Lcom/fortumo/android/cy;->c:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.VIRTUAL_CREDIT_SALES"

    iget-boolean v3, p0, Lcom/fortumo/android/cy;->g:Z

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "com.fortumo.android.bundle.VAT"

    iget-object v3, p0, Lcom/fortumo/android/cy;->i:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.CREDIT_NAME"

    iget-object v3, p0, Lcom/fortumo/android/cy;->h:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.TIMEOUT"

    iget-wide v3, p0, Lcom/fortumo/android/cy;->j:J

    invoke-virtual {v2, v0, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string v0, "com.fortumo.android.bundle.SUPPORTWEBSITE"

    iget-object v3, p0, Lcom/fortumo/android/cy;->k:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.SUPPORTEMAIL"

    iget-object v3, p0, Lcom/fortumo/android/cy;->l:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.SUPPORTPHONE"

    iget-object v3, p0, Lcom/fortumo/android/cy;->m:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.ENGLISHINFO"

    iget-object v3, p0, Lcom/fortumo/android/cy;->n:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.LOCALINFO"

    iget-object v3, p0, Lcom/fortumo/android/cy;->o:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.ENGLISHLEGAL"

    iget-object v3, p0, Lcom/fortumo/android/cy;->p:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.LOCALLEGAL"

    iget-object v3, p0, Lcom/fortumo/android/cy;->q:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.ENGLISHPENDING"

    iget-object v3, p0, Lcom/fortumo/android/cy;->r:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.LOCALPENDING"

    iget-object v3, p0, Lcom/fortumo/android/cy;->s:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.KEY_CONFIRMATION_TEXT"

    iget-object v3, p0, Lcom/fortumo/android/cy;->B:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.KEY_CONFIRMATION_HTML"

    iget-object v3, p0, Lcom/fortumo/android/cy;->C:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.PRICES"

    iget-object v3, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string v0, "com.fortumo.android.bundle.KEY_CMCC_SERVICEID"

    iget-object v3, p0, Lcom/fortumo/android/cy;->y:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.KEY_CMCC_URL"

    iget-object v3, p0, Lcom/fortumo/android/cy;->z:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.KEY_CMCC_SHORTCODE"

    iget-object v3, p0, Lcom/fortumo/android/cy;->A:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.KEY_OFFERS_ERROR"

    iget-object v3, p0, Lcom/fortumo/android/cy;->t:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.KEY_OFFERS_DESCRIPTION"

    iget-object v3, p0, Lcom/fortumo/android/cy;->u:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.bundle.KEY_OFFERS_URL"

    iget-object v3, p0, Lcom/fortumo/android/cy;->v:Ljava/lang/String;

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/cy;->f:Lcom/fortumo/android/bx;

    if-eqz v0, :cond_0

    const-string v0, "com.fortumo.android.bundle.DCB_CANCEL"

    iget-object v3, p0, Lcom/fortumo/android/cy;->f:Lcom/fortumo/android/bx;

    invoke-interface {v3}, Lcom/fortumo/android/bx;->a()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/cy;->w:[Lcom/fortumo/android/cz;

    if-eqz v0, :cond_2

    const-string v0, "com.fortumo.android.bundle.KEY_OFFER_COUNT"

    iget-object v3, p0, Lcom/fortumo/android/cy;->w:[Lcom/fortumo/android/cz;

    array-length v3, v3

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/fortumo/android/cy;->x:Lcom/fortumo/android/cd;

    if-eqz v0, :cond_1

    const-string v0, "com.fortumo.android.bundle.KEY_OFFER_TRIGGER"

    iget-object v3, p0, Lcom/fortumo/android/cy;->x:Lcom/fortumo/android/cd;

    invoke-virtual {v3}, Lcom/fortumo/android/cd;->a()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_1
    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/fortumo/android/cy;->w:[Lcom/fortumo/android/cz;

    array-length v3, v3

    if-ge v0, v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "com.fortumo.android.bundle.KEY_OFFER_PREFIX"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/fortumo/android/cy;->w:[Lcom/fortumo/android/cz;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Lcom/fortumo/android/cz;->j()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const-string v0, "com.fortumo.android.bundle.IS_DCB"

    iget v3, p0, Lcom/fortumo/android/cy;->d:I

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "com.fortumo.android.bundle.PRICE_COUNT"

    iget-object v3, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v3

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FortumoService persisting "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " actions"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :goto_1
    iget-object v0, p0, Lcom/fortumo/android/cy;->e:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "com.fortumo.android.bundle.DCB_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/fortumo/android/cy;->l()Lcom/fortumo/android/bx;

    move-result-object v3

    invoke-interface {v3}, Lcom/fortumo/android/bx;->a()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-object v2
.end method

.method public final p(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->A:Ljava/lang/String;

    return-void
.end method

.method public final q()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->v:Ljava/lang/String;

    return-object v0
.end method

.method public final q(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->r:Ljava/lang/String;

    return-void
.end method

.method public final r()V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->D:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final r(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->s:Ljava/lang/String;

    return-void
.end method

.method public final s(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cy;->C:Ljava/lang/String;

    return-void
.end method

.method public final s()[Lcom/fortumo/android/cz;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->w:[Lcom/fortumo/android/cz;

    return-object v0
.end method

.method public final t()Lcom/fortumo/android/cd;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->x:Lcom/fortumo/android/cd;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final u()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->u:Ljava/lang/String;

    return-object v0
.end method

.method public final v()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->t:Ljava/lang/String;

    return-object v0
.end method

.method public final w()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->h:Ljava/lang/String;

    return-object v0
.end method

.method public final x()J
    .locals 2

    iget-wide v0, p0, Lcom/fortumo/android/cy;->j:J

    return-wide v0
.end method

.method public final y()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->r:Ljava/lang/String;

    return-object v0
.end method

.method public final z()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cy;->s:Ljava/lang/String;

    return-object v0
.end method
