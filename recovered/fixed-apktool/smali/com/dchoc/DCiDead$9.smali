.class final Lcom/dchoc/DCiDead$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/DCiDead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIabPurchaseFinished(Lcom/dchoc/Utils/IabResult;Lcom/dchoc/Utils/Purchase;)V
    .locals 8

    const/4 v7, 0x0

    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Purchase finished: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", purchase: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Purchase Status :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/Utils/IabResult;->getResponse()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v7}, Lcom/dchoc/toolkit/AndroidPaymentManager;->setCurrentRequestState(I)V

    sput-boolean v7, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    invoke-virtual {p1}, Lcom/dchoc/Utils/IabResult;->isFailure()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "PJ"

    const-string v1, "Purchase failure."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/dchoc/Utils/IabResult;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz p2, :cond_3

    invoke-static {p2}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    const-string v1, "PJ"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Purchase successful :: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.coins1000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Coins 1000. Starting coins consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.coins5000_sale"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Coins 5000_sale. Starting coins consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_3
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.coins10000_sale"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Coins 10000_sale. Starting coins consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_4
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.coins15000_sale"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Coins 15000_sale. Starting coins consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_5
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.coins30000_sale"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Coins 30000_sale. Starting coins consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_6
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.coins50000_sale"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is coins 50000_sale. Starting coins consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_7
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.coins100000_sale"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Coins 100000_sale. Starting coins consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_8
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.cash10"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Cash 10. Starting cash consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_9
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.cash50"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Cash 50. Starting cash consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_a
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.cash100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Cash 100. Starting cash consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_b
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.cash200"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Cash 200. Starting cash consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_c
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.cash300"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Cash 300. Starting cash consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_d
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.cash500_sale"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Cash 500_sale. Starting cash consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_e
    invoke-virtual {p2}, Lcom/dchoc/Utils/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.digitalchocolate.adead.cash1000_sale"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Purchase is Cash 1000_sale. Starting cash consumption."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v0, p2, v1}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :cond_3
    invoke-virtual {p1}, Lcom/dchoc/Utils/IabResult;->getResponse()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_GOOGLE_ANALYTICS:Z

    if-eqz v0, :cond_4

    sget-object v0, Lcom/dchoc/DCiDead;->purchaseInfo:Lcom/dchoc/PurchaseObject;

    if-eqz v0, :cond_4

    sget-object v0, Lcom/dchoc/DCiDead;->purchaseInfo:Lcom/dchoc/PurchaseObject;

    invoke-virtual {v0}, Lcom/dchoc/PurchaseObject;->clearPurchaseInfo()V

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Product;->getPrice()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "USD"

    sget-object v2, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v2}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/windows/WindowMarket;->getProductAmount(I)I

    move-result v3

    sget-boolean v4, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v4, :cond_5

    invoke-static {v2}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v4

    if-eqz v4, :cond_6

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " Cash - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Purchase Cash Failed"

    invoke-static {v1, v4}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_5
    :goto_1
    invoke-static {v2}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v1

    if-eqz v1, :cond_7

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Cash"

    invoke-virtual {v1, v2, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :goto_2
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Transaction Failed"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Unable to communicate with server.\n Please try again later.\n"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    new-instance v2, Lcom/dchoc/DCiDead$9$1;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$9$1;-><init>(Lcom/dchoc/DCiDead$9;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    sput-boolean v7, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    goto/16 :goto_0

    :cond_6
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " Coins - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Purchase Coins Failed"

    invoke-static {v1, v4}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_1

    :cond_7
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Coins"

    invoke-virtual {v1, v2, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_0
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_e
    .end packed-switch
.end method
