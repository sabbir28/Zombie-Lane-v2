.class public Ljavax/microedition/media/control/BasicRateControl;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/microedition/media/control/RateControl;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "not implemented"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getMaxRate()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getMinRate()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setRate(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
