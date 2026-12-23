.class public Ljavax/microedition/media/control/BasicMIDIControl;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/microedition/media/control/MIDIControl;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "not implemented"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public setChannelVolume(II)V
    .locals 0

    return-void
.end method
