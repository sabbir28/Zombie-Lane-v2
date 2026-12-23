.class public Ljavax/microedition/m3g/Graphics3D;
.super Ljava/lang/Object;


# static fields
.field public static final ANTIALIAS:I = 0x2

.field public static final DITHER:I = 0x4

.field static final MAXLIGHTS:I = 0x100

.field static final MAXSPRITECROPDIMENSION:I = 0x400

.field static final MAXTEXTUREDIMENSION:I = 0x400

.field static final MAXTRANSFORMSPERVERTEX:I = 0x2

.field static final MAXVIEWPORTDIMENSION:I = 0x400

.field static final NUMTEXTUREUNITS:I = 0x2

.field static final SUPPORTANTIALIASING:I = 0x0

.field static final SUPPORTDITHERING:I = 0x0

.field static final SUPPORTLOCALCAMERALIGHTING:I = 0x1

.field static final SUPPORTMIPMAP:I = 0x0

.field static final SUPPORTPERSPECTIVECORRECTION:I = 0x1

.field static final SUPPORTTRUECOLOR:I = 0x0

.field public static final TRUE_COLOR:I = 0x8

.field private static properties:Ljava/util/Hashtable;


# instance fields
.field private boundTarget:Ljava/lang/Object;

.field private isGraphics:Z

.field swerveHandle:I


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private bindTarget(Ljavax/microedition/lcdui/Graphics;)V
    .locals 0

    return-void
.end method

.method private native bindTargetGraphics(Ljavax/microedition/lcdui/Graphics;IIII)V
.end method

.method private native clearImpl(Ljavax/microedition/m3g/Background;)V
.end method

.method public static final getInstance()Ljavax/microedition/m3g/Graphics3D;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method private static native getInstanceImpl()I
.end method

.method public static final declared-synchronized getProperties()Ljava/util/Hashtable;
    .locals 2

    const-class v0, Ljavax/microedition/m3g/Graphics3D;

    monitor-enter v0

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1
.end method

.method private native releaseTargetGraphics(Ljavax/microedition/lcdui/Graphics;)V
.end method

.method private native renderNode(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Transform;)V
.end method

.method private native renderPrimitive(Ljavax/microedition/m3g/VertexBuffer;Ljavax/microedition/m3g/IndexBuffer;Ljavax/microedition/m3g/Appearance;Ljavax/microedition/m3g/Transform;I)V
.end method

.method private native renderWorld(Ljavax/microedition/m3g/World;)V
.end method

.method private native setBackBufferImage2D(Ljavax/microedition/m3g/Image2D;)V
.end method

.method private native setHints(ZI)V
.end method

.method private native setViewportImpl(IIII)V
.end method


# virtual methods
.method public native addLight(Ljavax/microedition/m3g/Light;Ljavax/microedition/m3g/Transform;)I
.end method

.method public declared-synchronized bindTarget(Ljava/lang/Object;)V
    .locals 0

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method public declared-synchronized bindTarget(Ljava/lang/Object;ZI)V
    .locals 0

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method public declared-synchronized clear(Ljavax/microedition/m3g/Background;)V
    .locals 0

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method public declared-synchronized releaseTarget()V
    .locals 0

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method public declared-synchronized render(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Transform;)V
    .locals 0

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method public render(Ljavax/microedition/m3g/VertexBuffer;Ljavax/microedition/m3g/IndexBuffer;Ljavax/microedition/m3g/Appearance;Ljavax/microedition/m3g/Transform;)V
    .locals 0

    return-void
.end method

.method public declared-synchronized render(Ljavax/microedition/m3g/VertexBuffer;Ljavax/microedition/m3g/IndexBuffer;Ljavax/microedition/m3g/Appearance;Ljavax/microedition/m3g/Transform;I)V
    .locals 0

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method public declared-synchronized render(Ljavax/microedition/m3g/World;)V
    .locals 0

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method public native resetLights()V
.end method

.method public native setCamera(Ljavax/microedition/m3g/Camera;Ljavax/microedition/m3g/Transform;)V
.end method

.method public native setDepthRange(FF)V
.end method

.method public native setLight(ILjavax/microedition/m3g/Light;Ljavax/microedition/m3g/Transform;)V
.end method

.method public setViewport(IIII)V
    .locals 0

    return-void
.end method
