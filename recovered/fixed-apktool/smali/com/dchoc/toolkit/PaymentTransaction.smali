.class public Lcom/dchoc/toolkit/PaymentTransaction;
.super Ljava/lang/Object;


# static fields
.field public static final STATUS_ERROR:I = 0x1

.field public static final STATUS_LOGIN_FAILED:I = 0x2

.field public static final STATUS_OK:I = 0x0

.field public static final STATUS_RESTORE_FAILED:I = 0x4

.field public static final STATUS_USER_CANCELLED:I = 0x3


# instance fields
.field private request:Lcom/dchoc/toolkit/PurchaseRequest;

.field private status:I

.field private success:Z


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/PurchaseRequest;ZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/PaymentTransaction;->request:Lcom/dchoc/toolkit/PurchaseRequest;

    iput-boolean p2, p0, Lcom/dchoc/toolkit/PaymentTransaction;->success:Z

    iput p3, p0, Lcom/dchoc/toolkit/PaymentTransaction;->status:I

    return-void
.end method


# virtual methods
.method public getPurchaseRequest()Lcom/dchoc/toolkit/PurchaseRequest;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/PaymentTransaction;->request:Lcom/dchoc/toolkit/PurchaseRequest;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/PaymentTransaction;->status:I

    return v0
.end method

.method public isSuccess()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/PaymentTransaction;->success:Z

    return v0
.end method
