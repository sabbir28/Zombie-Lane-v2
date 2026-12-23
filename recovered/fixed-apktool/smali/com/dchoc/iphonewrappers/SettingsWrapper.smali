.class public Lcom/dchoc/iphonewrappers/SettingsWrapper;
.super Ljava/lang/Object;


# static fields
.field public static final ANDROID_PLATFORM:Ljava/lang/String; = "4"

.field public static final ASSET_SERVER_FETCH_ZIPPED_PACKAGES_ON_STARTUP:Z = true

.field public static final ENV_AWS:I = 0x1

.field public static final ENV_DEV:I = 0x0

.field public static final ENV_PROD:I = 0x2

.field public static final INVALID_VERSION:I = -0x1

.field private static smAssetServerURL:Ljava/lang/String;

.field private static smEnvironment:I

.field private static smPlatform:Ljava/lang/String;

.field private static smServerURL:Ljava/lang/String;

.field private static smVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAssetServerURL()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smAssetServerURL:Ljava/lang/String;

    return-object v0
.end method

.method public static getEnvironment()I
    .locals 1

    sget v0, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smEnvironment:I

    return v0
.end method

.method public static getPlatform()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smPlatform:Ljava/lang/String;

    return-object v0
.end method

.method public static getServerURL()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smServerURL:Ljava/lang/String;

    return-object v0
.end method

.method public static getVersion()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smVersion:Ljava/lang/String;

    return-object v0
.end method

.method public static init()V
    .locals 5

    const/4 v4, 0x2

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smEnvironment:I

    const-string v1, "http://192.168.1.36:80/"

    sput-object v1, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smServerURL:Ljava/lang/String;

    const-string v1, "http://192.168.1.36:80/"

    sput-object v1, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smAssetServerURL:Ljava/lang/String;

    const-string v1, "http://192.168.1.36:80/"

    sput-object v1, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smServerURL:Ljava/lang/String;

    sget-object v1, Lcom/dchoc/DCiDead;->CURRENT_VERSION:Ljava/lang/String;

    :goto_0
    if-ge v0, v4, :cond_0

    const-string v2, "."

    const-string v3, "_"

    invoke-static {v1, v2, v3}, Lcom/dchoc/toolkit/Toolkit;->replaceSubstring(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    sput-object v1, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smVersion:Ljava/lang/String;

    new-instance v0, Ljava/lang/String;

    const-string v1, "4"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smPlatform:Ljava/lang/String;

    sget v0, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smEnvironment:I

    if-ne v0, v4, :cond_1

    const-string v0, "http://crm.digitalchocolate.online/dead/"

    sput-object v0, Lcom/dchoc/iphonewrappers/SettingsWrapper;->smAssetServerURL:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public static openAppStore()V
    .locals 0

    return-void
.end method

.method public static parseVersion(Ljava/lang/String;)I
    .locals 4

    const/4 v1, -0x1

    if-nez p0, :cond_0

    move v0, v1

    :goto_0
    return v0

    :cond_0
    new-instance v2, Ljava/lang/StringBuffer;

    const/4 v0, 0x3

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-nez v0, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_0
.end method

.method public static setUserID(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
