.class public interface abstract Lcom/dchoc/toolkit/IServerSocketConnection;
.super Ljava/lang/Object;


# static fields
.field public static final CONNECTION_STATE_CONNECTED:I = 0x1

.field public static final CONNECTION_STATE_CONNECTING:I = 0x0

.field public static final CONNECTION_STATE_DISCONNECTED:I = -0x1


# virtual methods
.method public abstract connect(Ljava/lang/String;I)V
.end method

.method public abstract disconnect()V
.end method

.method public abstract getConnectionState()I
.end method

.method public abstract getMessage()Lcom/dchoc/toolkit/ServerSocketMessage;
.end method

.method public abstract isMessageAvailable()Z
.end method

.method public abstract sendMessage(Lcom/dchoc/toolkit/ServerSocketMessage;)Z
.end method
