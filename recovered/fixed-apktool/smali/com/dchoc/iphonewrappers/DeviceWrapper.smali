.class public Lcom/dchoc/iphonewrappers/DeviceWrapper;
.super Ljava/lang/Object;


# static fields
.field public static final LOG_ASSET_LOADING:Z = true

.field public static final LOG_PACKAGE_LOADING:Z = true

.field public static final LOG_SCREEN_DIMENSIONS:Z = false

.field public static final LOG_TEXTURE_LOADING:Z = false

.field public static final TEST_TEXTURES:Z = false

.field public static final TEST_TEXTURE_LOADING_AND_UNLOADING:Z = false

.field public static final UDID_LENGTH:I = 0x28

.field private static smSupportVga:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/iphonewrappers/DeviceWrapper;->smSupportVga:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkVGASupport()V
    .locals 4

    const/4 v3, 0x1

    const-string/jumbo v0, "vga"

    const-string v1, "ipad"

    const-string/jumbo v2, "vga"

    invoke-static {v0, v2}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->containsTextInList(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    sput-boolean v3, Lcom/dchoc/iphonewrappers/DeviceWrapper;->smSupportVga:Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string/jumbo v0, "vga"

    invoke-static {v1, v0}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->containsTextInList(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    sput-boolean v3, Lcom/dchoc/iphonewrappers/DeviceWrapper;->smSupportVga:Z

    goto :goto_0
.end method

.method private static containsTextInList(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    const/4 v3, 0x1

    const/4 v2, 0x0

    if-eqz p0, :cond_0

    const-string v0, ""

    move v1, v2

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2c

    if-ne v4, v5, :cond_2

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v2, v3

    :cond_0
    :goto_1
    return v2

    :cond_1
    const-string v0, ""

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v2, v3

    goto :goto_1
.end method

.method public static getUDID()Ljava/lang/String;
    .locals 2

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-static {v0}, Lcom/dchoc/compat/Compat;->getDeviceId(Landroid/telephony/TelephonyManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public static isIOS3()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static isIPAD()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static isIPAD1()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static isIPHONE4()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static isIPOD4()Z
    .locals 1

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isIPHONE4()Z

    move-result v0

    return v0
.end method

.method public static isVGA()Z
    .locals 2

    sget-boolean v0, Lcom/dchoc/iphonewrappers/DeviceWrapper;->smSupportVga:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x320

    if-lt v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x400

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static supportsLocalNotifications()Z
    .locals 1

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isIOS3()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static supportsVideo()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static useHDGraphics()Z
    .locals 2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x400

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static useHDIngameGraphics()Z
    .locals 1

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isIPAD1()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isIPOD4()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
