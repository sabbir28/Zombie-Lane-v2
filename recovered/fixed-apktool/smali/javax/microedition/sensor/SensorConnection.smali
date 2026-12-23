.class public interface abstract Ljavax/microedition/sensor/SensorConnection;
.super Ljava/lang/Object;


# static fields
.field public static final STATE_CLOSED:I = 0x4

.field public static final STATE_LISTENING:I = 0x2

.field public static final STATE_OPENED:I = 0x1


# virtual methods
.method public abstract getChannel(Ljavax/microedition/sensor/ChannelInfo;)Ljavax/microedition/sensor/Channel;
.end method

.method public abstract getData(I)[Ljavax/microedition/sensor/Data;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getData(IJZZZ)[Ljavax/microedition/sensor/Data;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getSensorInfo()Ljavax/microedition/sensor/SensorInfo;
.end method

.method public abstract getState()I
.end method

.method public abstract removeDataListener()V
.end method

.method public abstract setDataListener(Ljavax/microedition/sensor/DataListener;I)V
.end method

.method public abstract setDataListener(Ljavax/microedition/sensor/DataListener;IJZZZ)V
.end method
