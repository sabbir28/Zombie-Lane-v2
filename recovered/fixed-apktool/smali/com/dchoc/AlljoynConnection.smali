.class public Lcom/dchoc/AlljoynConnection;
.super Ljava/lang/Object;


# static fields
.field public static final ALLJOYN_CONFIRMATION_RESPONSE_ACCEPTED:I = 0x0

.field public static final ALLJOYN_CONFIRMATION_RESPONSE_REJECTED:I = 0x1

.field public static final ALLJOYN_MESSAGE_ASK_CONFIRMATION:I = -0x69

.field public static final ALLJOYN_MESSAGE_CONFIRMATION_RESPONSE:I = -0x6a

.field public static final ALLJOYN_MESSAGE_GAME_PAUSED:I = -0x68

.field public static final ALLJOYN_MESSAGE_I_AM_HOST:I = -0x66

.field public static final ALLJOYN_MESSAGE_LETS_GO:I = -0x67

.field public static final ALLJOYN_MESSAGE_REQUEST_CANCELLED:I = -0x6b

.field public static final ALLJOYN_MESSAGE_RESTART_RACE:I = -0x65

.field public static final ALLJOYN_MESSAGE_START_GAME:I = -0x64

.field public static final ALLJOYN_STATE_CONNECTED_AS_CLIENT:I = 0x3

.field public static final ALLJOYN_STATE_CONNECTED_AS_HOST:I = 0x2

.field public static final ALLJOYN_STATE_CONNECTING:I = 0x1

.field public static final ALLJOYN_STATE_NOT_CONNECTED:I = 0x0

.field private static final DATA_BATCH_SIZE:I = 0x4

.field private static final DATA_BUFFER_SIZE:I = 0x10

.field public static final NUMBER_OF_DELAY_TURNS:I = 0x7

.field public static cheatState:I

.field private static mSelectedLevel:I

.field private static smBufferIdx:I

.field private static smDataBuffer:[B

.field public static smDataToSend:Lcom/dchoc/intVector;

.field private static smLocalCommandsTurn:Lcom/dchoc/intVector;

.field private static smLocalCommandsValue:Lcom/dchoc/intVector;

.field private static smMutex:I

.field private static smRemoteCommandsTurn:Lcom/dchoc/intVector;

.field private static smRemoteCommandsValue:Lcom/dchoc/intVector;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x0

    sput v1, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    const/4 v0, -0x1

    sput v0, Lcom/dchoc/AlljoynConnection;->mSelectedLevel:I

    sput v1, Lcom/dchoc/AlljoynConnection;->cheatState:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addByteToBuffer(B)V
    .locals 2

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smDataBuffer:[B

    sget v1, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    aput-byte p0, v0, v1

    sget v0, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    return-void
.end method

.method private static addIntToBuffer(I)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AlljoynConnection$addIntToBuffer data "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smDataBuffer:[B

    sget v1, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    shr-int/lit8 v2, p0, 0x18

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smDataBuffer:[B

    sget v1, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    add-int/lit8 v1, v1, 0x1

    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smDataBuffer:[B

    sget v1, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    add-int/lit8 v1, v1, 0x2

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smDataBuffer:[B

    sget v1, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    add-int/lit8 v1, v1, 0x3

    and-int/lit16 v2, p0, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    sget v0, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    add-int/lit8 v0, v0, 0x4

    sput v0, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    return-void
.end method

.method public static addLocalCommand(II)V
    .locals 1

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smLocalCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v0, p0}, Lcom/dchoc/intVector;->add(I)V

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smLocalCommandsValue:Lcom/dchoc/intVector;

    invoke-virtual {v0, p1}, Lcom/dchoc/intVector;->add(I)V

    return-void
.end method

.method public static getConnectionState()I
    .locals 1

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->getConnectionState()I

    move-result v0

    return v0
.end method

.method public static getLocalCommandForTurn(I)I
    .locals 3

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smLocalCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->size()I

    move-result v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_1

    sget-object v2, Lcom/dchoc/AlljoynConnection;->smLocalCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v2, v0}, Lcom/dchoc/intVector;->elementAt(I)I

    move-result v2

    if-ne v2, p0, :cond_0

    sget-object v1, Lcom/dchoc/AlljoynConnection;->smLocalCommandsValue:Lcom/dchoc/intVector;

    invoke-virtual {v1, v0}, Lcom/dchoc/intVector;->elementAt(I)I

    move-result v0

    :goto_1
    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    goto :goto_1
.end method

.method public static getRemoteCommandForTurn(I)I
    .locals 3

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->size()I

    move-result v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_1

    sget-object v2, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v2, v0}, Lcom/dchoc/intVector;->elementAt(I)I

    move-result v2

    if-ne v2, p0, :cond_0

    sget-object v1, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsValue:Lcom/dchoc/intVector;

    invoke-virtual {v1, v0}, Lcom/dchoc/intVector;->elementAt(I)I

    move-result v0

    :goto_1
    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    goto :goto_1
.end method

.method public static getSelectedLevel()I
    .locals 1

    sget v0, Lcom/dchoc/AlljoynConnection;->mSelectedLevel:I

    return v0
.end method

.method private static initMutex()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/AlljoynConnection;->smMutex:I

    return-void
.end method

.method public static initialize()V
    .locals 2

    const/16 v1, 0x14

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->initMutex()V

    const/16 v0, 0x10

    new-array v0, v0, [B

    sput-object v0, Lcom/dchoc/AlljoynConnection;->smDataBuffer:[B

    new-instance v0, Lcom/dchoc/intVector;

    invoke-direct {v0, v1}, Lcom/dchoc/intVector;-><init>(I)V

    sput-object v0, Lcom/dchoc/AlljoynConnection;->smLocalCommandsTurn:Lcom/dchoc/intVector;

    new-instance v0, Lcom/dchoc/intVector;

    invoke-direct {v0, v1}, Lcom/dchoc/intVector;-><init>(I)V

    sput-object v0, Lcom/dchoc/AlljoynConnection;->smLocalCommandsValue:Lcom/dchoc/intVector;

    new-instance v0, Lcom/dchoc/intVector;

    invoke-direct {v0, v1}, Lcom/dchoc/intVector;-><init>(I)V

    sput-object v0, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsTurn:Lcom/dchoc/intVector;

    new-instance v0, Lcom/dchoc/intVector;

    invoke-direct {v0, v1}, Lcom/dchoc/intVector;-><init>(I)V

    sput-object v0, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsValue:Lcom/dchoc/intVector;

    new-instance v0, Lcom/dchoc/intVector;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/dchoc/intVector;-><init>(I)V

    sput-object v0, Lcom/dchoc/AlljoynConnection;->smDataToSend:Lcom/dchoc/intVector;

    return-void
.end method

.method public static isConnected()Z
    .locals 2

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->getConnectionState()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static killConnection()V
    .locals 1

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetSelectedLevel()V

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->killConnection()V

    return-void
.end method

.method private static readInt([BI)I
    .locals 3

    add-int/lit8 v0, p1, 0x1

    aget-byte v1, p0, p1

    shl-int/lit8 v1, v1, 0x18

    add-int/lit8 v2, v0, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, v2, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v0, v2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method public static receivedData([BI)V
    .locals 5

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/dchoc/AlljoynConnection;->readInt([BI)I

    move-result v1

    const/4 v0, 0x4

    const-string v2, "DEMO.AllJoynService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AC$recievedData msgCode "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, -0x64

    if-ne v1, v2, :cond_1

    invoke-static {p0, v0}, Lcom/dchoc/AlljoynConnection;->readInt([BI)I

    move-result v0

    sput v0, Lcom/dchoc/AlljoynConnection;->mSelectedLevel:I

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/16 v2, -0x69

    if-eq v1, v2, :cond_0

    const/16 v2, -0x6a

    if-ne v1, v2, :cond_3

    invoke-static {p0, v0}, Lcom/dchoc/AlljoynConnection;->readInt([BI)I

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->connectionAccepted()V

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->connectionRejected()V

    goto :goto_0

    :cond_3
    const/16 v2, -0x6b

    if-ne v1, v2, :cond_4

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->requestCancelled()V

    goto :goto_0

    :cond_4
    const/16 v2, -0x65

    if-eq v1, v2, :cond_0

    const/16 v2, -0x66

    if-eq v1, v2, :cond_0

    const/16 v2, -0x67

    if-eq v1, v2, :cond_0

    const/16 v2, -0x68

    if-eq v1, v2, :cond_0

    if-ltz v1, :cond_0

    :goto_1
    if-ge v0, p1, :cond_0

    sget-object v2, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsTurn:Lcom/dchoc/intVector;

    add-int v3, v1, v0

    add-int/lit8 v3, v3, -0x4

    invoke-virtual {v2, v3}, Lcom/dchoc/intVector;->add(I)V

    sget-object v2, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsValue:Lcom/dchoc/intVector;

    aget-byte v3, p0, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/intVector;->add(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public static removeLocalCommandForTurn(I)V
    .locals 3

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smLocalCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->size()I

    move-result v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    sget-object v2, Lcom/dchoc/AlljoynConnection;->smLocalCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v2, v0}, Lcom/dchoc/intVector;->elementAt(I)I

    move-result v2

    if-ne v2, p0, :cond_1

    sget-object v1, Lcom/dchoc/AlljoynConnection;->smLocalCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v1, v0}, Lcom/dchoc/intVector;->removeElementAt(I)V

    sget-object v1, Lcom/dchoc/AlljoynConnection;->smLocalCommandsValue:Lcom/dchoc/intVector;

    invoke-virtual {v1, v0}, Lcom/dchoc/intVector;->removeElementAt(I)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static removeRemoteCommandForTurn(I)V
    .locals 3

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->size()I

    move-result v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    sget-object v2, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v2, v0}, Lcom/dchoc/intVector;->elementAt(I)I

    move-result v2

    if-ne v2, p0, :cond_1

    sget-object v1, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v1, v0}, Lcom/dchoc/intVector;->removeElementAt(I)V

    sget-object v1, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsValue:Lcom/dchoc/intVector;

    invoke-virtual {v1, v0}, Lcom/dchoc/intVector;->removeElementAt(I)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static reset()V
    .locals 1

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetBuffer()V

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smLocalCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->removeAllElements()V

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smLocalCommandsValue:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->removeAllElements()V

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsTurn:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->removeAllElements()V

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smRemoteCommandsValue:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->removeAllElements()V

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smDataToSend:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->removeAllElements()V

    return-void
.end method

.method private static resetBuffer()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/AlljoynConnection;->smBufferIdx:I

    return-void
.end method

.method public static resetSelectedLevel()V
    .locals 1

    const/4 v0, -0x1

    sput v0, Lcom/dchoc/AlljoynConnection;->mSelectedLevel:I

    return-void
.end method

.method private static sendBufferData()V
    .locals 2

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    sget-object v1, Lcom/dchoc/AlljoynConnection;->smDataBuffer:[B

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->addOutboundItem([B)V

    return-void
.end method

.method public static sendCommandToRemoveDevice(II)V
    .locals 3

    const/4 v2, 0x4

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smDataToSend:Lcom/dchoc/intVector;

    invoke-virtual {v0, p1}, Lcom/dchoc/intVector;->add(I)V

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smDataToSend:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->size()I

    move-result v0

    if-ne v0, v2, :cond_1

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetBuffer()V

    add-int/lit8 v0, p0, -0x4

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/dchoc/AlljoynConnection;->addIntToBuffer(I)V

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_0

    sget-object v1, Lcom/dchoc/AlljoynConnection;->smDataToSend:Lcom/dchoc/intVector;

    invoke-virtual {v1, v0}, Lcom/dchoc/intVector;->elementAt(I)I

    move-result v1

    int-to-byte v1, v1

    invoke-static {v1}, Lcom/dchoc/AlljoynConnection;->addByteToBuffer(B)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/dchoc/AlljoynConnection;->sendBufferData()V

    sget-object v0, Lcom/dchoc/AlljoynConnection;->smDataToSend:Lcom/dchoc/intVector;

    invoke-virtual {v0}, Lcom/dchoc/intVector;->removeAllElements()V

    :cond_1
    return-void
.end method

.method public static sendConfirmationRequest()V
    .locals 2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "AlljoynConnection$sendConfirmationRequest"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetBuffer()V

    const/16 v0, -0x69

    invoke-static {v0}, Lcom/dchoc/AlljoynConnection;->addIntToBuffer(I)V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->sendBufferData()V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetBuffer()V

    return-void
.end method

.method public static sendConfirmationResponse(I)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AlljoynConnection$sendConfirmationResponse response "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetBuffer()V

    const/16 v0, -0x6a

    invoke-static {v0}, Lcom/dchoc/AlljoynConnection;->addIntToBuffer(I)V

    invoke-static {p0}, Lcom/dchoc/AlljoynConnection;->addIntToBuffer(I)V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->sendBufferData()V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetBuffer()V

    return-void
.end method

.method public static sendSimpleMessageData(I)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AlljoynConnection$sendSimpleMessageData message "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetBuffer()V

    invoke-static {p0}, Lcom/dchoc/AlljoynConnection;->addIntToBuffer(I)V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->sendBufferData()V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetBuffer()V

    return-void
.end method

.method public static sendStartGameMessageData(I)V
    .locals 3

    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AlljoynConnection$sendStartGameMessageData level "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetBuffer()V

    const/16 v0, -0x64

    invoke-static {v0}, Lcom/dchoc/AlljoynConnection;->addIntToBuffer(I)V

    invoke-static {p0}, Lcom/dchoc/AlljoynConnection;->addIntToBuffer(I)V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->sendBufferData()V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->resetBuffer()V

    return-void
.end method
