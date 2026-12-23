.class public abstract Lcom/flurry/android/AdNetworkView;
.super Lcom/flurry/android/r;
.source "SourceFile"


# static fields
.field public static sAdNetworkApiKey:Ljava/lang/String;

.field public static sAdNetworkApiKey2:Ljava/lang/String;


# instance fields
.field public fAdCreative:Lcom/flurry/android/AdCreative;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/flurry/android/AdCreative;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/android/r;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/flurry/android/AdNetworkView;->fAdCreative:Lcom/flurry/android/AdCreative;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/flurry/android/bo;Lcom/flurry/android/bl;Lcom/flurry/android/AdCreative;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/flurry/android/r;-><init>(Landroid/content/Context;Lcom/flurry/android/bo;Lcom/flurry/android/bl;)V

    iput-object p4, p0, Lcom/flurry/android/AdNetworkView;->fAdCreative:Lcom/flurry/android/AdCreative;

    return-void
.end method


# virtual methods
.method public onAdClicked(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "clicked"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/r;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onAdClosed(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "adClosed"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/r;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onAdFilled(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "filled"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/r;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onAdShown(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "rendered"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/r;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onAdUnFilled(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "unfilled"

    invoke-super {p0, v0, p1}, Lcom/flurry/android/r;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public bridge synthetic stop()V
    .locals 0

    invoke-super {p0}, Lcom/flurry/android/r;->stop()V

    return-void
.end method
