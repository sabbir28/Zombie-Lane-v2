.class public Lcom/mascotcapsule/micro3d/v3/Graphics3D;
.super Ljava/lang/Object;


# static fields
.field public static final COMMAND_AFFINE_INDEX:I = -0x79000000

.field public static final COMMAND_AMBIENT_LIGHT:I = -0x60000000

.field public static final COMMAND_ATTRIBUTE:I = -0x7d000000

.field public static final COMMAND_CENTER:I = -0x7b000000

.field public static final COMMAND_CLIP:I = -0x7c000000

.field public static final COMMAND_DIRECTION_LIGHT:I = -0x5f000000

.field public static final COMMAND_END:I = -0x80000000

.field public static final COMMAND_FLUSH:I = -0x7e000000

.field public static final COMMAND_LIST_VERSION_1_0:I = -0x1ffffff

.field public static final COMMAND_NOP:I = -0x7f000000

.field public static final COMMAND_PARALLEL_SCALE:I = -0x70000000

.field public static final COMMAND_PARALLEL_SIZE:I = -0x6f000000

.field public static final COMMAND_PERSPECTIVE_FOV:I = -0x6e000000

.field public static final COMMAND_PERSPECTIVE_WH:I = -0x6d000000

.field public static final COMMAND_TEXTURE_INDEX:I = -0x7a000000

.field public static final COMMAND_THRESHOLD:I = -0x51000000

.field public static final ENV_ATTR_LIGHTING:I = 0x1

.field public static final ENV_ATTR_SEMI_TRANSPARENT:I = 0x8

.field public static final ENV_ATTR_SPHERE_MAP:I = 0x2

.field public static final ENV_ATTR_TOON_SHADING:I = 0x4

.field public static final PATTR_BLEND_ADD:I = 0x40

.field public static final PATTR_BLEND_HALF:I = 0x20

.field public static final PATTR_BLEND_NORMAL:I = 0x0

.field public static final PATTR_BLEND_SUB:I = 0x60

.field public static final PATTR_COLORKEY:I = 0x10

.field public static final PATTR_LIGHTING:I = 0x1

.field public static final PATTR_SPHERE_MAP:I = 0x2

.field public static final PDATA_COLOR_NONE:I = 0x0

.field public static final PDATA_COLOR_PER_COMMAND:I = 0x400

.field public static final PDATA_COLOR_PER_FACE:I = 0x800

.field public static final PDATA_NORMAL_NONE:I = 0x0

.field public static final PDATA_NORMAL_PER_FACE:I = 0x200

.field public static final PDATA_NORMAL_PER_VERTEX:I = 0x300

.field public static final PDATA_POINT_SPRITE_PARAMS_PER_CMD:I = 0x1000

.field public static final PDATA_POINT_SPRITE_PARAMS_PER_FACE:I = 0x2000

.field public static final PDATA_POINT_SPRITE_PARAMS_PER_VERTEX:I = 0x3000

.field public static final PDATA_TEXURE_COORD:I = 0x3000

.field public static final PDATA_TEXURE_COORD_NONE:I = 0x0

.field public static final POINT_SPRITE_LOCAL_SIZE:I = 0x0

.field public static final POINT_SPRITE_NO_PERS:I = 0x2

.field public static final POINT_SPRITE_PERSPECTIVE:I = 0x0

.field public static final POINT_SPRITE_PIXEL_SIZE:I = 0x1

.field public static final PRIMITVE_LINES:I = 0x2000000

.field public static final PRIMITVE_POINTS:I = 0x1000000

.field public static final PRIMITVE_POINT_SPRITES:I = 0x5000000

.field public static final PRIMITVE_QUADS:I = 0x4000000

.field public static final PRIMITVE_TRIANGLES:I = 0x3000000

.field private static mIsBound:Z


# instance fields
.field private mGraphics:Ljavax/microedition/lcdui/Graphics;

.field private mHeight:I

.field private mWidth:I

.field private p:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native bindVRam()I
.end method

.method private final checkTargetIsValid()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    return-void
.end method

.method private native closeI()V
.end method

.method private native drawCmd(Lcom/mascotcapsule/micro3d/v3/Figure;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;[I)I
.end method

.method private native drawCmdT([Lcom/mascotcapsule/micro3d/v3/Texture;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;[I)I
.end method

.method private native drawFig(Lcom/mascotcapsule/micro3d/v3/Figure;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;)I
.end method

.method private final native fluFooX()I
.end method

.method private native makeI()I
.end method

.method private native renderFig(Lcom/mascotcapsule/micro3d/v3/Figure;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;)I
.end method

.method private native renderPrim(Lcom/mascotcapsule/micro3d/v3/Figure;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;I[I[I[I[I)I
.end method

.method private native renderPrimT(Lcom/mascotcapsule/micro3d/v3/Texture;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;I[I[I[I[I)I
.end method

.method private final native setup()I
.end method


# virtual methods
.method public final declared-synchronized bind(Ljavax/microedition/lcdui/Graphics;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method public final dispose()V
    .locals 0

    return-void
.end method

.method public final drawCommandList(Lcom/mascotcapsule/micro3d/v3/Texture;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;[I)V
    .locals 0

    return-void
.end method

.method public final drawCommandList([Lcom/mascotcapsule/micro3d/v3/Texture;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;[I)V
    .locals 0

    return-void
.end method

.method public final drawFigure(Lcom/mascotcapsule/micro3d/v3/Figure;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    return-void
.end method

.method public final flush()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    return-void
.end method

.method public final declared-synchronized release(Ljavax/microedition/lcdui/Graphics;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    monitor-enter p0

    monitor-exit p0

    return-void
.end method

.method public final renderFigure(Lcom/mascotcapsule/micro3d/v3/Figure;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    return-void
.end method

.method public final renderPrimitives(Lcom/mascotcapsule/micro3d/v3/Texture;IILcom/mascotcapsule/micro3d/v3/FigureLayout;Lcom/mascotcapsule/micro3d/v3/Effect3D;II[I[I[I[I)V
    .locals 0

    return-void
.end method
