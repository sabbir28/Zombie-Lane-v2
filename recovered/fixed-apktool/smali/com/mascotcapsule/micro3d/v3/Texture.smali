.class public Lcom/mascotcapsule/micro3d/v3/Texture;
.super Ljava/lang/Object;


# instance fields
.field isModel:Z

.field p:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>([BZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native closeI()V
.end method

.method private native makeI([BZ)I
.end method


# virtual methods
.method public final dispose()V
    .locals 0

    return-void
.end method
