.class final Lcom/flurry/android/bj;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field final a:Ljava/lang/String;

.field final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final c:Landroid/content/Context;

.field final d:Lcom/flurry/android/AdUnit;

.field final e:Lcom/flurry/android/bl;

.field final f:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            "Lcom/flurry/android/AdUnit;",
            "Lcom/flurry/android/bl;",
            "I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flurry/android/bj;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/flurry/android/bj;->b:Ljava/util/Map;

    iput-object p3, p0, Lcom/flurry/android/bj;->c:Landroid/content/Context;

    iput-object p4, p0, Lcom/flurry/android/bj;->d:Lcom/flurry/android/AdUnit;

    iput-object p5, p0, Lcom/flurry/android/bj;->e:Lcom/flurry/android/bl;

    iput p6, p0, Lcom/flurry/android/bj;->f:I

    return-void
.end method
