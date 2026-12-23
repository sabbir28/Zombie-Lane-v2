.class public final Lcom/fortumo/android/eh;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field protected a:Ljava/net/URI;

.field protected b:I

.field protected c:I

.field protected d:I


# direct methods
.method public constructor <init>(Ljava/net/URI;III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fortumo/android/eh;->a:Ljava/net/URI;

    iput p2, p0, Lcom/fortumo/android/eh;->b:I

    iput p3, p0, Lcom/fortumo/android/eh;->c:I

    iput p4, p0, Lcom/fortumo/android/eh;->d:I

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;IIIB)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/fortumo/android/eh;-><init>(Ljava/net/URI;III)V

    return-void
.end method
