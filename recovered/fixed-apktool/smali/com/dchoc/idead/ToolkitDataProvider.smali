.class public Lcom/dchoc/idead/ToolkitDataProvider;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/sumea/levelfactory/plugin/LevelDataProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getResourceData(I)Ljava/io/DataInputStream;
    .locals 1

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getResourceStream(I)Ljava/io/DataInputStream;

    move-result-object v0

    return-object v0
.end method
