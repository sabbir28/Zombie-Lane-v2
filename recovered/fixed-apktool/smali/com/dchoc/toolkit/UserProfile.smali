.class public Lcom/dchoc/toolkit/UserProfile;
.super Ljava/lang/Object;


# instance fields
.field private id:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private pictureUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/UserProfile;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/dchoc/toolkit/UserProfile;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/dchoc/toolkit/UserProfile;->pictureUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/UserProfile;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/UserProfile;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPictureUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/UserProfile;->pictureUrl:Ljava/lang/String;

    return-object v0
.end method
