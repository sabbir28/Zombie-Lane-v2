.class public Lcom/dchoc/toolkit/AndroidAudioManager;
.super Ljava/lang/Object;


# static fields
.field private static final DEBUG_SOUND:Z

.field public static PLAY_SOUND_EFFECTS:Z

.field private static mAudioManager:Landroid/media/AudioManager;

.field private static mContext:Landroid/content/Context;

.field private static mMediaPlayer:Landroid/media/MediaPlayer;

.field private static mSoundPool:Landroid/media/SoundPool;

.field private static mSoundPoolMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/AndroidAudioManager;->PLAY_SOUND_EFFECTS:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cleanup()V
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {v0}, Landroid/media/SoundPool;->release()V

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPool:Landroid/media/SoundPool;

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPoolMap:Ljava/util/HashMap;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPoolMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_1
    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->unloadSoundEffects()V

    :cond_2
    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    :cond_3
    return-void
.end method

.method public static initSounds(Landroid/content/Context;)V
    .locals 4

    const/4 v3, 0x0

    const/4 v2, 0x3

    sput-object p0, Lcom/dchoc/toolkit/AndroidAudioManager;->mContext:Landroid/content/Context;

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v0, :cond_0

    new-instance v0, Landroid/media/SoundPool;

    invoke-direct {v0, v2, v2, v3}, Landroid/media/SoundPool;-><init>(III)V

    sput-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPool:Landroid/media/SoundPool;

    :goto_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPoolMap:Ljava/util/HashMap;

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    sput-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mAudioManager:Landroid/media/AudioManager;

    return-void

    :cond_0
    new-instance v0, Landroid/media/SoundPool;

    const/16 v1, 0x14

    invoke-direct {v0, v1, v2, v3}, Landroid/media/SoundPool;-><init>(III)V

    sput-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPool:Landroid/media/SoundPool;

    goto :goto_0
.end method

.method public static loadSounds()V
    .locals 8

    const v4, 0x7f040030

    const/high16 v7, 0x7f040000

    const/4 v6, 0x1

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPoolMap:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPool:Landroid/media/SoundPool;

    sget-object v3, Lcom/dchoc/toolkit/AndroidAudioManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v3, v4, v6}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x31

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPoolMap:Ljava/util/HashMap;

    add-int v2, v7, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPool:Landroid/media/SoundPool;

    sget-object v4, Lcom/dchoc/toolkit/AndroidAudioManager;->mContext:Landroid/content/Context;

    add-int v5, v7, v0

    invoke-virtual {v3, v4, v5, v6}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static playLoopingmusic(I)V
    .locals 5

    const/4 v4, 0x3

    const/4 v2, 0x0

    const v3, 0x3e99999a    # 0.3f

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPoolMap:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_2

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v4}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    int-to-float v0, v0

    sget-object v1, Lcom/dchoc/toolkit/AndroidAudioManager;->mContext:Landroid/content/Context;

    invoke-static {v1, p0}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v1

    sput-object v1, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    sget-object v1, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    sget-object v1, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v0, v0}, Landroid/media/MediaPlayer;->setVolume(FF)V

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v4}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    int-to-float v0, v0

    sget-object v1, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    sget-object v1, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    sub-float v2, v0, v3

    sub-float/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Landroid/media/MediaPlayer;->setVolume(FF)V

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0
.end method

.method public static playSoundEffect(II)V
    .locals 7

    const/4 v2, 0x3

    const/4 v4, 0x1

    const v6, 0x3e4ccccd    # 0.2f

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPoolMap:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-boolean v0, Lcom/dchoc/toolkit/AndroidAudioManager;->PLAY_SOUND_EFFECTS:Z

    if-eqz v0, :cond_0

    add-int/lit8 v5, p1, -0x1

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    int-to-float v0, v0

    sget-object v1, Lcom/dchoc/toolkit/AndroidAudioManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v1

    int-to-float v1, v1

    div-float v3, v0, v1

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPool:Landroid/media/SoundPool;

    sget-object v1, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPoolMap:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-float v2, v3, v6

    add-float/2addr v3, v6

    int-to-float v6, v4

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    goto :goto_0
.end method

.method public static stopAllSounds()V
    .locals 0

    return-void
.end method

.method public static stopLoopingMusic()V
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mMediaPlayer:Landroid/media/MediaPlayer;

    :cond_0
    return-void
.end method

.method public static stopSound(I)V
    .locals 3

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPoolMap:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPool:Landroid/media/SoundPool;

    sget-object v0, Lcom/dchoc/toolkit/AndroidAudioManager;->mSoundPoolMap:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/media/SoundPool;->stop(I)V

    :cond_0
    return-void
.end method
