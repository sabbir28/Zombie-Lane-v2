.class public Lcom/dchoc/toolkit/HTTPResponse;
.super Ljava/lang/Object;


# static fields
.field public static final RESPONSE_CODE_ERROR:I = -0x1

.field public static final RESPONSE_CODE_OK:I = 0xc8


# instance fields
.field private data:Lcom/dchoc/toolkit/DChocByteArray;

.field private responseCode:I


# direct methods
.method public constructor <init>(ILcom/dchoc/toolkit/DChocByteArray;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dchoc/toolkit/HTTPResponse;->responseCode:I

    iput-object p2, p0, Lcom/dchoc/toolkit/HTTPResponse;->data:Lcom/dchoc/toolkit/DChocByteArray;

    return-void
.end method


# virtual methods
.method public getData()Lcom/dchoc/toolkit/DChocByteArray;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/HTTPResponse;->data:Lcom/dchoc/toolkit/DChocByteArray;

    return-object v0
.end method

.method public getResponseCode()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/HTTPResponse;->responseCode:I

    return v0
.end method
