.class public Lcom/dchoc/Constants;
.super Ljava/lang/Object;


# static fields
.field public static final BASIC_VOLUME_CONTROL:I = 0x0

.field public static final GL_SURFACE_VIEW:I = 0x2

.field public static final HARDWARE_VOLUME_CONTROL:I = 0x1

.field public static final OPTIMIZE_BITMAP_LOAD:Z = false

.field public static final OPTIMIZE_DRAW_REGION:Z = false

.field public static SUPPRESS_ALPHA:Z = false

.field public static final SURFACE_VIEW:I = 0x1

.field public static final USE_OPENGL:Z = true

.field public static final VIEW:I = 0x0

.field public static final VIEW_IMPL:I = 0x1

.field public static final VOLUME_CONTROL:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/Constants;->SUPPRESS_ALPHA:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
