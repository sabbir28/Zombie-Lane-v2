.class public Lcom/dchoc/IFAndroidHelper;
.super Ljava/lang/Object;


# static fields
.field public static final CALL_MIDLET_RUN_FROM_GL_VIEW_DRAW_FRAME:Z = true

.field public static final IPHONE_HEIGHT:F = 320.0f

.field public static final IPHONE_WIDTH:F = 480.0f

.field private static instance:Lcom/dchoc/IFAndroidHelper;


# instance fields
.field private actualHeight:F

.field private actualWidth:F

.field private backKeyPressValid:Z

.field private backKeyPressed:Z

.field private bmfOptions:Landroid/graphics/BitmapFactory$Options;

.field private currentActivity:Landroid/app/Activity;

.field private wasPaused:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/IFAndroidHelper;->instance:Lcom/dchoc/IFAndroidHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    const/4 v2, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/IFAndroidHelper;->bmfOptions:Landroid/graphics/BitmapFactory$Options;

    iget-object v0, p0, Lcom/dchoc/IFAndroidHelper;->bmfOptions:Landroid/graphics/BitmapFactory$Options;

    if-nez v0, :cond_0

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-object v0, p0, Lcom/dchoc/IFAndroidHelper;->bmfOptions:Landroid/graphics/BitmapFactory$Options;

    iget-object v0, p0, Lcom/dchoc/IFAndroidHelper;->bmfOptions:Landroid/graphics/BitmapFactory$Options;

    const/16 v1, 0x4000

    new-array v1, v1, [B

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inTempStorage:[B

    iget-object v0, p0, Lcom/dchoc/IFAndroidHelper;->bmfOptions:Landroid/graphics/BitmapFactory$Options;

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inInputShareable:Z

    iget-object v0, p0, Lcom/dchoc/IFAndroidHelper;->bmfOptions:Landroid/graphics/BitmapFactory$Options;

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inPurgeable:Z

    :cond_0
    return-void
.end method

.method public static getInstance()Lcom/dchoc/IFAndroidHelper;
    .locals 1

    sget-object v0, Lcom/dchoc/IFAndroidHelper;->instance:Lcom/dchoc/IFAndroidHelper;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/IFAndroidHelper;

    invoke-direct {v0}, Lcom/dchoc/IFAndroidHelper;-><init>()V

    sput-object v0, Lcom/dchoc/IFAndroidHelper;->instance:Lcom/dchoc/IFAndroidHelper;

    :cond_0
    sget-object v0, Lcom/dchoc/IFAndroidHelper;->instance:Lcom/dchoc/IFAndroidHelper;

    return-object v0
.end method


# virtual methods
.method public checkAndSetBackKeyValidity()V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/IFAndroidHelper;->backKeyPressed:Z

    iput-boolean v0, p0, Lcom/dchoc/IFAndroidHelper;->backKeyPressValid:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/IFAndroidHelper;->backKeyPressed:Z

    return-void
.end method

.method public enableWifi()V
    .locals 0

    return-void
.end method

.method public getActualHeight()F
    .locals 1

    iget v0, p0, Lcom/dchoc/IFAndroidHelper;->actualHeight:F

    return v0
.end method

.method public getActualWidth()F
    .locals 1

    iget v0, p0, Lcom/dchoc/IFAndroidHelper;->actualWidth:F

    return v0
.end method

.method public getBmpFactoryOptions()Landroid/graphics/BitmapFactory$Options;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/IFAndroidHelper;->bmfOptions:Landroid/graphics/BitmapFactory$Options;

    return-object v0
.end method

.method public getCurrentActivity()Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/IFAndroidHelper;->currentActivity:Landroid/app/Activity;

    return-object v0
.end method

.method public getCurrentApplicationInstance()Landroid/app/Application;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/IFAndroidHelper;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    return-object v0
.end method

.method public gmailAccountName()Ljava/lang/String;
    .locals 9

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/IFAndroidHelper;->currentActivity:Landroid/app/Activity;

    const-string v1, "account"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/accounts/AccountManager;

    invoke-virtual {v0}, Landroid/accounts/AccountManager;->getAccounts()[Landroid/accounts/Account;

    move-result-object v3

    const/4 v0, 0x0

    array-length v4, v3

    move v1, v2

    :goto_0
    if-ge v1, v4, :cond_0

    aget-object v5, v3, v1

    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Account Type = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v5, Landroid/accounts/Account;->type:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    iget-object v6, v5, Landroid/accounts/Account;->type:Ljava/lang/String;

    const-string v7, "com.google"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    iget-object v0, v5, Landroid/accounts/Account;->name:Ljava/lang/String;

    :cond_0
    if-nez v0, :cond_3

    const-string v0, "default"

    :cond_1
    :goto_1
    return-object v0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_1

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method public inValidateBackKeyPress()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/IFAndroidHelper;->backKeyPressValid:Z

    return-void
.end method

.method public isBackKeyPressValid()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/IFAndroidHelper;->backKeyPressValid:Z

    return v0
.end method

.method public isWiFiAvailable()Z
    .locals 8

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/IFAndroidHelper;->currentActivity:Landroid/app/Activity;

    const-string v2, "connectivity"

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/IFAndroidHelper;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v3, "wifi"

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    move v3, v1

    :goto_0
    if-ge v3, v5, :cond_1

    aget-object v1, v4, v3

    const-string v6, "isWifiApEnabled"

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x0

    :try_start_0
    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    :goto_1
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    move v2, v1

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    move v1, v2

    goto :goto_1

    :cond_1
    return v2
.end method

.method public isWifiEnabled()Z
    .locals 8

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/IFAndroidHelper;->currentActivity:Landroid/app/Activity;

    const-string/jumbo v2, "wifi"

    invoke-virtual {v0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/IFAndroidHelper;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    const-string/jumbo v3, "wifi"

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    move v3, v1

    :goto_0
    if-ge v3, v5, :cond_1

    aget-object v1, v4, v3

    const-string v6, "isWifiApEnabled"

    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x0

    :try_start_0
    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    :goto_1
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    move v2, v1

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    move v1, v2

    goto :goto_1

    :cond_1
    return v2
.end method

.method public scaleToIphoneXDimension(F)I
    .locals 2

    const/high16 v0, 0x43f00000    # 480.0f

    mul-float/2addr v0, p1

    iget v1, p0, Lcom/dchoc/IFAndroidHelper;->actualWidth:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public scaleToIphoneYDimension(F)I
    .locals 2

    const/high16 v0, 0x43a00000    # 320.0f

    mul-float/2addr v0, p1

    iget v1, p0, Lcom/dchoc/IFAndroidHelper;->actualHeight:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public scaledValueXDimension(F)I
    .locals 4

    iget v0, p0, Lcom/dchoc/IFAndroidHelper;->actualWidth:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x43f00000    # 480.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method

.method public scaledValueYDimension(F)I
    .locals 4

    iget v0, p0, Lcom/dchoc/IFAndroidHelper;->actualHeight:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x43a00000    # 320.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method

.method public setActualHeight(F)V
    .locals 0

    iput p1, p0, Lcom/dchoc/IFAndroidHelper;->actualHeight:F

    return-void
.end method

.method public setActualWidth(F)V
    .locals 0

    iput p1, p0, Lcom/dchoc/IFAndroidHelper;->actualWidth:F

    return-void
.end method

.method public setBackKeyPressed()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/IFAndroidHelper;->backKeyPressed:Z

    return-void
.end method

.method public setCurrentActivity(Landroid/app/Activity;)V
    .locals 3

    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IFAH$setCurrentActivity "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p1, p0, Lcom/dchoc/IFAndroidHelper;->currentActivity:Landroid/app/Activity;

    return-void
.end method

.method public setWasPaused(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/IFAndroidHelper;->wasPaused:Z

    return-void
.end method

.method public wasPaused()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/IFAndroidHelper;->wasPaused:Z

    return v0
.end method
