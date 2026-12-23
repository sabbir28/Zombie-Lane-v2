.class public Lcom/dchoc/idead/Game;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/idead/FlowHandler;


# static fields
.field private static final BLANK_SCREEN_BG_COLOR:I = 0xffffff

.field private static final DCHOC_LOGO_DURATION:I = 0xbb8

.field public static final DEBUG_ZOOM:Z = false

.field public static final LANGUAGE_INDEX_ENGLISH:I = 0x0

.field public static final LANGUAGE_INDEX_FRENCH:I = 0x1

.field public static final LANGUAGE_INDEX_GERMAN:I = 0x3

.field public static final LANGUAGE_INDEX_ITALIAN:I = 0x2

.field public static final LANGUAGE_INDEX_SPANISH:I = 0x4

.field private static final LANGUAGE_UNDEFINED:I = -0x1

.field private static final RMS_SETTINGS:Ljava/lang/String; = "settings"

.field private static final TRANSITION_FADE_DURATION:I = 0x190

.field private static final USE_SPLASH:Z = true

.field private static final USE_VOLUME_SLIDERS:Z

.field private static smInstance:Lcom/dchoc/idead/Game;

.field private static smRunning:Z

.field private static smTestLoadUnloadTexture:[Lcom/dchoc/opengl/OGLTexture;

.field private static smTestLoadUnloadTextureRegion:[Lcom/dchoc/opengl/OGLRegion;

.field private static smTestTexture:Lcom/dchoc/opengl/OGLTexture;

.field private static smTestTextureIndex:I

.field private static smTestTextureRegion:Lcom/dchoc/opengl/OGLRegion;


# instance fields
.field private mApplicationControl:Lcom/dchoc/idead/ApplicationControl;

.field private mCropsAndHarvestingOn:Z

.field private mCurrentMusic:I

.field private mCurrentState:I

.field private mDChocLogo:Lcom/dchoc/spriteobject/SpriteObject;

.field private mEnergyRefillOn:Z

.field private mFadeTransitions:Z

.field private mGameEngine:Lcom/dchoc/idead/GameEngine;

.field private mLoadingBar:Lcom/dchoc/spriteobject/SpriteObject;

.field private mLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

.field private mMusicOn:Z

.field private mNeighborActionsOn:Z

.field private mPauseEventScheduled:Z

.field private mScreenTimer:I

.field private mSelectedLanguage:I

.field private mShowIntro:Z

.field private mSkipSplash:Z

.field private mSoundEffectsOn:Z

.field mState:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/idead/Game;->smTestTexture:Lcom/dchoc/opengl/OGLTexture;

    sput-object v0, Lcom/dchoc/idead/Game;->smTestLoadUnloadTexture:[Lcom/dchoc/opengl/OGLTexture;

    sput-object v0, Lcom/dchoc/idead/Game;->smTestLoadUnloadTextureRegion:[Lcom/dchoc/opengl/OGLRegion;

    sput-object v0, Lcom/dchoc/idead/Game;->smTestTextureRegion:Lcom/dchoc/opengl/OGLRegion;

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/idead/Game;->smTestTextureIndex:I

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/dchoc/idead/Game;->mCurrentMusic:I

    iput v0, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    iput v1, p0, Lcom/dchoc/idead/Game;->mState:I

    sput-boolean v1, Lcom/dchoc/idead/Game;->smRunning:Z

    return-void
.end method

.method private dumpMemory()V
    .locals 0

    return-void
.end method

.method private fadeToColor(IIILjavax/microedition/lcdui/Graphics;)V
    .locals 9

    const v8, 0xffffff

    const/4 v1, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getRenderingPlatform()Lcom/dchoc/toolkit/IRenderingPlatform;

    move-result-object v5

    invoke-interface {v5, v1, v1, v3, v4}, Lcom/dchoc/toolkit/IRenderingPlatform;->setClip(IIII)V

    mul-int/lit16 v0, p2, 0xff

    div-int/2addr v0, p3

    shl-int/lit8 v0, v0, 0x18

    and-int v2, p1, v8

    or-int/2addr v0, v2

    invoke-interface {v5, v0}, Lcom/dchoc/toolkit/IRenderingPlatform;->setColorARGB(I)V

    shr-int/lit8 v0, v3, 0x2

    rem-int v2, v3, v0

    add-int v6, v0, v2

    shr-int/lit8 v0, v4, 0x2

    rem-int v2, v4, v0

    add-int v7, v0, v2

    move v2, v1

    :goto_0
    if-ge v2, v4, :cond_1

    move v0, v1

    :goto_1
    if-ge v0, v3, :cond_0

    invoke-interface {v5, v0, v2, v6, v7}, Lcom/dchoc/toolkit/IRenderingPlatform;->fillRect(IIII)V

    add-int/2addr v0, v6

    goto :goto_1

    :cond_0
    add-int v0, v2, v7

    move v2, v0

    goto :goto_0

    :cond_1
    const/high16 v0, -0x1000000

    and-int v1, p1, v8

    or-int/2addr v0, v1

    invoke-interface {v5, v0}, Lcom/dchoc/toolkit/IRenderingPlatform;->setColorARGB(I)V

    return-void
.end method

.method private getDeviceLangauge()I
    .locals 4

    const/4 v1, 0x2

    const/4 v0, 0x0

    iget v2, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "en"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const-string v3, "de"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v0, 0x3

    goto :goto_0

    :cond_2
    const-string v3, "fr"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const-string v3, "it"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v0, v1

    goto :goto_0

    :cond_4
    const-string v1, "es"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x4

    goto :goto_0
.end method

.method public static getInstance()Lcom/dchoc/idead/Game;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/Game;->smInstance:Lcom/dchoc/idead/Game;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/idead/Game;

    invoke-direct {v0}, Lcom/dchoc/idead/Game;-><init>()V

    sput-object v0, Lcom/dchoc/idead/Game;->smInstance:Lcom/dchoc/idead/Game;

    :cond_0
    sget-object v0, Lcom/dchoc/idead/Game;->smInstance:Lcom/dchoc/idead/Game;

    return-object v0
.end method

.method public static isRunning()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/idead/Game;->smRunning:Z

    return v0
.end method

.method private loadSettings()V
    .locals 5

    const/4 v0, 0x5

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getToolkitProperty(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSelectedLanguageIndex()I

    move-result v2

    iput v2, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/dchoc/idead/Game;->getDeviceLangauge()I

    move-result v2

    iget v3, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    if-eq v2, v3, :cond_1

    iput v2, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    iget-object v2, p0, Lcom/dchoc/idead/Game;->mApplicationControl:Lcom/dchoc/idead/ApplicationControl;

    iget v3, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    invoke-interface {v2, v3}, Lcom/dchoc/idead/ApplicationControl;->setLanguage(I)V

    :cond_1
    const-string/jumbo v2, "settings"

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->readRecordByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v3

    if-eqz v3, :cond_b

    :try_start_0
    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readUnsignedByte()I

    move-result v2

    iput v2, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    iget v2, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    if-ltz v2, :cond_2

    iget v2, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getLanguageDescriptions()[[Ljava/lang/String;

    move-result-object v4

    array-length v4, v4

    if-lt v2, v4, :cond_3

    :cond_2
    const/4 v2, 0x0

    iput v2, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    :cond_3
    iget-object v2, p0, Lcom/dchoc/idead/Game;->mApplicationControl:Lcom/dchoc/idead/ApplicationControl;

    iget v4, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    invoke-interface {v2, v4}, Lcom/dchoc/idead/ApplicationControl;->setLanguage(I)V

    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/dchoc/idead/Game;->mMusicOn:Z

    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/dchoc/idead/Game;->mSoundEffectsOn:Z

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getMusicVolume()I

    move-result v4

    iget-boolean v2, p0, Lcom/dchoc/idead/Game;->mMusicOn:Z

    if-eqz v2, :cond_7

    move v2, v0

    :goto_1
    if-eq v4, v2, :cond_4

    iget-boolean v2, p0, Lcom/dchoc/idead/Game;->mMusicOn:Z

    if-eqz v2, :cond_8

    move v2, v0

    :goto_2
    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->setMusicVolume(I)V

    :cond_4
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSoundEffectVolume()I

    move-result v4

    iget-boolean v2, p0, Lcom/dchoc/idead/Game;->mSoundEffectsOn:Z

    if-eqz v2, :cond_9

    move v2, v0

    :goto_3
    if-eq v4, v2, :cond_5

    iget-boolean v2, p0, Lcom/dchoc/idead/Game;->mSoundEffectsOn:Z

    if-eqz v2, :cond_a

    :goto_4
    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->setSoundEffectVolume(I)V

    :cond_5
    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/Game;->mShowIntro:Z

    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/Game;->mCropsAndHarvestingOn:Z

    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/Game;->mNeighborActionsOn:Z

    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/Game;->mEnergyRefillOn:Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_5
    return-void

    :cond_6
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getLanguageDescriptions()[[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    iput v1, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    goto/16 :goto_0

    :cond_7
    move v2, v1

    goto :goto_1

    :cond_8
    move v2, v1

    goto :goto_2

    :cond_9
    move v2, v1

    goto :goto_3

    :cond_a
    move v0, v1

    goto :goto_4

    :cond_b
    new-instance v0, Lcom/dchoc/idead/tracking/InstallEvent;

    invoke-direct {v0}, Lcom/dchoc/idead/tracking/InstallEvent;-><init>()V

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/InstallEvent;->trackEvent()V

    invoke-direct {p0}, Lcom/dchoc/idead/Game;->saveSettings()V

    goto :goto_5

    :catch_0
    move-exception v0

    goto :goto_5
.end method

.method private saveSettings()V
    .locals 5

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForWriting()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v3

    iget v0, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mMusicOn:Z

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mSoundEffectsOn:Z

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getMusicVolume()I

    move-result v4

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mMusicOn:Z

    if-eqz v0, :cond_2

    move v0, v1

    :goto_0
    if-eq v4, v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mMusicOn:Z

    if-eqz v0, :cond_3

    move v0, v1

    :goto_1
    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->setMusicVolume(I)V

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSoundEffectVolume()I

    move-result v4

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mSoundEffectsOn:Z

    if-eqz v0, :cond_4

    move v0, v1

    :goto_2
    if-eq v4, v0, :cond_1

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mSoundEffectsOn:Z

    if-eqz v0, :cond_5

    :goto_3
    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->setSoundEffectVolume(I)V

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mShowIntro:Z

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mCropsAndHarvestingOn:Z

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mNeighborActionsOn:Z

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mEnergyRefillOn:Z

    invoke-virtual {v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    const-string/jumbo v0, "settings"

    const/4 v1, 0x1

    invoke-static {v0, v3, v1}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    return-void

    :cond_2
    move v0, v2

    goto :goto_0

    :cond_3
    move v0, v2

    goto :goto_1

    :cond_4
    move v0, v2

    goto :goto_2

    :cond_5
    move v1, v2

    goto :goto_3
.end method

.method private setSoundsEnabled(Z)V
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getMusicVolume()I

    if-eqz p1, :cond_0

    const/4 v0, 0x3

    :goto_0
    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->setSoundEffectVolume(I)V

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->setMusicVolume(I)V

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private updateMusic(IZ)V
    .locals 0

    return-void
.end method


# virtual methods
.method public controllerActivated()V
    .locals 0

    return-void
.end method

.method public cropsAndHarvestingEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mCropsAndHarvestingOn:Z

    return v0
.end method

.method public doDraw(ILjavax/microedition/lcdui/Graphics;)V
    .locals 3

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->doDraw()V

    goto :goto_0

    :pswitch_2
    const v0, 0xffffff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v2, v2, v0, v1}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mDChocLogo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    shr-int/lit8 v1, v1, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public drawLoadingScreen(I)V
    .locals 0

    invoke-static {p1}, Lcom/dchoc/DCiDead;->drawLoadingScreen(I)V

    return-void
.end method

.method public drawMenu(ILjavax/microedition/lcdui/Graphics;Lcom/dchoc/menuobject/MenuObject;)V
    .locals 0

    return-void
.end method

.method public drawPostLoadingScreenTransition(IIIILjavax/microedition/lcdui/Graphics;)V
    .locals 3

    const v2, 0xffffff

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/idead/Game;->getLoadingScreenTransitionDuration(III)I

    move-result v1

    if-eqz v0, :cond_1

    sub-int v0, v1, p4

    invoke-direct {p0, v2, v0, v1, p5}, Lcom/dchoc/idead/Game;->fadeToColor(IIILjavax/microedition/lcdui/Graphics;)V

    :goto_1
    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    if-ne p2, v0, :cond_2

    invoke-direct {p0, v2, p4, v1, p5}, Lcom/dchoc/idead/Game;->fadeToColor(IIILjavax/microedition/lcdui/Graphics;)V

    goto :goto_1

    :cond_2
    invoke-direct {p0, v2, p4, v1, p5}, Lcom/dchoc/idead/Game;->fadeToColor(IIILjavax/microedition/lcdui/Graphics;)V

    goto :goto_1
.end method

.method public drawPostStateTransition(IIIILjavax/microedition/lcdui/Graphics;Lcom/dchoc/menuobject/MenuObject;)V
    .locals 3

    const v2, 0xffffff

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    and-int/lit8 v1, p1, 0x2

    if-eqz v1, :cond_0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/idead/Game;->getStateTransitionDuration(III)I

    move-result v1

    if-eqz v0, :cond_2

    sub-int v0, v1, p4

    invoke-direct {p0, v2, v0, v1, p5}, Lcom/dchoc/idead/Game;->fadeToColor(IIILjavax/microedition/lcdui/Graphics;)V

    :goto_1
    return-void

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    invoke-direct {p0, v2, p4, v1, p5}, Lcom/dchoc/idead/Game;->fadeToColor(IIILjavax/microedition/lcdui/Graphics;)V

    goto :goto_1
.end method

.method public energyRefillEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mEnergyRefillOn:Z

    return v0
.end method

.method public evaluateBranchCondition(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public eventOccurred(II)V
    .locals 0

    return-void
.end method

.method public getCurrentState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/Game;->mState:I

    return v0
.end method

.method public getDavinciLoadingPercentage(I)I
    .locals 1

    const/16 v0, 0x4b

    return v0
.end method

.method public getGameEngine()Lcom/dchoc/idead/GameEngine;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    return-object v0
.end method

.method public getLoadingScreenTransitionDuration(III)I
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_2

    iput-boolean v0, p0, Lcom/dchoc/idead/Game;->mFadeTransitions:Z

    :cond_0
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_1

    :cond_1
    :goto_0
    return v1

    :cond_2
    if-eq p2, v0, :cond_3

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mFadeTransitions:Z

    if-nez v0, :cond_0

    :cond_3
    iput-boolean v1, p0, Lcom/dchoc/idead/Game;->mFadeTransitions:Z

    goto :goto_0
.end method

.method public getStateGroupLoadingCount(I)I
    .locals 1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :pswitch_1
    const/4 v0, 0x2

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getLoadingCount()I

    move-result v0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getStateLoadingCount(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getStateTransitionDuration(III)I
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x1

    if-nez p2, :cond_1

    iput-boolean v0, p0, Lcom/dchoc/idead/Game;->mFadeTransitions:Z

    :cond_0
    :goto_0
    return v1

    :cond_1
    if-eq p2, v0, :cond_2

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mFadeTransitions:Z

    if-nez v0, :cond_0

    :cond_2
    iput-boolean v1, p0, Lcom/dchoc/idead/Game;->mFadeTransitions:Z

    goto :goto_0
.end method

.method public init(Lcom/dchoc/idead/ApplicationControl;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    iput-object p1, p0, Lcom/dchoc/idead/Game;->mApplicationControl:Lcom/dchoc/idead/ApplicationControl;

    iput v0, p0, Lcom/dchoc/idead/Game;->mScreenTimer:I

    iput-boolean v0, p0, Lcom/dchoc/idead/Game;->mFadeTransitions:Z

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isIOS3()Z

    move-result v2

    if-nez v2, :cond_0

    move v0, v1

    :cond_0
    iput-boolean v0, p0, Lcom/dchoc/idead/Game;->mShowIntro:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/Game;->mMusicOn:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/Game;->mSoundEffectsOn:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/Game;->mCropsAndHarvestingOn:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/Game;->mNeighborActionsOn:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/Game;->mEnergyRefillOn:Z

    new-instance v0, Lcom/dchoc/idead/GameEngine;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/GameEngine;-><init>(Lcom/dchoc/idead/Game;)V

    iput-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-direct {p0}, Lcom/dchoc/idead/Game;->loadSettings()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/Game;->mCurrentMusic:I

    return-void
.end method

.method public isChildGroup(II)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isMenuNeeded(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isShowIntro()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mShowIntro:Z

    return v0
.end method

.method public keyEventOccurred(III)V
    .locals 3

    const/4 v1, 0x1

    invoke-static {p2}, Lcom/dchoc/toolkit/Toolkit;->getToolkitGameAction(I)I

    move-result v0

    if-nez p3, :cond_0

    const/16 v2, 0xc

    if-eq v0, v2, :cond_1

    :cond_0
    const/4 v0, 0x3

    if-ne p3, v0, :cond_3

    invoke-static {p2}, Lcom/dchoc/toolkit/Toolkit;->getSoftKeyType(I)I

    move-result v0

    if-nez v0, :cond_3

    :cond_1
    move v0, v1

    :goto_0
    packed-switch p1, :pswitch_data_0

    :cond_2
    :goto_1
    return-void

    :cond_3
    const/4 v0, 0x0

    goto :goto_0

    :pswitch_0
    if-eqz v0, :cond_2

    iput-boolean v1, p0, Lcom/dchoc/idead/Game;->mSkipSplash:Z

    goto :goto_1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public keyEventOccurred(IIII[C)V
    .locals 0

    return-void
.end method

.method public licenseManagerActivated()V
    .locals 0

    return-void
.end method

.method public loadState(II)V
    .locals 0

    return-void
.end method

.method public loadStateGroup(II)V
    .locals 4

    const/4 v3, 0x1

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    if-eqz p2, :cond_0

    if-ne p2, v3, :cond_0

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10016

    const/4 v2, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(IZI)V

    iput-object v0, p0, Lcom/dchoc/idead/Game;->mDChocLogo:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getState()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v0, p2}, Lcom/dchoc/idead/GameEngine;->load(I)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public logicUpdate(II)I
    .locals 4

    const/4 v0, -0x2

    const/4 v3, 0x0

    iput p1, p0, Lcom/dchoc/idead/Game;->mState:I

    const/4 v1, 0x1

    sput-boolean v1, Lcom/dchoc/idead/Game;->smRunning:Z

    iget v1, p0, Lcom/dchoc/idead/Game;->mScreenTimer:I

    add-int/2addr v1, p2

    iput v1, p0, Lcom/dchoc/idead/Game;->mScreenTimer:I

    invoke-direct {p0}, Lcom/dchoc/idead/Game;->dumpMemory()V

    iget-boolean v1, p0, Lcom/dchoc/idead/Game;->mPauseEventScheduled:Z

    if-eqz v1, :cond_0

    iput-boolean v3, p0, Lcom/dchoc/idead/Game;->mPauseEventScheduled:Z

    iget-object v1, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->setLoadAfterPause()V

    :cond_0
    packed-switch p1, :pswitch_data_0

    :goto_0
    const/4 v0, -0x1

    :goto_1
    :pswitch_0
    return v0

    :pswitch_1
    iget-boolean v1, p0, Lcom/dchoc/idead/Game;->mSkipSplash:Z

    if-nez v1, :cond_1

    iget v1, p0, Lcom/dchoc/idead/Game;->mScreenTimer:I

    const/16 v2, 0xfa0

    if-lt v1, v2, :cond_2

    :cond_1
    iput-boolean v3, p0, Lcom/dchoc/idead/Game;->mSkipSplash:Z

    iput v3, p0, Lcom/dchoc/idead/Game;->mScreenTimer:I

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/Game;->mDChocLogo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p2}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v0, p2}, Lcom/dchoc/idead/GameEngine;->logicUpdate(I)I

    move-result v0

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public memoryWarning()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->memoryWarning()V

    :cond_0
    return-void
.end method

.method public menuSetInputItem(ILcom/dchoc/menuobject/MenuObject;IILjava/lang/String;Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;II)V
    .locals 0

    return-void
.end method

.method public menuSetItem(ILcom/dchoc/menuobject/MenuObject;IILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;I)V
    .locals 0

    return-void
.end method

.method public menuSetScreen(ILcom/dchoc/menuobject/MenuObject;III)V
    .locals 0

    return-void
.end method

.method public menuSetSize(ILcom/dchoc/menuobject/MenuObject;)V
    .locals 0

    return-void
.end method

.method public menuSetSliderItem(ILcom/dchoc/menuobject/MenuObject;ILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;III)V
    .locals 0

    return-void
.end method

.method public menuSetSoftkey(ILcom/dchoc/menuobject/MenuObject;II)V
    .locals 0

    return-void
.end method

.method public menuSetStyle(ILcom/dchoc/menuobject/MenuObject;I)V
    .locals 0

    return-void
.end method

.method public menuSetSwitchItem(ILcom/dchoc/menuobject/MenuObject;ILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;[Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;I)V
    .locals 0

    return-void
.end method

.method public menuSetTitleBar(ILcom/dchoc/menuobject/MenuObject;Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V
    .locals 0

    return-void
.end method

.method public menuSetTitleBarDvc(ILcom/dchoc/menuobject/MenuObject;Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;I)V
    .locals 0

    return-void
.end method

.method public musicEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mMusicOn:Z

    return v0
.end method

.method public neighborActionsEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mNeighborActionsOn:Z

    return v0
.end method

.method public pauseGame()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/Game;->mPauseEventScheduled:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/Game;->mCurrentMusic:I

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->pauseGame()V

    :cond_0
    return-void
.end method

.method public pointerEventOccurred(IIII)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    if-nez p4, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/Game;->mSkipSplash:Z

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public processMenu(ILcom/dchoc/menuobject/MenuObject;I)V
    .locals 0

    return-void
.end method

.method public processText(III)Ljava/lang/String;
    .locals 2

    invoke-static {p2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    return-object v0
.end method

.method public resumeGame()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->resumeGame()V

    :cond_0
    return-void
.end method

.method public screenSizeChanged()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    if-eqz v0, :cond_0

    :cond_0
    return-void
.end method

.method public setCropsAndHarvesting(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/Game;->mCropsAndHarvestingOn:Z

    invoke-direct {p0}, Lcom/dchoc/idead/Game;->saveSettings()V

    return-void
.end method

.method public setEnergyRefill(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/Game;->mEnergyRefillOn:Z

    invoke-direct {p0}, Lcom/dchoc/idead/Game;->saveSettings()V

    return-void
.end method

.method public setLanguage(I)V
    .locals 2

    iput p1, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    iget v0, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSelectedLanguageIndex()I

    move-result v1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mApplicationControl:Lcom/dchoc/idead/ApplicationControl;

    iget v1, p0, Lcom/dchoc/idead/Game;->mSelectedLanguage:I

    invoke-interface {v0, v1}, Lcom/dchoc/idead/ApplicationControl;->setLanguage(I)V

    invoke-direct {p0}, Lcom/dchoc/idead/Game;->saveSettings()V

    :cond_0
    invoke-static {}, Lcom/dchoc/DCiDead;->loadActivityTexts()V

    return-void
.end method

.method public setLoading(IZ)V
    .locals 1

    if-eqz p2, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/Game;->mCurrentMusic:I

    :cond_0
    return-void
.end method

.method public setLoadingScreenTransition(IZ)V
    .locals 1

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_0

    :cond_0
    return-void
.end method

.method public setMusic(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/dchoc/idead/Game;->mMusicOn:Z

    invoke-direct {p0}, Lcom/dchoc/idead/Game;->saveSettings()V

    invoke-static {}, Lcom/dchoc/iphonewrappers/iWrapper;->stopMusic()V

    const v0, 0x7f040030

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playMusic(I)V

    return-void
.end method

.method public setNeighborActions(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/Game;->mNeighborActionsOn:Z

    invoke-direct {p0}, Lcom/dchoc/idead/Game;->saveSettings()V

    return-void
.end method

.method public setShowIntro(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/Game;->mShowIntro:Z

    invoke-direct {p0}, Lcom/dchoc/idead/Game;->saveSettings()V

    return-void
.end method

.method public setSoundEffects(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/Game;->mSoundEffectsOn:Z

    invoke-direct {p0}, Lcom/dchoc/idead/Game;->saveSettings()V

    return-void
.end method

.method public setStateTransition(IZ)V
    .locals 1

    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_0

    :cond_0
    return-void
.end method

.method public shouldStoreStateToHistory(I)Z
    .locals 1

    packed-switch p1, :pswitch_data_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :pswitch_0
    const/4 v0, 0x0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public soundEffectsEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/Game;->mSoundEffectsOn:Z

    return v0
.end method

.method public switchState(IILcom/dchoc/menuobject/MenuObject;)V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0, p2, v1}, Lcom/dchoc/idead/Game;->updateMusic(IZ)V

    iput p2, p0, Lcom/dchoc/idead/Game;->mCurrentState:I

    iget v0, p0, Lcom/dchoc/idead/Game;->mCurrentState:I

    if-nez v0, :cond_0

    sput v1, Lcom/dchoc/DCiDead;->mForceLoadingCounter:I

    sput-boolean v1, Lcom/dchoc/DCiDead;->smInitialLoading:Z

    :cond_0
    return-void
.end method

.method public touchEventOccurred(I[[I[I)V
    .locals 2

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getState()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/Game;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    invoke-virtual {v0, p2, p3}, Lcom/dchoc/idead/GameEngine;->touchEventOccurred([[I[I)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public unloadState(II)V
    .locals 0

    return-void
.end method

.method public unloadStateGroup(II)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/idead/Game;->mDChocLogo:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/Game;->mDChocLogo:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public updateLoadingScreenTransition(IIII)V
    .locals 0

    return-void
.end method

.method public updateStateTransition(IIIILcom/dchoc/menuobject/MenuObject;)V
    .locals 0

    return-void
.end method
