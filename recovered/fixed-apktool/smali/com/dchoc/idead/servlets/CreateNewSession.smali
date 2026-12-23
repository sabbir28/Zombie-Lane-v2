.class public Lcom/dchoc/idead/servlets/CreateNewSession;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_SESSION_ID:Ljava/lang/String; = "sessionId"

.field public static final ELEMENT_USER_ID:Ljava/lang/String; = "dcgId"

.field private static smShowOfflineMode:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    const-string v0, "CreateNewSession"

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;-><init>(Ljava/lang/String;Z)V

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/servlets/CreateNewSession;->setAddUserInfo(Z)V

    sput v1, Lcom/dchoc/idead/servlets/CreateNewSession;->smShowOfflineMode:I

    return-void
.end method

.method public static showOfflineMode()Z
    .locals 2

    const/4 v0, 0x1

    sget v1, Lcom/dchoc/idead/servlets/CreateNewSession;->smShowOfflineMode:I

    if-ne v1, v0, :cond_0

    const/4 v1, -0x1

    sput v1, Lcom/dchoc/idead/servlets/CreateNewSession;->smShowOfflineMode:I

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "dcgId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    :cond_0
    invoke-virtual {v0, p3}, Lcom/dchoc/idead/player/Profile;->setUserID(Ljava/lang/String;)V

    invoke-static {p3}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->setUserID(Ljava/lang/String;)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->setUserCookie:Z

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "dcgid"

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->setUserCookies(Ljava/util/Map;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/DCiDead;->setUserCookie:Z

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->setGetAccountInformation()V

    :cond_2
    :goto_0
    return-void

    :cond_3
    const-string v0, "Failed to set player user ID!"

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->debug(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const-string/jumbo v0, "sessionId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/dchoc/idead/GameEngine;->setSessionID(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public init()V
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/CreateNewSession;->clearParameters()V

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->getUDID()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pid"

    const-string v2, "4"

    invoke-virtual {p0, v1, v2}, Lcom/dchoc/idead/servlets/CreateNewSession;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "puid"

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v1, "token"

    invoke-static {v0}, Lcom/dchoc/idead/network/MD5;->create(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/idead/network/Base64;->encode([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public processResponse()V
    .locals 2

    invoke-super {p0}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->processResponse()V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/CreateNewSession;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/HTTPResponse;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_0

    sget v0, Lcom/dchoc/idead/servlets/CreateNewSession;->smShowOfflineMode:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    sput v0, Lcom/dchoc/idead/servlets/CreateNewSession;->smShowOfflineMode:I

    :cond_0
    return-void
.end method
