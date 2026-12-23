.class public Lcom/dchoc/toolkit/FreeTrial;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/ILicenseManager;
.implements Ljava/lang/Runnable;


# static fields
.field private static final RECORD_STORE_NAME:Ljava/lang/String; = "pc"

.field private static final SCREEN_COUNT:I = 0x3

.field private static final SCREEN_DEMO_END:I = 0x1

.field private static final SCREEN_DEMO_START:I = 0x0

.field private static final SCREEN_GET_THE_GAME:I = 0x2

.field private static final URL_NO_LINK:Ljava/lang/String; = "nolink"

.field private static sm_licenseManager:Lcom/dchoc/toolkit/ILicenseManager;


# instance fields
.field private m_currentMenu:Lcom/dchoc/toolkit/IMenu;

.field private m_currentScreen:I

.field private m_demoTime:I

.field private m_demoTimeLimit:I

.field private m_exitApp:Z

.field private m_iconImageArray:[Ljavax/microedition/lcdui/Image;

.field private m_menus:[Lcom/dchoc/toolkit/IMenu;

.field private m_playCount:I

.field private m_playCountLimit:I

.field private m_running:Z

.field private m_threadDone:Z

.field private m_timerRunning:Z

.field private m_url:Ljava/lang/String;

.field private m_useBrowser:Z

.field private m_useDemo:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentScreen:I

    const/16 v0, 0xa

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getToolkitProperty(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_url:Ljava/lang/String;

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_url:Ljava/lang/String;

    if-eqz v0, :cond_2

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useDemo:Z

    const-string v0, "nolink"

    iget-object v3, p0, Lcom/dchoc/toolkit/FreeTrial;->m_url:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useBrowser:Z

    const/16 v0, 0xb

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getToolkitProperty(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    iput v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_demoTimeLimit:I

    :cond_0
    const/16 v0, 0xc

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getToolkitProperty(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCountLimit:I

    iget v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCountLimit:I

    if-eqz v0, :cond_1

    const-string v0, "pc"

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->readRecord(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_4

    aget-byte v3, v0, v2

    iput v3, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCount:I

    :goto_2
    iget v3, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCount:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCount:I

    iget v3, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCount:I

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    const-string v2, "pc"

    invoke-static {v2, v0, v1}, Lcom/dchoc/toolkit/Toolkit;->writeRecord(Ljava/lang/String;[BI)V

    iget v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCount:I

    iget v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCountLimit:I

    if-le v0, v2, :cond_1

    iput v1, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentScreen:I

    :cond_1
    return-void

    :cond_2
    move v0, v2

    goto :goto_0

    :cond_3
    move v0, v2

    goto :goto_1

    :cond_4
    new-array v0, v1, [B

    goto :goto_2
.end method

.method public static getLicenseManager()Lcom/dchoc/toolkit/ILicenseManager;
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/FreeTrial;->sm_licenseManager:Lcom/dchoc/toolkit/ILicenseManager;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/toolkit/FreeTrial;

    invoke-direct {v0}, Lcom/dchoc/toolkit/FreeTrial;-><init>()V

    sput-object v0, Lcom/dchoc/toolkit/FreeTrial;->sm_licenseManager:Lcom/dchoc/toolkit/ILicenseManager;

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/FreeTrial;->sm_licenseManager:Lcom/dchoc/toolkit/ILicenseManager;

    return-object v0
.end method


# virtual methods
.method public doDraw(Ljavax/microedition/lcdui/Graphics;)V
    .locals 2

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useDemo:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    invoke-interface {v0, p1, v1, v1}, Lcom/dchoc/toolkit/IMenu;->doDraw(Ljavax/microedition/lcdui/Graphics;II)V

    goto :goto_0
.end method

.method public endDemo()V
    .locals 2

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentScreen:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_timerRunning:Z

    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/DChocMIDlet;->appEventOccurred(I)V

    return-void
.end method

.method public getLicenseManagerMenuItemLabel()Ljava/lang/String;
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useDemo:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/16 v0, 0x2f

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public getLicenseManagerMenuItemPosition()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getLicenseMode()I
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useDemo:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x2

    goto :goto_0
.end method

.method public initMenus()V
    .locals 11

    const/4 v4, 0x0

    const/16 v10, 0x2f

    const/4 v9, 0x2

    const/4 v5, 0x0

    const/4 v1, 0x1

    invoke-static {v10}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    iget v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCountLimit:I

    if-lez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v10}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCountLimit:I

    iget v8, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCount:I

    sub-int/2addr v7, v8

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    invoke-static {v2, v3}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCount:I

    iget v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCountLimit:I

    if-le v0, v2, :cond_2

    invoke-static {v10}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    iget-boolean v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useBrowser:Z

    if-eqz v2, :cond_4

    const/16 v2, 0x18

    invoke-static {v2, v10, v4, v5}, Lcom/dchoc/toolkit/Toolkit;->createSoftKey(IILjavax/microedition/lcdui/Image;I)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v10}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    move-object v7, v2

    :goto_1
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/dchoc/toolkit/IMenu;

    iput-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    invoke-static {v10}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v8

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocMIDlet;->getNewMenuObject()Lcom/dchoc/toolkit/IMenu;

    move-result-object v2

    aput-object v2, v0, v5

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v5

    invoke-interface {v0, v1, v9, v5}, Lcom/dchoc/toolkit/IMenu;->setScreen(III)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v5

    invoke-interface {v0, v8, v4, v1}, Lcom/dchoc/toolkit/IMenu;->setTitleBar(Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v5

    move v2, v1

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v5

    invoke-interface {v0, v1, v5}, Lcom/dchoc/toolkit/IMenu;->setSoftkey(II)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v5

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    invoke-interface {v0, v2, v3}, Lcom/dchoc/toolkit/IMenu;->setSize(II)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocMIDlet;->getNewMenuObject()Lcom/dchoc/toolkit/IMenu;

    move-result-object v2

    aput-object v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v1

    invoke-interface {v0, v1, v9, v5}, Lcom/dchoc/toolkit/IMenu;->setScreen(III)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v1

    invoke-interface {v0, v8, v4, v1}, Lcom/dchoc/toolkit/IMenu;->setTitleBar(Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v1

    move v2, v1

    move-object v3, v7

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useBrowser:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v1

    const/16 v2, 0x18

    invoke-interface {v0, v2, v5}, Lcom/dchoc/toolkit/IMenu;->setSoftkey(II)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v1

    const/4 v2, 0x6

    invoke-interface {v0, v2, v1}, Lcom/dchoc/toolkit/IMenu;->setSoftkey(II)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    invoke-interface {v0, v2, v3}, Lcom/dchoc/toolkit/IMenu;->setSize(II)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocMIDlet;->getNewMenuObject()Lcom/dchoc/toolkit/IMenu;

    move-result-object v2

    aput-object v2, v0, v9

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v9

    invoke-interface {v0, v1, v9, v5}, Lcom/dchoc/toolkit/IMenu;->setScreen(III)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v9

    invoke-interface {v0, v8, v4, v1}, Lcom/dchoc/toolkit/IMenu;->setTitleBar(Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v9

    move v2, v1

    move-object v3, v6

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useBrowser:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v9

    const/16 v2, 0x18

    invoke-interface {v0, v2, v5}, Lcom/dchoc/toolkit/IMenu;->setSoftkey(II)V

    :cond_1
    iget v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCount:I

    iget v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCountLimit:I

    if-le v0, v2, :cond_5

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v9

    const/4 v2, 0x6

    invoke-interface {v0, v2, v1}, Lcom/dchoc/toolkit/IMenu;->setSoftkey(II)V

    :goto_2
    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v9

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/dchoc/toolkit/IMenu;->setSize(II)V

    return-void

    :cond_2
    invoke-static {v10}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_3
    invoke-static {v10}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_4
    invoke-static {v10}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v6, v2

    move-object v7, v0

    goto/16 :goto_1

    :cond_5
    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    aget-object v0, v0, v9

    const/4 v2, 0x5

    invoke-interface {v0, v2, v1}, Lcom/dchoc/toolkit/IMenu;->setSoftkey(II)V

    goto :goto_2
.end method

.method public keyEventOccurred(II)V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useDemo:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_exitApp:Z

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    invoke-interface {v0, p1, p2}, Lcom/dchoc/toolkit/IMenu;->keyEventOccurred(II)V

    goto :goto_0
.end method

.method public logicUpdate(I)I
    .locals 7

    const/4 v6, 0x0

    const/4 v1, 0x4

    const/4 v0, 0x0

    const/4 v5, 0x1

    iget-boolean v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useDemo:Z

    if-nez v2, :cond_1

    const/4 v0, 0x2

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-boolean v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_exitApp:Z

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    if-nez v2, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/toolkit/FreeTrial;->initMenus()V

    :cond_2
    iget-object v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    iget-object v3, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    iget v4, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentScreen:I

    aget-object v3, v3, v4

    if-eq v2, v3, :cond_6

    :cond_3
    iget-object v1, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    iget v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentScreen:I

    aget-object v1, v1, v2

    iput-object v1, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    iget-object v1, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    invoke-interface {v1}, Lcom/dchoc/toolkit/IMenu;->setVisible()V

    move v1, v0

    :goto_1
    if-eqz v1, :cond_4

    iput v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentScreen:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->removeAllSoftKeys()V

    iput-object v6, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    iput-object v6, p0, Lcom/dchoc/toolkit/FreeTrial;->m_menus:[Lcom/dchoc/toolkit/IMenu;

    :cond_4
    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_exitApp:Z

    if-eqz v0, :cond_5

    :try_start_0
    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/dchoc/toolkit/DChocMIDlet;->destroyApp(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    :goto_2
    move v0, v1

    goto :goto_0

    :cond_6
    iget-object v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    invoke-interface {v2, p1}, Lcom/dchoc/toolkit/IMenu;->logicUpdate(I)[I

    move-result-object v2

    if-eqz v2, :cond_a

    aget v3, v2, v5

    if-ne v3, v5, :cond_7

    iput-boolean v5, p0, Lcom/dchoc/toolkit/FreeTrial;->m_timerRunning:Z

    goto :goto_1

    :cond_7
    aget v3, v2, v5

    const/16 v4, 0x18

    if-ne v3, v4, :cond_8

    iget-object v1, p0, Lcom/dchoc/toolkit/FreeTrial;->m_url:Ljava/lang/String;

    invoke-static {v1}, Lcom/dchoc/toolkit/DChocMIDlet;->openBrowser(Ljava/lang/String;)Z

    iput-boolean v5, p0, Lcom/dchoc/toolkit/FreeTrial;->m_exitApp:Z

    move v1, v0

    goto :goto_1

    :cond_8
    aget v3, v2, v5

    const/4 v4, 0x5

    if-ne v3, v4, :cond_9

    iput-boolean v5, p0, Lcom/dchoc/toolkit/FreeTrial;->m_timerRunning:Z

    goto :goto_1

    :cond_9
    aget v1, v2, v5

    const/4 v2, 0x6

    if-ne v1, v2, :cond_a

    iput-boolean v5, p0, Lcom/dchoc/toolkit/FreeTrial;->m_exitApp:Z

    :cond_a
    move v1, v0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_2
.end method

.method public pointerEventOccurred(III)V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useDemo:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_exitApp:Z

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentMenu:Lcom/dchoc/toolkit/IMenu;

    invoke-interface {v0, p1, p2, p3}, Lcom/dchoc/toolkit/IMenu;->pointerEventOccurred(III)V

    goto :goto_0
.end method

.method public run()V
    .locals 0

    return-void
.end method

.method public setState(I)Z
    .locals 4

    const/4 v3, 0x2

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-boolean v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_useDemo:Z

    if-nez v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    if-ne p1, v3, :cond_3

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->enableWritingToRecordStore(Z)V

    iget v2, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCount:I

    iget v3, p0, Lcom/dchoc/toolkit/FreeTrial;->m_playCountLimit:I

    if-le v2, v3, :cond_2

    iput v1, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentScreen:I

    :goto_1
    move v0, v1

    goto :goto_0

    :cond_2
    iput v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentScreen:I

    goto :goto_1

    :cond_3
    const/4 v2, 0x4

    if-ne p1, v2, :cond_0

    iput-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_timerRunning:Z

    iput v3, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentScreen:I

    move v0, v1

    goto :goto_0
.end method

.method public updateTimer(I)V
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_timerRunning:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_demoTimeLimit:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_demoTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_demoTime:I

    iget v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_demoTime:I

    iget v1, p0, Lcom/dchoc/toolkit/FreeTrial;->m_demoTimeLimit:I

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_currentScreen:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/toolkit/FreeTrial;->m_timerRunning:Z

    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/DChocMIDlet;->appEventOccurred(I)V

    :cond_0
    return-void
.end method
