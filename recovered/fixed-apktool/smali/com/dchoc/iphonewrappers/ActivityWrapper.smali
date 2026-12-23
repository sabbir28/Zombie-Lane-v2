.class public Lcom/dchoc/iphonewrappers/ActivityWrapper;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dummyMethod()V
    .locals 0

    return-void
.end method

.method public static hide()V
    .locals 0

    return-void
.end method

.method public static show(II)V
    .locals 0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    return-void
.end method
