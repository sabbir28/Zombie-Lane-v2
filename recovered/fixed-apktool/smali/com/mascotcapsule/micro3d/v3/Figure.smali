.class public Lcom/mascotcapsule/micro3d/v3/Figure;
.super Ljava/lang/Object;


# instance fields
.field private myTextureArray:[Lcom/mascotcapsule/micro3d/v3/Texture;

.field private myTextureNow:Lcom/mascotcapsule/micro3d/v3/Texture;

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

.method private native makeI([B)I
.end method

.method private native setPat(I)V
.end method

.method private native setPos(Lcom/mascotcapsule/micro3d/v3/ActionTable;II)V
.end method


# virtual methods
.method public final dispose()V
    .locals 0

    return-void
.end method

.method public final native getNumPattern()I
.end method

.method public final getNumTextures()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getTexture()Lcom/mascotcapsule/micro3d/v3/Texture;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final selectTexture(I)V
    .locals 0

    return-void
.end method

.method public final setPattern(I)V
    .locals 0

    return-void
.end method

.method public final setPosture(Lcom/mascotcapsule/micro3d/v3/ActionTable;II)V
    .locals 0

    return-void
.end method

.method public final setTexture(Lcom/mascotcapsule/micro3d/v3/Texture;)V
    .locals 0

    return-void
.end method

.method public final setTexture([Lcom/mascotcapsule/micro3d/v3/Texture;)V
    .locals 0

    return-void
.end method
