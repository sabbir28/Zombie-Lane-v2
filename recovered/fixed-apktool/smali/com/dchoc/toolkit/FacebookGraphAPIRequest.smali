.class public Lcom/dchoc/toolkit/FacebookGraphAPIRequest;
.super Ljava/lang/Object;


# instance fields
.field private requestConnection:Ljava/lang/String;

.field private requestId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;->requestId:Ljava/lang/String;

    iput-object p2, p0, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;->requestConnection:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getRequestConnection()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;->requestConnection:Ljava/lang/String;

    return-object v0
.end method

.method public getRequestId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;->requestId:Ljava/lang/String;

    return-object v0
.end method
