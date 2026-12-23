.class public Ljavax/microedition/media/Manager;
.super Ljava/lang/Object;


# static fields
.field private static basicPlayer:Ljavax/microedition/media/BasicPlayer;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createPlayer(Ljava/io/InputStream;Ljava/lang/String;)Ljavax/microedition/media/Player;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/microedition/media/MediaException;
        }
    .end annotation

    new-instance v0, Ljavax/microedition/media/BasicPlayer;

    invoke-direct {v0, p0}, Ljavax/microedition/media/BasicPlayer;-><init>(Ljava/io/InputStream;)V

    sput-object v0, Ljavax/microedition/media/Manager;->basicPlayer:Ljavax/microedition/media/BasicPlayer;

    sget-object v0, Ljavax/microedition/media/Manager;->basicPlayer:Ljavax/microedition/media/BasicPlayer;

    return-object v0
.end method

.method public static createPlayer(Ljava/lang/String;)Ljavax/microedition/media/Player;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/microedition/media/MediaException;
        }
    .end annotation

    new-instance v0, Ljavax/microedition/media/BasicPlayer;

    invoke-direct {v0, p0}, Ljavax/microedition/media/BasicPlayer;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static getSupportedContentTypes(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getSupportedProtocols(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static playTone(III)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/media/MediaException;
        }
    .end annotation

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "method not supported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
