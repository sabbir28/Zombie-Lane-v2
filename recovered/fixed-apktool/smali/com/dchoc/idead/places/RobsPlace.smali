.class public Lcom/dchoc/idead/places/RobsPlace;
.super Lcom/dchoc/idead/places/Place;


# static fields
.field public static final RMS_ROBSPLACE:Ljava/lang/String; = "RMS_ROBSPLACE"


# direct methods
.method public constructor <init>()V
    .locals 6

    const-string v1, "Rob"

    const/16 v2, 0x9d2

    const/4 v3, 0x7

    const v4, 0x14924

    const-string v5, "RMS_ROBSPLACE"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/places/Place;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    return-void
.end method
