.class abstract Lcom/flurry/android/aj;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field protected a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/flurry/android/AdUnit;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/flurry/android/AdUnit;->a()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/aj;->a:Ljava/lang/String;

    :cond_0
    return-void
.end method


# virtual methods
.method abstract a(Landroid/content/Context;Landroid/view/ViewGroup;)V
.end method
