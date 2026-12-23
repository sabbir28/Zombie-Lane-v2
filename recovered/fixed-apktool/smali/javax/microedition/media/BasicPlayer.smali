.class public Ljavax/microedition/media/BasicPlayer;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/microedition/media/Player;


# static fields
.field public static final ASSET_PATH:Ljava/lang/String; = "/assets/"

.field private static final MIDI_CONTROL:Ljava/lang/String; = "MIDIControl"

.field private static final RATE_CONTROL:Ljava/lang/String; = "RateControl"

.field private static final TEMP_DIR_NAME:Ljava/lang/String; = "_sound_data"

.field private static final VOLUME_CONTROL:Ljava/lang/String; = "VolumeControl"


# instance fields
.field private basicMIDIControl:Ljavax/microedition/media/control/BasicMIDIControl;

.field private basicRateControl:Ljavax/microedition/media/control/BasicRateControl;

.field private listener:Ljavax/microedition/media/PlayerListener;

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field private path:Ljava/lang/String;

.field private state:I

.field private tempMediaFile:Ljava/io/File;

.field private volumeControl:Ljavax/microedition/media/control/VolumeControl;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    const/4 v4, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v4, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "stream is null"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "_sound_data"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "temp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-static {v1, v2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Ljavax/microedition/media/BasicPlayer;->tempMediaFile:Ljava/io/File;

    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Ljavax/microedition/media/BasicPlayer;->tempMediaFile:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v1, 0x400

    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v0, v1, v4, v2}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    iput v4, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    iput-object v5, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    :try_start_0
    invoke-virtual {p0}, Ljavax/microedition/media/BasicPlayer;->realize()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return-void

    :catch_0
    move-exception v0

    iput v4, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    iput-object v5, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_1
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v1, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    if-nez p1, :cond_0

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "path is null"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    const-string v0, "/assets/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "/assets/"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_1
    iput-object p1, p0, Ljavax/microedition/media/BasicPlayer;->path:Ljava/lang/String;

    iput v1, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    iput-object v2, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    :try_start_0
    invoke-virtual {p0}, Ljavax/microedition/media/BasicPlayer;->realize()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    iput v1, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    iput-object v2, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_0
.end method

.method static synthetic access$002(Ljavax/microedition/media/BasicPlayer;I)I
    .locals 0

    iput p1, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    return p1
.end method

.method private addListeners()V
    .locals 2

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Ljavax/microedition/media/BasicPlayer$1;

    invoke-direct {v1, p0}, Ljavax/microedition/media/BasicPlayer$1;-><init>(Ljavax/microedition/media/BasicPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Ljavax/microedition/media/BasicPlayer$2;

    invoke-direct {v1, p0}, Ljavax/microedition/media/BasicPlayer$2;-><init>(Ljavax/microedition/media/BasicPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    return-void
.end method

.method private createPlayer()V
    .locals 1

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    :goto_0
    invoke-direct {p0}, Ljavax/microedition/media/BasicPlayer;->addListeners()V

    return-void

    :cond_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_0
.end method

.method private getMidiControl()Ljavax/microedition/media/Control;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->basicMIDIControl:Ljavax/microedition/media/control/BasicMIDIControl;

    if-nez v0, :cond_0

    new-instance v0, Ljavax/microedition/media/control/BasicMIDIControl;

    invoke-direct {v0}, Ljavax/microedition/media/control/BasicMIDIControl;-><init>()V

    iput-object v0, p0, Ljavax/microedition/media/BasicPlayer;->basicMIDIControl:Ljavax/microedition/media/control/BasicMIDIControl;

    :cond_0
    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->basicMIDIControl:Ljavax/microedition/media/control/BasicMIDIControl;

    return-object v0
.end method

.method private getRateControl()Ljavax/microedition/media/Control;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->basicRateControl:Ljavax/microedition/media/control/BasicRateControl;

    if-nez v0, :cond_0

    new-instance v0, Ljavax/microedition/media/control/BasicRateControl;

    invoke-direct {v0}, Ljavax/microedition/media/control/BasicRateControl;-><init>()V

    iput-object v0, p0, Ljavax/microedition/media/BasicPlayer;->basicRateControl:Ljavax/microedition/media/control/BasicRateControl;

    :cond_0
    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->basicRateControl:Ljavax/microedition/media/control/BasicRateControl;

    return-object v0
.end method

.method private getVolumeControl()Ljavax/microedition/media/Control;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->volumeControl:Ljavax/microedition/media/control/VolumeControl;

    if-nez v0, :cond_0

    :cond_0
    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->volumeControl:Ljavax/microedition/media/control/VolumeControl;

    return-object v0
.end method


# virtual methods
.method public addPlayerListener(Ljavax/microedition/media/PlayerListener;)V
    .locals 0

    iput-object p1, p0, Ljavax/microedition/media/BasicPlayer;->listener:Ljavax/microedition/media/PlayerListener;

    return-void
.end method

.method public close()V
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Ljavax/microedition/media/BasicPlayer;->stop()V
    :try_end_0
    .catch Ljavax/microedition/media/MediaException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    iput v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public deallocate()V
    .locals 2

    iget v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    const/16 v1, 0x190

    if-ne v0, v1, :cond_0

    :try_start_0
    invoke-virtual {p0}, Ljavax/microedition/media/BasicPlayer;->stop()V
    :try_end_0
    .catch Ljavax/microedition/media/MediaException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    const/16 v0, 0xc8

    iput v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method protected finalize()V
    .locals 1

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->tempMediaFile:Ljava/io/File;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->tempMediaFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const/4 v0, 0x0

    iput-object v0, p0, Ljavax/microedition/media/BasicPlayer;->tempMediaFile:Ljava/io/File;

    :cond_0
    return-void
.end method

.method public getContentType()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getControl(Ljava/lang/String;)Ljavax/microedition/media/Control;
    .locals 1

    const-string v0, "VolumeControl"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Ljavax/microedition/media/BasicPlayer;->getVolumeControl()Ljavax/microedition/media/Control;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "MIDIControl"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->basicMIDIControl:Ljavax/microedition/media/control/BasicMIDIControl;

    goto :goto_0

    :cond_1
    const-string v0, "RateControl"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->basicRateControl:Ljavax/microedition/media/control/BasicRateControl;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getControls()[Ljavax/microedition/media/Control;
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljavax/microedition/media/Control;

    return-object v0
.end method

.method public getDuration()J
    .locals 2

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getMediaTime()J
    .locals 2

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    return v0
.end method

.method public getTimeBase()Ljavax/microedition/media/TimeBase;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public prefetch()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/media/MediaException;
        }
    .end annotation

    const/16 v2, 0x12c

    iget v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    const/16 v1, 0x190

    if-ne v0, v1, :cond_0

    iput v2, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    :goto_0
    return-void

    :cond_0
    iget v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljavax/microedition/media/BasicPlayer;->realize()V

    :cond_1
    :try_start_0
    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    const/16 v0, 0x12c

    iput v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public realize()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/media/MediaException;
        }
    .end annotation

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    invoke-direct {p0}, Ljavax/microedition/media/BasicPlayer;->createPlayer()V

    :cond_0
    :try_start_0
    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->tempMediaFile:Ljava/io/File;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Ljavax/microedition/media/BasicPlayer;->tempMediaFile:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    iget-object v1, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    :goto_0
    const/16 v0, 0xc8

    iput v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    :goto_1
    return-void

    :cond_1
    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iget-object v1, p0, Ljavax/microedition/media/BasicPlayer;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v6

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v2

    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    iput v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    const/4 v0, 0x0

    iput-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_1
.end method

.method public removePlayerListener(Ljavax/microedition/media/PlayerListener;)V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Ljavax/microedition/media/BasicPlayer;->listener:Ljavax/microedition/media/PlayerListener;

    return-void
.end method

.method public setLoopCount(I)V
    .locals 2

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    goto :goto_0
.end method

.method public setMediaTime(J)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/media/MediaException;
        }
    .end annotation

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    long-to-int v1, p1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    return-wide p1
.end method

.method public setTimeBase(Ljavax/microedition/media/TimeBase;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/media/MediaException;
        }
    .end annotation

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public start()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/media/MediaException;
        }
    .end annotation

    const/16 v2, 0x190

    iget v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    const/16 v1, 0x12c

    if-eq v0, v1, :cond_0

    new-instance v0, Ljavax/microedition/media/MediaException;

    const-string v1, "Player can not be started; do prefetch."

    invoke-direct {v0, v1}, Ljavax/microedition/media/MediaException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    if-ne v0, v2, :cond_1

    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    iput v2, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    goto :goto_0
.end method

.method public stop()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/media/MediaException;
        }
    .end annotation

    const/16 v1, 0x12c

    iget v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    if-ne v0, v1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I

    const/16 v1, 0x190

    if-eq v0, v1, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_1
    :try_start_0
    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    const/16 v0, 0x12c

    iput v0, p0, Ljavax/microedition/media/BasicPlayer;->state:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljavax/microedition/media/MediaException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljavax/microedition/media/MediaException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
