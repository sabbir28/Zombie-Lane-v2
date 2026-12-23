.class public interface abstract Ljavax/microedition/sensor/SensorInfo;
.super Ljava/lang/Object;


# static fields
.field public static final CONN_EMBEDDED:I = 0x1

.field public static final CONN_REMOTE:I = 0x2

.field public static final CONN_SHORT_RANGE_WIRELESS:I = 0x4

.field public static final CONN_WIRED:I = 0x8


# virtual methods
.method public abstract getChannelInfos()[Ljavax/microedition/sensor/ChannelInfo;
.end method

.method public abstract getConnectionType()I
.end method

.method public abstract getContextType()Ljava/lang/String;
.end method

.method public abstract getDescription()Ljava/lang/String;
.end method

.method public abstract getMaxBufferSize()I
.end method

.method public abstract getModel()Ljava/lang/String;
.end method

.method public abstract getProperty(Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public abstract getPropertyNames()[Ljava/lang/String;
.end method

.method public abstract getQuantity()Ljava/lang/String;
.end method

.method public abstract getUrl()Ljava/lang/String;
.end method

.method public abstract isAvailabilityPushSupported()Z
.end method

.method public abstract isAvailable()Z
.end method

.method public abstract isConditionPushSupported()Z
.end method
