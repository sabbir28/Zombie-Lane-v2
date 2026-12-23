.class public Lcom/dchoc/iphonewrappers/SoundsPlayer;
.super Ljava/lang/Object;


# static fields
.field private static final MAX_SOUNDS:I = 0x28

.field private static final USE_FRAMEWORK_SOUND_IMPLEMENTATION:Z

.field private static smCurrentMusic:Ljavax/microedition/media/Player;

.field private static smMusicVolume:I

.field private static smSoundCache:[Ljavax/microedition/media/Player;

.field private static smSoundEffectVolume:I

.field private static smSoundRidCache:[I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createPlayer(I)Ljavax/microedition/media/Player;
    .locals 1

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->createPlayer(I)Ljavax/microedition/media/Player;

    move-result-object v0

    return-object v0
.end method

.method public static getMusicVolume()I
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getMusicVolume()I

    move-result v0

    return v0
.end method

.method public static getSoundEffectVolume()I
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSoundEffectVolume()I

    move-result v0

    return v0
.end method

.method private static playMidi(IIII)Ljavax/microedition/media/Player;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x28

    if-ge v1, v2, :cond_0

    :try_start_0
    sget-object v2, Lcom/dchoc/iphonewrappers/SoundsPlayer;->smSoundRidCache:[I

    aget v2, v2, v1

    if-ne v2, p0, :cond_4

    sget-object v2, Lcom/dchoc/iphonewrappers/SoundsPlayer;->smSoundCache:[Ljavax/microedition/media/Player;

    aget-object v0, v2, v1

    :cond_0
    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/dchoc/iphonewrappers/SoundsPlayer;->createPlayer(I)Ljavax/microedition/media/Player;

    move-result-object v0

    if-nez p3, :cond_1

    :cond_1
    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Ljavax/microedition/media/Player;->setLoopCount(I)V

    invoke-interface {v0}, Ljavax/microedition/media/Player;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_1
    const/4 v1, 0x1

    if-ne p3, v1, :cond_3

    sput-object v0, Lcom/dchoc/iphonewrappers/SoundsPlayer;->smCurrentMusic:Ljavax/microedition/media/Player;

    :cond_3
    return-object v0

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method public static playMusic(II)V
    .locals 0

    invoke-static {p0, p1}, Lcom/dchoc/toolkit/Toolkit;->playMusic(II)V

    return-void
.end method

.method public static playSoundEffect(II)V
    .locals 0

    invoke-static {p0, p1}, Lcom/dchoc/toolkit/Toolkit;->playSoundEffect(II)V

    return-void
.end method

.method public static preloadSound(I)V
    .locals 0

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->preloadSound(I)V

    return-void
.end method

.method public static setMusicVolume(I)V
    .locals 0

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->setMusicVolume(I)V

    return-void
.end method

.method public static setSoundEffectVolume(I)V
    .locals 0

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->setSoundEffectVolume(I)V

    return-void
.end method

.method public static stopCurrentMusic()V
    .locals 0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopCurrentMusic()V

    return-void
.end method

.method private static stopMidi(Ljavax/microedition/media/Player;)V
    .locals 0

    return-void
.end method

.method public static stopMusic()V
    .locals 0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    return-void
.end method

.method public static stopSoundEffect()V
    .locals 0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    return-void
.end method
