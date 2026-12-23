.class final Lcom/fortumo/android/bm;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Lcom/fortumo/android/dp;

.field private b:Lcom/fortumo/android/df;

.field private c:[Lcom/fortumo/android/cz;


# direct methods
.method synthetic constructor <init>(Lcom/fortumo/android/dp;Lcom/fortumo/android/df;[Lcom/fortumo/android/cz;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/fortumo/android/bm;-><init>(Lcom/fortumo/android/dp;Lcom/fortumo/android/df;[Lcom/fortumo/android/cz;B)V

    return-void
.end method

.method private constructor <init>(Lcom/fortumo/android/dp;Lcom/fortumo/android/df;[Lcom/fortumo/android/cz;B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fortumo/android/bm;->a:Lcom/fortumo/android/dp;

    iput-object p2, p0, Lcom/fortumo/android/bm;->b:Lcom/fortumo/android/df;

    iput-object p3, p0, Lcom/fortumo/android/bm;->c:[Lcom/fortumo/android/cz;

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/bm;)Lcom/fortumo/android/dp;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/bm;->a:Lcom/fortumo/android/dp;

    return-object v0
.end method

.method static synthetic b(Lcom/fortumo/android/bm;)Lcom/fortumo/android/df;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/bm;->b:Lcom/fortumo/android/df;

    return-object v0
.end method

.method static synthetic c(Lcom/fortumo/android/bm;)[Lcom/fortumo/android/cz;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/bm;->c:[Lcom/fortumo/android/cz;

    return-object v0
.end method
