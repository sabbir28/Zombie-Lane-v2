.class public Ljavax/microedition/sensor/SensorManager;
.super Ljava/lang/Object;


# static fields
.field public static CONTEXT_ACCELERATION:Ljava/lang/String;

.field private static androidSensorManager:Landroid/hardware/SensorManager;

.field private static theMidlet:Ljavax/microedition/midlet/MIDlet;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "acceleration"

    sput-object v0, Ljavax/microedition/sensor/SensorManager;->CONTEXT_ACCELERATION:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static findSensors(Ljava/lang/String;Ljava/lang/String;)[Ljavax/microedition/sensor/SensorInfo;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Ljavax/microedition/sensor/SensorManager;->CONTEXT_ACCELERATION:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    sput-object v0, Ljavax/microedition/sensor/SensorManager;->theMidlet:Ljavax/microedition/midlet/MIDlet;

    sget-object v0, Ljavax/microedition/sensor/SensorManager;->theMidlet:Ljavax/microedition/midlet/MIDlet;

    const-string/jumbo v1, "sensor"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    sput-object v0, Ljavax/microedition/sensor/SensorManager;->androidSensorManager:Landroid/hardware/SensorManager;

    new-instance v0, Ljavax/microedition/sensor/AccelerometerConnection;

    invoke-direct {v0}, Ljavax/microedition/sensor/AccelerometerConnection;-><init>()V

    sget-object v1, Ljavax/microedition/sensor/SensorManager;->androidSensorManager:Landroid/hardware/SensorManager;

    const/4 v2, 0x2

    invoke-virtual {v1, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorListener;I)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Ljavax/microedition/sensor/SensorManager;->androidSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v1, v0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorListener;)V

    new-instance v1, Ljavax/microedition/sensor/AccelerometerInfo;

    invoke-direct {v1}, Ljavax/microedition/sensor/AccelerometerInfo;-><init>()V

    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/microedition/sensor/SensorInfo;

    aput-object v1, v0, v3

    :goto_0
    return-object v0

    :cond_0
    new-array v0, v3, [Ljavax/microedition/sensor/SensorInfo;

    goto :goto_0
.end method
