.class public Ljavax/microedition/media/control/BasicVolumeControl;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/microedition/media/control/VolumeControl;


# static fields
.field private static final MMAPI_MAX_VOLUME:D = 100.0

.field private static final MMAPI_MIN_VOLUME:I


# instance fields
.field private androidMaxVolume:I

.field private audioManager:Landroid/media/AudioManager;

.field private level:I

.field private scale:D


# direct methods
.method public constructor <init>()V
    .locals 4

    const/4 v3, 0x3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Ljavax/microedition/media/control/BasicVolumeControl;->audioManager:Landroid/media/AudioManager;

    iget-object v0, p0, Ljavax/microedition/media/control/BasicVolumeControl;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    iput v0, p0, Ljavax/microedition/media/control/BasicVolumeControl;->androidMaxVolume:I

    iget-object v0, p0, Ljavax/microedition/media/control/BasicVolumeControl;->audioManager:Landroid/media/AudioManager;

    iget v1, p0, Ljavax/microedition/media/control/BasicVolumeControl;->androidMaxVolume:I

    const/4 v2, 0x0

    invoke-virtual {v0, v3, v1, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    iget v2, p0, Ljavax/microedition/media/control/BasicVolumeControl;->androidMaxVolume:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    iput-wide v0, p0, Ljavax/microedition/media/control/BasicVolumeControl;->scale:D

    return-void
.end method


# virtual methods
.method public getLevel()I
    .locals 1

    iget v0, p0, Ljavax/microedition/media/control/BasicVolumeControl;->level:I

    return v0
.end method

.method public isMuted()Z
    .locals 2

    iget-object v0, p0, Ljavax/microedition/media/control/BasicVolumeControl;->audioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setLevel(I)I
    .locals 4

    if-ltz p1, :cond_0

    int-to-double v0, p1

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_0

    int-to-double v0, p1

    iget-wide v2, p0, Ljavax/microedition/media/control/BasicVolumeControl;->scale:D

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    iget-object v1, p0, Ljavax/microedition/media/control/BasicVolumeControl;->audioManager:Landroid/media/AudioManager;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Landroid/media/AudioManager;->setStreamVolume(III)V

    iput p1, p0, Ljavax/microedition/media/control/BasicVolumeControl;->level:I

    :cond_0
    iget v0, p0, Ljavax/microedition/media/control/BasicVolumeControl;->level:I

    return v0
.end method

.method public setMute(Z)V
    .locals 4

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    iget-object v2, p0, Ljavax/microedition/media/control/BasicVolumeControl;->audioManager:Landroid/media/AudioManager;

    const/4 v3, 0x3

    invoke-virtual {v2, v3, v0, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    return-void

    :cond_0
    iget v0, p0, Ljavax/microedition/media/control/BasicVolumeControl;->level:I

    goto :goto_0
.end method
