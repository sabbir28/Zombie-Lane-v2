.class final Lcom/flurry/android/y;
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

.field final c:Lcom/flurry/android/bj;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/bj;)V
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
            "Lcom/flurry/android/bj;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flurry/android/y;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/flurry/android/y;->b:Ljava/util/Map;

    iput-object p3, p0, Lcom/flurry/android/y;->c:Lcom/flurry/android/bj;

    return-void
.end method
