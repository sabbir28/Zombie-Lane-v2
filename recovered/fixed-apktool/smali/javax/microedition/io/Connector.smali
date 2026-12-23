.class public Ljavax/microedition/io/Connector;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static open(Ljava/lang/String;)Ljavax/microedition/io/Connection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Ljavax/microedition/sensor/AccelerometerInfo;->ACCELEROMETER_URL:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljavax/microedition/sensor/AccelerometerConnection;

    invoke-direct {v0}, Ljavax/microedition/sensor/AccelerometerConnection;-><init>()V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljavax/microedition/midlet/MIDlet;->setAccelerometerConnection(Ljavax/microedition/sensor/AccelerometerConnection;)V

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "http:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljavax/microedition/io/HttpConnectionImpl;

    invoke-direct {v0, p0}, Ljavax/microedition/io/HttpConnectionImpl;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
