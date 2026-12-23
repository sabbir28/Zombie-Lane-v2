.class public interface abstract Lcom/dchoc/AlljoynSyncInterface;
.super Ljava/lang/Object;


# annotations
.annotation runtime Lorg/alljoyn/bus/annotation/BusInterface;
    name = "com.dchoc.adead"
.end annotation


# virtual methods
.method public abstract sync([B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/BusException;
        }
    .end annotation

    .annotation runtime Lorg/alljoyn/bus/annotation/BusSignal;
    .end annotation
.end method
