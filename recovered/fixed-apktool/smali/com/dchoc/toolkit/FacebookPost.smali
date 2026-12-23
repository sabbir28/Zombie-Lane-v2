.class public Lcom/dchoc/toolkit/FacebookPost;
.super Ljava/lang/Object;


# instance fields
.field private actionLinkText:Ljava/lang/String;

.field private caption:Ljava/lang/String;

.field private imageSrcUrl:Ljava/lang/String;

.field private linkUrl:Ljava/lang/String;

.field private targetUserId:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/FacebookPost;->title:Ljava/lang/String;

    iput-object p2, p0, Lcom/dchoc/toolkit/FacebookPost;->caption:Ljava/lang/String;

    iput-object p3, p0, Lcom/dchoc/toolkit/FacebookPost;->linkUrl:Ljava/lang/String;

    iput-object p4, p0, Lcom/dchoc/toolkit/FacebookPost;->imageSrcUrl:Ljava/lang/String;

    iput-object p5, p0, Lcom/dchoc/toolkit/FacebookPost;->actionLinkText:Ljava/lang/String;

    iput-object p6, p0, Lcom/dchoc/toolkit/FacebookPost;->targetUserId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getActionLinkText()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookPost;->actionLinkText:Ljava/lang/String;

    return-object v0
.end method

.method public getCaption()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookPost;->caption:Ljava/lang/String;

    return-object v0
.end method

.method public getImageSrcUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookPost;->imageSrcUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getLinkUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookPost;->linkUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetUserId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookPost;->targetUserId:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookPost;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setActionLinkText(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/FacebookPost;->actionLinkText:Ljava/lang/String;

    return-void
.end method

.method public setCaption(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/FacebookPost;->caption:Ljava/lang/String;

    return-void
.end method

.method public setImageSrcUrl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/FacebookPost;->imageSrcUrl:Ljava/lang/String;

    return-void
.end method

.method public setLinkUrl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/FacebookPost;->linkUrl:Ljava/lang/String;

    return-void
.end method

.method public setTargetUserId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/FacebookPost;->targetUserId:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/FacebookPost;->title:Ljava/lang/String;

    return-void
.end method
