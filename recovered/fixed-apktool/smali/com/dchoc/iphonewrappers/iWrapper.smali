.class public Lcom/dchoc/iphonewrappers/iWrapper;
.super Ljava/lang/Object;


# static fields
.field private static smPreviousGCMode:I

.field private static smSoundsOn:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/iphonewrappers/iWrapper;->smSoundsOn:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static disableGarbageCollection()V
    .locals 0

    return-void
.end method

.method public static enableSoundFX(Z)V
    .locals 0

    sput-boolean p0, Lcom/dchoc/iphonewrappers/iWrapper;->smSoundsOn:Z

    return-void
.end method

.method public static playMusic(I)V
    .locals 3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getMusicVolume()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-static {p0, v1, v0, v2}, Lcom/dchoc/toolkit/Toolkit;->playMidi(IIII)Ljavax/microedition/media/Player;

    :cond_0
    return-void
.end method

.method public static playMusicNoLoop(I)V
    .locals 2

    const/4 v1, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getMusicVolume()I

    move-result v0

    if-lez v0, :cond_0

    invoke-static {p0, v1, v0, v1}, Lcom/dchoc/toolkit/Toolkit;->playMidi(IIII)Ljavax/microedition/media/Player;

    :cond_0
    return-void
.end method

.method public static playSoundFx(I)V
    .locals 3

    sget-boolean v0, Lcom/dchoc/iphonewrappers/iWrapper;->smSoundsOn:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSoundEffectVolume()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, v1, v0, v2}, Lcom/dchoc/toolkit/Toolkit;->playMidi(IIII)Ljavax/microedition/media/Player;

    :cond_0
    return-void
.end method

.method public static preloadSoundEffect(I)V
    .locals 0

    return-void
.end method

.method public static restoreGarbageCollectionMode()V
    .locals 0

    return-void
.end method

.method public static startLoadingAnim()V
    .locals 0

    return-void
.end method

.method public static stopAllSounds()V
    .locals 0

    return-void
.end method

.method public static stopLoadingAnim()V
    .locals 0

    return-void
.end method

.method public static stopMusic()V
    .locals 0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopCurrentMusic()V

    return-void
.end method
