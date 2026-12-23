.class public Lcom/dchoc/idead/servlets/ServletRequest;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IHTTPResponseListener;


# static fields
.field public static final EMPTY_STRING:Ljava/lang/String; = ""

.field public static final INITIAL_PARAMETERS_CAPACITY:I = 0x8

.field public static final MAX_STRING_LENGTH:I = 0x400

.field public static final PARAMS_SEPARATOR:Ljava/lang/String; = "&"

.field public static final SIGNATURE_LENGTH:I = 0x15

.field public static final SIGNATURE_PREFIX:Ljava/lang/String; = "&sig="

.field public static final STATE_NONE:I = 0x0

.field public static final STATE_RESPONSE_RECIEVED:I = 0x2

.field public static final STATE_WAITING_FOR_RESPONSE:I = 0x1

.field public static final TARGET_SEPARATOR:Ljava/lang/String; = "?"

.field public static final VALUE_SEPARATOR:Ljava/lang/String; = "="

.field public static final WHITE_SPACE:Ljava/lang/String; = " "

.field public static final WHITE_SPACE_URL:Ljava/lang/String; = "%20"


# instance fields
.field private mAddUserInfo:Z

.field private mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

.field private mParameters:Ljava/util/Vector;

.field private mParametersLength:I

.field protected mResponse:Lcom/dchoc/toolkit/HTTPResponse;

.field private mServiceName:Ljava/lang/String;

.field private mShowOffline:Z

.field private mState:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 3

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mServiceName:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mShowOffline:Z

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    invoke-static {p0}, Lcom/dchoc/idead/servlets/ServletsManager;->addRequest(Lcom/dchoc/idead/servlets/ServletRequest;)V

    iput v2, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParametersLength:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    iput v2, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mState:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mAddUserInfo:Z

    return-void
.end method

.method private createParamtersString()Ljava/lang/String;
    .locals 9

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    div-int/lit8 v6, v0, 0x2

    move v5, v3

    :goto_0
    add-int/lit8 v0, v6, -0x1

    if-ge v5, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    mul-int/lit8 v1, v5, 0x2

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    add-int/lit8 v1, v5, 0x1

    move v4, v1

    move-object v1, v0

    :goto_1
    if-ge v4, v6, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    mul-int/lit8 v2, v4, 0x2

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_6

    iget-object v2, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    mul-int/lit8 v7, v5, 0x2

    invoke-virtual {v2, v0, v7}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    iget-object v2, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    mul-int/lit8 v7, v4, 0x2

    invoke-virtual {v2, v1, v7}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    iget-object v1, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    mul-int/lit8 v2, v5, 0x2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    mul-int/lit8 v7, v4, 0x2

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v2, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v7, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    mul-int/lit8 v8, v5, 0x2

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v7, v2, v8}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    iget-object v2, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    mul-int/lit8 v7, v4, 0x2

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v2, v1, v7}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    :goto_2
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    move-object v1, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/StringBuffer;

    iget v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParametersLength:I

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    move v1, v3

    :goto_3
    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, " "

    const-string v4, "%20"

    invoke-direct {p0, v0, v3, v4}, Lcom/dchoc/idead/servlets/ServletRequest;->replaceSubString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    rem-int/lit8 v3, v1, 0x2

    if-nez v3, :cond_4

    const/4 v3, 0x1

    if-le v1, v3, :cond_2

    const-string v3, "&"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    const-string v3, ""

    if-eq v0, v3, :cond_3

    const-string v0, "="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    :goto_4
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    :cond_4
    const-string v3, ""

    if-eq v0, v3, :cond_3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_4

    :cond_5
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_6
    move-object v0, v1

    goto :goto_2
.end method

.method private replaceSubString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method


# virtual methods
.method protected addParameter(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    invoke-virtual {v0, p2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParametersLength:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParametersLength:I

    return-void
.end method

.method protected clearParameters()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParameters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParametersLength:I

    return-void
.end method

.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 8

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    const/4 v1, 0x4

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->getServerURL()Ljava/lang/String;

    move-result-object v3

    iget-boolean v1, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mAddUserInfo:Z

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getSessionID()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    const-string v4, "dcgid"

    invoke-virtual {p0, v4, v0}, Lcom/dchoc/idead/servlets/ServletRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string/jumbo v0, "ver"

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->getVersion()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v0, v4}, Lcom/dchoc/idead/servlets/ServletRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "platform"

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->getPlatform()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v0, v4}, Lcom/dchoc/idead/servlets/ServletRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/dchoc/idead/servlets/ServletRequest;->createParamtersString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuffer;

    iget v5, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mParametersLength:I

    add-int/lit8 v5, v5, 0x15

    invoke-direct {v4, v5}, Ljava/lang/StringBuffer;-><init>(I)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v5, "&sig="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz v1, :cond_1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "%20"

    const-string v7, " "

    invoke-direct {p0, v0, v6, v7}, Lcom/dchoc/idead/servlets/ServletRequest;->replaceSubString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/idead/network/MD5;->create(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_1
    new-instance v1, Lcom/dchoc/toolkit/HTTPRequest;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mServiceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/dchoc/toolkit/HTTPRequest;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForWriting()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v2

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const/4 v0, 0x0

    :goto_2
    array-length v4, v3

    if-ge v0, v4, :cond_2

    aget-byte v4, v3, v0

    invoke-virtual {v2, v4}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1
    invoke-static {v2}, Lcom/dchoc/idead/network/MD5;->create(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_2
    invoke-virtual {v1, v2}, Lcom/dchoc/toolkit/HTTPRequest;->setData(Lcom/dchoc/toolkit/DChocByteArray;)V

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mState:I

    new-instance v0, Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-direct {v0}, Lcom/dchoc/toolkit/DChocHTTPConnection;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-virtual {v0, p0}, Lcom/dchoc/toolkit/DChocHTTPConnection;->setResponseListener(Lcom/dchoc/toolkit/IHTTPResponseListener;)V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/DChocHTTPConnection;->sendRequest(Lcom/dchoc/toolkit/HTTPRequest;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Request sent to "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Lcom/dchoc/toolkit/HTTPRequest;->getURL()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/servlets/ServletRequest;->debug(Ljava/lang/String;)V

    return-void

    :cond_3
    move-object v1, v0

    goto/16 :goto_0
.end method

.method public getResponse()Lcom/dchoc/toolkit/HTTPResponse;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    return-object v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mState:I

    return v0
.end method

.method public isAddingUserInfo()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mAddUserInfo:Z

    return v0
.end method

.method public isResponseRecieved()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isWaitingForResponse()Z
    .locals 2

    const/4 v0, 0x1

    iget v1, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mState:I

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public percentageDataReceived(I)V
    .locals 0

    return-void
.end method

.method public processResponse()V
    .locals 2

    const/4 v0, 0x2

    iput v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mState:I

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received response "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/HTTPResponse;->getResponseCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/servlets/ServletRequest;->debug(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/HTTPResponse;->getData()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/servlets/ServletRequest;->debug(Ljava/lang/String;)V

    :cond_0
    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mShowOffline:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/HTTPResponse;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_2

    :cond_1
    const/4 v0, 0x3

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    :cond_2
    invoke-static {p0}, Lcom/dchoc/idead/servlets/ServletsManager;->removeRequest(Lcom/dchoc/idead/servlets/ServletRequest;)V

    return-void
.end method

.method public responseCodeReceived(I)V
    .locals 0

    return-void
.end method

.method public responseReceived(Lcom/dchoc/toolkit/HTTPResponse;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    invoke-static {p0}, Lcom/dchoc/idead/servlets/ServletsManager;->processRequest(Lcom/dchoc/idead/servlets/ServletRequest;)V

    return-void
.end method

.method public setAddUserInfo(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/servlets/ServletRequest;->mAddUserInfo:Z

    return-void
.end method
