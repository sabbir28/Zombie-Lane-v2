.class public Lcom/mascotcapsule/micro3d/v3/ActionTable;
.super Ljava/lang/Object;


# instance fields
.field private p:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native closeI()V
.end method

.method private final native getNA()I
.end method

.method private final native getNF(I)I
.end method

.method private native makeI([B)I
.end method


# virtual methods
.method public final dispose()V
    .locals 0

    return-void
.end method

.method public final getNumAction()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getNumActions()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getNumFrame(I)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getNumFrames(I)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method
