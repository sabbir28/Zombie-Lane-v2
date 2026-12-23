.class final Lcom/flurry/android/i;
.super Lcom/flurry/android/an;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/flurry/android/bo;


# direct methods
.method constructor <init>(Lcom/flurry/android/bo;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/i;->a:Lcom/flurry/android/bo;

    invoke-direct {p0}, Lcom/flurry/android/an;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/i;->a:Lcom/flurry/android/bo;

    const-string v1, "/postAdLog.do"

    invoke-virtual {v0, v1}, Lcom/flurry/android/bo;->e(Ljava/lang/String;)V

    return-void
.end method
