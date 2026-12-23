.class public Lcom/dchoc/toolkit/FacebookResponse;
.super Ljava/lang/Object;


# static fields
.field public static final RESPONSE_ERROR:I = -0x1

.field public static final RESPONSE_OK:I


# instance fields
.field private request:Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

.field private responseDataString:Ljava/lang/String;

.field private responseState:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/FacebookResponse;->request:Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    iput p2, p0, Lcom/dchoc/toolkit/FacebookResponse;->responseState:I

    return-void
.end method


# virtual methods
.method public getRequest()Lcom/dchoc/toolkit/FacebookGraphAPIRequest;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookResponse;->request:Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    return-object v0
.end method

.method public getResponseState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/FacebookResponse;->responseState:I

    return v0
.end method

.method public getResponseString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/FacebookResponse;->responseDataString:Ljava/lang/String;

    return-object v0
.end method

.method public setResponseString(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/FacebookResponse;->responseDataString:Ljava/lang/String;

    return-void
.end method
