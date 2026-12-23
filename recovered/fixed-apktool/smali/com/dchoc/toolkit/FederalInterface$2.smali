.class final Lcom/dchoc/toolkit/FederalInterface$2;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/toolkit/FederalInterface;->trackPurchaseInFed(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$amount:I

.field final synthetic val$currency:Ljava/lang/String;

.field final synthetic val$game_currency_id:I

.field final synthetic val$paymentType:I

.field final synthetic val$price:Ljava/lang/String;

.field final synthetic val$transactionId:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$amount:I

    iput-object p2, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$price:Ljava/lang/String;

    iput p3, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$paymentType:I

    iput-object p4, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$transactionId:Ljava/lang/String;

    iput-object p5, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$currency:Ljava/lang/String;

    iput p6, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$game_currency_id:I

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget v0, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$amount:I

    iget-object v1, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$price:Ljava/lang/String;

    iget v2, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$paymentType:I

    iget-object v3, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$transactionId:Ljava/lang/String;

    iget-object v4, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$currency:Ljava/lang/String;

    iget v5, p0, Lcom/dchoc/toolkit/FederalInterface$2;->val$game_currency_id:I

    invoke-static/range {v0 .. v5}, Lcom/dchoc/toolkit/FederalInterface;->access$100(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
