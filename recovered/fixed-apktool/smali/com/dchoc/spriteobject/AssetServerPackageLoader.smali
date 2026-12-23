.class public Lcom/dchoc/spriteobject/AssetServerPackageLoader;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IHTTPResponseListener;


# static fields
.field private static final NUMBER_OF_PACKAGES:I = 0x3

.field static final PACKAGE_SUBDIRECTORY_URL:Ljava/lang/String; = "packages/"

.field public static final STEP_DOWNLOAD_FIRST_PACKAGE:I = 0x0

.field public static final STEP_DOWNLOAD_LAST_PACKAGE:I = 0x3

.field public static final SUBSTEP_DOWNLOAD:I = 0x1

.field public static final SUBSTEP_UNZIP:I = 0x3

.field public static final SUBSTEP_VERIFY_CONNECTION:I = 0x0

.field public static final SUBSTEP_WAIT:I = 0x2

.field static final TIME_OUT_PERIOD_MS:I = 0x4e20

.field public static final WAIT_FOR_PACKAGE_ERROR:I = 0x2

.field public static final WAIT_FOR_PACKAGE_SUCCESS:I = 0x0

.field public static final WAIT_FOR_PACKAGE_WAITING:I = 0x1

.field private static smBannerX:I = 0x0

.field private static smBannerY:I = 0x0

.field private static smBoxHeight:I = 0x0

.field private static smBoxULX:I = 0x0

.field private static smBoxULY:I = 0x0

.field private static smBoxWidth:I = 0x0

.field private static smCurrentPackageExpectedName:Ljava/lang/String; = null

.field public static smDownloadStep:I = 0x0

.field public static smDownloading:Z = true

.field private static smErrorOccurred:Z = false

.field private static smGotHTTPOKResponse:Z = false

.field private static smGotResponse:Z = false

.field private static smHandlingPackages:Z = false

.field private static smInstance:Lcom/dchoc/spriteobject/AssetServerPackageLoader; = null

.field public static final smLoadingBarEmptyTextureY:I = 0x19e

.field public static final smLoadingBarFullTextureY:I = 0x1cc

.field public static final smLoadingBarHeight:I = 0x2a

.field public static final smLoadingBarWidth:I = 0x200

.field private static smLoadingBarX:I = 0x0

.field private static smLoadingBarY:I = 0x0

.field private static smPackageBaseName:Ljava/lang/String; = null

.field private static smPackageExtension:Ljava/lang/String; = null

.field private static smPackageRequestTimeStamp:J = 0x0L

.field private static smPercentage:I = 0x0

.field private static smPercentageReceivedTimeStamp:J = 0x0L

.field private static smPercentageReceivedTimeWaited:J = 0x0L

.field private static smProgressPercentage:I = 0x0

.field private static smProgressToBeCompleted:I = 0x0

.field public static smScheduleDownload:Z = false

.field private static smSkip:Z = false

.field public static final smSkipButtonHeight:I = 0x40

.field public static final smSkipButtonWidth:I = 0xd9

.field private static smSkipButtonX:I = 0x0

.field private static smSkipButtonY:I = 0x0

.field public static smSubstep:I = 0x0

.field public static smTextureDownloading:Lcom/dchoc/opengl/OGLTexture; = null

.field public static smTextureDownloadingRegion:Lcom/dchoc/opengl/OGLRegion; = null

.field public static final smTextureDownloadingRegionHeight:I = 0x19c

.field public static final smTextureDownloadingWidth:I = 0x200

.field public static smTextureRegionLoadingBarEmpty:Lcom/dchoc/opengl/OGLRegion;

.field public static smTextureRegionLoadingBarFull:Lcom/dchoc/opengl/OGLRegion;

.field public static smTextureRegionSkipButton:Lcom/dchoc/opengl/OGLRegion;

.field public static smTextureSkipButton:Lcom/dchoc/opengl/OGLTexture;

.field private static smUnzippedPackageMarkerName:Ljava/lang/String;


# instance fields
.field private mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-wide/16 v4, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x0

    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smGotResponse:Z

    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smErrorOccurred:Z

    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smGotHTTPOKResponse:Z

    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkip:Z

    sput-object v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smInstance:Lcom/dchoc/spriteobject/AssetServerPackageLoader;

    new-instance v0, Ljava/lang/String;

    const-string v1, "package"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPackageBaseName:Ljava/lang/String;

    new-instance v0, Ljava/lang/String;

    const-string/jumbo v1, "unzippedPackage"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smUnzippedPackageMarkerName:Ljava/lang/String;

    new-instance v0, Ljava/lang/String;

    const-string v1, ".zip"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPackageExtension:Ljava/lang/String;

    sput v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smProgressPercentage:I

    sput v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smProgressToBeCompleted:I

    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smHandlingPackages:Z

    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smScheduleDownload:Z

    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloading:Z

    sput-object v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloading:Lcom/dchoc/opengl/OGLTexture;

    sput-object v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureSkipButton:Lcom/dchoc/opengl/OGLTexture;

    sput-object v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloadingRegion:Lcom/dchoc/opengl/OGLRegion;

    sput-object v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionLoadingBarFull:Lcom/dchoc/opengl/OGLRegion;

    sput-object v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionLoadingBarEmpty:Lcom/dchoc/opengl/OGLRegion;

    sput-object v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionSkipButton:Lcom/dchoc/opengl/OGLRegion;

    sput v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentage:I

    sput-wide v4, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentageReceivedTimeStamp:J

    sput-wide v4, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentageReceivedTimeWaited:J

    sput v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    sput v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSubstep:I

    sput-wide v4, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPackageRequestTimeStamp:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private advanceToNextPackage()V
    .locals 2

    const/16 v0, 0x14d

    sget v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    add-int/lit8 v1, v1, 0x1

    mul-int/2addr v0, v1

    invoke-static {v0}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->setPercentage(I)V

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSubstep:I

    return-void
.end method

.method public static areAssetsMissing()Z
    .locals 4

    const/4 v0, 0x1

    move v1, v0

    :goto_0
    const/4 v2, 0x3

    if-gt v1, v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smUnzippedPackageMarkerName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/iphonewrappers/FileWrapper;->fileExists(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    :goto_1
    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static drawUI()V
    .locals 5

    const/4 v4, 0x0

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBoxULX:I

    sget v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBoxULY:I

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBoxWidth:I

    sget v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBoxHeight:I

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->drawUIBox(IIII)V

    sget-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloadingRegion:Lcom/dchoc/opengl/OGLRegion;

    sget v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBannerX:I

    int-to-float v1, v1

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBannerY:I

    int-to-float v2, v2

    invoke-static {v0, v1, v2, v4, v4}, Lcom/dchoc/opengl/OGL;->drawTexture(Lcom/dchoc/opengl/OGLRegion;FFII)V

    sget-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionLoadingBarEmpty:Lcom/dchoc/opengl/OGLRegion;

    sget v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smLoadingBarX:I

    int-to-float v1, v1

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smLoadingBarY:I

    int-to-float v2, v2

    invoke-static {v0, v1, v2, v4, v4}, Lcom/dchoc/opengl/OGL;->drawTexture(Lcom/dchoc/opengl/OGLRegion;FFII)V

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentage:I

    mul-int/lit16 v0, v0, 0x200

    div-int/lit16 v0, v0, 0x3e8

    sget v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smLoadingBarX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    invoke-static {v1, v4, v0, v2}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sget-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionLoadingBarFull:Lcom/dchoc/opengl/OGLRegion;

    sget v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smLoadingBarX:I

    int-to-float v1, v1

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smLoadingBarY:I

    int-to-float v2, v2

    invoke-static {v0, v1, v2, v4, v4}, Lcom/dchoc/opengl/OGL;->drawTexture(Lcom/dchoc/opengl/OGLRegion;FFII)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v4, v4, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sget-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionSkipButton:Lcom/dchoc/opengl/OGLRegion;

    sget v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkipButtonX:I

    int-to-float v1, v1

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkipButtonY:I

    int-to-float v2, v2

    invoke-static {v0, v1, v2, v4, v4}, Lcom/dchoc/opengl/OGL;->drawTexture(Lcom/dchoc/opengl/OGLRegion;FFII)V

    return-void
.end method

.method public static drawUIBox(IIII)V
    .locals 4

    const v0, 0x888888

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    const/16 v0, 0x8

    const/4 v1, 0x6

    add-int/2addr v0, p0

    add-int/2addr v1, p1

    invoke-static {v0, v1, p2, p3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    const v0, 0x3333ff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    const v0, 0xaaaaff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColor2RGB(I)V

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/dchoc/opengl/OGL;->fillRectGradient(IIIIZ)V

    const v0, 0x444444

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    const/4 v0, 0x2

    add-int v1, p0, v0

    add-int/2addr v0, p1

    add-int/lit8 v2, p2, -0x4

    add-int/lit8 v3, p3, -0x4

    invoke-static {v1, v0, v2, v3}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    const v0, 0xffffff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    return-void
.end method

.method public static freeTexturesAndRegions()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloading:Lcom/dchoc/opengl/OGLTexture;

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureSkipButton:Lcom/dchoc/opengl/OGLTexture;

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloadingRegion:Lcom/dchoc/opengl/OGLRegion;

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionLoadingBarFull:Lcom/dchoc/opengl/OGLRegion;

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionLoadingBarEmpty:Lcom/dchoc/opengl/OGLRegion;

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionSkipButton:Lcom/dchoc/opengl/OGLRegion;

    return-void
.end method

.method public static getInstance()Lcom/dchoc/spriteobject/AssetServerPackageLoader;
    .locals 1

    sget-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smInstance:Lcom/dchoc/spriteobject/AssetServerPackageLoader;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;

    invoke-direct {v0}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;-><init>()V

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smInstance:Lcom/dchoc/spriteobject/AssetServerPackageLoader;

    :cond_0
    sget-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smInstance:Lcom/dchoc/spriteobject/AssetServerPackageLoader;

    return-object v0
.end method

.method public static getSkip()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkip:Z

    return v0
.end method

.method public static handleSkipButtonClick(II)V
    .locals 1

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkipButtonX:I

    if-le p0, v0, :cond_0

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkipButtonX:I

    add-int/lit16 v0, v0, 0xd9

    if-ge p0, v0, :cond_0

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkipButtonY:I

    if-le p1, v0, :cond_0

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkipButtonY:I

    add-int/lit8 v0, v0, 0x40

    if-ge p1, v0, :cond_0

    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->skip()V

    :cond_0
    return-void
.end method

.method public static handlingPackages()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smHandlingPackages:Z

    return v0
.end method

.method public static incrementPercentage(I)V
    .locals 1

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentage:I

    add-int/lit8 v0, v0, 0x1

    if-ge v0, p0, :cond_0

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentage:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentage:I

    :cond_0
    return-void
.end method

.method public static isAirplaneModeOn()Z
    .locals 3

    const/4 v0, 0x0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "airplane_mode_on"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static loadUITextures()V
    .locals 7

    const/16 v6, 0x2a

    const/16 v4, 0x200

    const/4 v2, 0x0

    const-string v0, "downloading_ui_all"

    invoke-static {v0, v2}, Lcom/dchoc/opengl/OGLTextureManager;->loadTexture(Ljava/lang/String;I)Lcom/dchoc/opengl/OGLTexture;

    move-result-object v0

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloading:Lcom/dchoc/opengl/OGLTexture;

    new-instance v0, Lcom/dchoc/opengl/OGLRegion;

    sget-object v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloading:Lcom/dchoc/opengl/OGLTexture;

    const/16 v5, 0x19c

    move v3, v2

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/opengl/OGLRegion;-><init>(Lcom/dchoc/opengl/OGLTexture;IIII)V

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloadingRegion:Lcom/dchoc/opengl/OGLRegion;

    new-instance v0, Lcom/dchoc/opengl/OGLRegion;

    sget-object v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloading:Lcom/dchoc/opengl/OGLTexture;

    const/16 v3, 0x1cc

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/opengl/OGLRegion;-><init>(Lcom/dchoc/opengl/OGLTexture;IIII)V

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionLoadingBarFull:Lcom/dchoc/opengl/OGLRegion;

    new-instance v0, Lcom/dchoc/opengl/OGLRegion;

    sget-object v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloading:Lcom/dchoc/opengl/OGLTexture;

    const/16 v3, 0x19e

    move v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/opengl/OGLRegion;-><init>(Lcom/dchoc/opengl/OGLTexture;IIII)V

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionLoadingBarEmpty:Lcom/dchoc/opengl/OGLRegion;

    const-string v0, "download_later_button"

    invoke-static {v0, v2}, Lcom/dchoc/opengl/OGLTextureManager;->loadTexture(Ljava/lang/String;I)Lcom/dchoc/opengl/OGLTexture;

    move-result-object v0

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureSkipButton:Lcom/dchoc/opengl/OGLTexture;

    new-instance v0, Lcom/dchoc/opengl/OGLRegion;

    sget-object v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureSkipButton:Lcom/dchoc/opengl/OGLTexture;

    const/16 v4, 0xd9

    const/16 v5, 0x40

    move v3, v2

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/opengl/OGLRegion;-><init>(Lcom/dchoc/opengl/OGLTexture;IIII)V

    sput-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureRegionSkipButton:Lcom/dchoc/opengl/OGLRegion;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x8

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x10

    const/16 v2, 0xa

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/lit16 v3, v3, -0x100

    sub-int/2addr v3, v0

    sput v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBoxULX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x8

    sub-int/2addr v3, v1

    sput v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBoxULY:I

    mul-int/lit8 v0, v0, 0x2

    add-int/lit16 v0, v0, 0x200

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBoxWidth:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/lit16 v0, v0, -0x100

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBannerX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x8

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBannerY:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/lit16 v0, v0, -0x100

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smLoadingBarX:I

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBannerY:I

    add-int/lit16 v0, v0, 0x19c

    add-int/2addr v0, v2

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smLoadingBarY:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/lit16 v0, v0, 0x100

    add-int/lit16 v0, v0, -0xd9

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkipButtonX:I

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smLoadingBarY:I

    add-int/lit8 v0, v0, 0x2a

    add-int/2addr v0, v2

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkipButtonY:I

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkipButtonY:I

    add-int/lit8 v0, v0, 0x40

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBannerY:I

    sub-int/2addr v0, v2

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smBoxHeight:I

    return-void
.end method

.method public static setMinPercentage(I)V
    .locals 1

    sget v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentage:I

    if-ge v0, p0, :cond_0

    sput p0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentage:I

    :cond_0
    return-void
.end method

.method public static setPercentage(I)V
    .locals 0

    sput p0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentage:I

    return-void
.end method

.method public static skip()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkip:Z

    invoke-static {}, Lcom/dchoc/toolkit/DChocHTTPConnection;->cancelCurrentRequest()V

    return-void
.end method


# virtual methods
.method public downloadAndUnpackPackages()Z
    .locals 7

    const/4 v6, 0x3

    const/4 v1, 0x0

    const/4 v0, 0x1

    const/16 v2, 0x14d

    sget v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    add-int/lit8 v3, v3, 0x1

    mul-int/2addr v3, v2

    sget v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    mul-int/2addr v2, v3

    invoke-static {v2}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->setMinPercentage(I)V

    sget-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkip:Z

    if-eqz v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->areAssetsMissing()Z

    move-result v2

    if-eqz v2, :cond_0

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    if-ltz v2, :cond_2

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    if-gt v2, v6, :cond_2

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    add-int/lit8 v2, v2, 0x0

    add-int/lit8 v2, v2, 0x1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPackageBaseName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPackageExtension:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smUnzippedPackageMarkerName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget v4, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSubstep:I

    packed-switch v4, :pswitch_data_0

    :cond_2
    :goto_1
    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    if-gt v2, v6, :cond_0

    move v0, v1

    goto :goto_0

    :pswitch_0
    sput v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSubstep:I

    goto :goto_1

    :pswitch_1
    invoke-static {v2}, Lcom/dchoc/iphonewrappers/FileWrapper;->fileExists(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-direct {p0}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->advanceToNextPackage()V

    move v0, v1

    goto :goto_0

    :cond_3
    invoke-static {v3}, Lcom/dchoc/iphonewrappers/FileWrapper;->fileExists(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {p0, v3}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->getPackage(Ljava/lang/String;)Z

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSubstep:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSubstep:I

    goto :goto_1

    :cond_4
    invoke-static {v2}, Lcom/dchoc/iphonewrappers/FileWrapper;->fileExists(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    sput v6, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSubstep:I

    goto :goto_1

    :pswitch_2
    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->isAirplaneModeOn()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->waitForPackage()I

    move-result v2

    packed-switch v2, :pswitch_data_1

    goto :goto_1

    :pswitch_3
    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSubstep:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSubstep:I

    goto :goto_1

    :pswitch_4
    invoke-direct {p0}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->advanceToNextPackage()V

    goto :goto_1

    :pswitch_5
    sget-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkip:Z

    if-nez v2, :cond_2

    const-wide/16 v2, 0xc8

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    goto :goto_1

    :pswitch_6
    invoke-static {v2}, Lcom/dchoc/iphonewrappers/FileWrapper;->fileExists(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {v3}, Lcom/dchoc/iphonewrappers/FileWrapper;->fileExists(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0, v3}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->unpackZipFile(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-static {v3}, Lcom/dchoc/iphonewrappers/FileWrapper;->deleteFile(Ljava/lang/String;)Z

    const/4 v3, 0x7

    new-array v3, v3, [B

    const/4 v4, 0x0

    const/16 v5, 0x6d

    aput-byte v5, v3, v4

    const/4 v4, 0x1

    const/16 v5, 0x61

    aput-byte v5, v3, v4

    const/4 v4, 0x2

    const/16 v5, 0x72

    aput-byte v5, v3, v4

    const/4 v4, 0x3

    const/16 v5, 0x6b

    aput-byte v5, v3, v4

    const/4 v4, 0x4

    const/16 v5, 0x65

    aput-byte v5, v3, v4

    const/4 v4, 0x5

    const/16 v5, 0x72

    aput-byte v5, v3, v4

    const/4 v4, 0x6

    const/4 v5, 0x0

    aput-byte v5, v3, v4

    invoke-static {v2, v3}, Lcom/dchoc/iphonewrappers/FileWrapper;->saveFile(Ljava/lang/String;[B)Z

    invoke-direct {p0}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->advanceToNextPackage()V

    :goto_2
    monitor-exit p0

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_5
    :try_start_2
    invoke-static {v3}, Lcom/dchoc/iphonewrappers/FileWrapper;->deleteFile(Ljava/lang/String;)Z

    const/4 v2, 0x0

    sput v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSubstep:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :cond_6
    invoke-direct {p0}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->advanceToNextPackage()V

    goto/16 :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_5
        :pswitch_4
    .end packed-switch
.end method

.method public getPackage(Ljava/lang/String;)Z
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->getAssetServerURL()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "packages/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object p1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smCurrentPackageExpectedName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->requestURL(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPackageRequestTimeStamp:J

    const/4 v0, 0x1

    return v0
.end method

.method public percentageDataReceived(I)V
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentageReceivedTimeStamp:J

    const/16 v0, 0x14d

    mul-int v1, p1, v0

    div-int/lit8 v1, v1, 0x64

    sget v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloadStep:I

    mul-int/2addr v0, v2

    add-int/2addr v0, v1

    invoke-static {v0}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->setMinPercentage(I)V

    return-void
.end method

.method public requestURL(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smGotResponse:Z

    sput-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smErrorOccurred:Z

    sput-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smGotHTTPOKResponse:Z

    new-instance v0, Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-direct {v0}, Lcom/dchoc/toolkit/DChocHTTPConnection;-><init>()V

    iput-object v0, p0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    iget-object v0, p0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    sget-object v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smInstance:Lcom/dchoc/spriteobject/AssetServerPackageLoader;

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/DChocHTTPConnection;->setResponseListener(Lcom/dchoc/toolkit/IHTTPResponseListener;)V

    new-instance v0, Lcom/dchoc/toolkit/HTTPRequest;

    invoke-direct {v0, p1}, Lcom/dchoc/toolkit/HTTPRequest;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->mConnection:Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-virtual {v1, v0}, Lcom/dchoc/toolkit/DChocHTTPConnection;->sendRequest(Lcom/dchoc/toolkit/HTTPRequest;)V

    return-void
.end method

.method public responseCodeReceived(I)V
    .locals 1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smGotHTTPOKResponse:Z

    :cond_0
    return-void
.end method

.method public responseReceived(Lcom/dchoc/toolkit/HTTPResponse;)V
    .locals 3

    const/4 v2, 0x1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/HTTPResponse;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/HTTPResponse;->getData()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkip:Z

    if-nez v1, :cond_0

    sget-object v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smCurrentPackageExpectedName:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v0

    invoke-static {v1, v0}, Lcom/dchoc/iphonewrappers/FileWrapper;->saveFile(Ljava/lang/String;[B)Z

    :goto_0
    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smGotResponse:Z

    :goto_1
    return-void

    :cond_0
    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smErrorOccurred:Z

    goto :goto_0

    :cond_1
    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smErrorOccurred:Z

    goto :goto_1
.end method

.method public unpackZipFile(Ljava/lang/String;)Z
    .locals 8

    const/4 v1, 0x0

    const/4 v0, 0x1

    invoke-static {p1}, Lcom/dchoc/iphonewrappers/FileWrapper;->loadFile(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v2

    new-instance v3, Ljava/util/zip/ZipInputStream;

    new-instance v4, Ljava/io/BufferedInputStream;

    invoke-direct {v4, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_2

    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v5, 0x1000

    new-array v5, v5, [B

    :goto_1
    invoke-virtual {v3, v5}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_1

    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_1
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move v0, v1

    :goto_2
    return v0

    :cond_1
    :try_start_2
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    array-length v5, v4

    if-lez v5, :cond_0

    invoke-static {v2}, Lcom/dchoc/iphonewrappers/FileWrapper;->toFileSystemHierarchyPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "AssetServerPackageLoader.unpackZipFile file "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    array-length v7, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " bytes"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {v2, v4}, Lcom/dchoc/iphonewrappers/FileWrapper;->saveFile(Ljava/lang/String;[B)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    :goto_3
    throw v0

    :cond_2
    :try_start_4
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_2

    :catch_1
    move-exception v1

    goto :goto_2

    :catch_2
    move-exception v0

    move v0, v1

    goto :goto_2

    :catch_3
    move-exception v1

    goto :goto_3
.end method

.method public waitForPackage()I
    .locals 11

    const-wide/16 v9, 0x4e20

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPackageRequestTimeStamp:J

    sub-long/2addr v3, v5

    sget-wide v5, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentageReceivedTimeStamp:J

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentageReceivedTimeStamp:J

    sub-long/2addr v5, v7

    sput-wide v5, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentageReceivedTimeWaited:J

    :cond_0
    cmp-long v0, v3, v9

    if-lez v0, :cond_1

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smGotHTTPOKResponse:Z

    if-eqz v0, :cond_2

    :cond_1
    sget-wide v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smPercentageReceivedTimeWaited:J

    cmp-long v0, v3, v9

    if-lez v0, :cond_3

    :cond_2
    move v0, v2

    :goto_0
    sget-boolean v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkip:Z

    if-nez v3, :cond_4

    sget-boolean v3, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smGotResponse:Z

    if-nez v3, :cond_4

    if-nez v0, :cond_4

    :goto_1
    return v2

    :cond_3
    move v0, v1

    goto :goto_0

    :cond_4
    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smGotResponse:Z

    if-eqz v0, :cond_5

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smErrorOccurred:Z

    if-nez v0, :cond_5

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smSkip:Z

    if-nez v0, :cond_5

    :goto_2
    if-eqz v2, :cond_6

    move v2, v1

    goto :goto_1

    :cond_5
    move v2, v1

    goto :goto_2

    :cond_6
    const/4 v2, 0x2

    goto :goto_1
.end method
