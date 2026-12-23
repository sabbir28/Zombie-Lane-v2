.class public interface abstract Lcom/dchoc/Utils/IabHelper$OnConsumeMultiFinishedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/Utils/IabHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnConsumeMultiFinishedListener"
.end annotation


# virtual methods
.method public abstract onConsumeMultiFinished(Ljava/util/List;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/dchoc/Utils/Purchase;",
            ">;",
            "Ljava/util/List",
            "<",
            "Lcom/dchoc/Utils/IabResult;",
            ">;)V"
        }
    .end annotation
.end method
