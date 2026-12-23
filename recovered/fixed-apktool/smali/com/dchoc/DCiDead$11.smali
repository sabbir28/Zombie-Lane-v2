.class final Lcom/dchoc/DCiDead$11;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/Utils/IabHelper$QueryInventoryFinishedListener;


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
.method public onQueryInventoryFinished(Lcom/dchoc/Utils/IabResult;Lcom/dchoc/Utils/Inventory;)V
    .locals 4

    const-string v0, "PJ"

    const-string v1, "Query inventory finished."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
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

    invoke-virtual {p1}, Lcom/dchoc/Utils/IabResult;->isFailure()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "PJ"

    const-string v1, "Purchase failure."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/Utils/IabResult;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "PJ"

    const-string v1, "Query inventory was successful."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    if-eqz v0, :cond_2

    const-string v0, "PJ"

    const-string v1, "purchase request is not null"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    const-string v1, "PJ"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GotInventoryListener - USE_GOOGLE_IN_APP_PURCHASE :: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    packed-switch v0, :pswitch_data_0

    :cond_2
    :pswitch_0
    const-string v0, "PJ"

    const-string v1, "Initial inventory query finished;"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :pswitch_1
    const-string v0, "com.digitalchocolate.adead.coins1000"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming coins1000."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_2
    const-string v0, "com.digitalchocolate.adead.coins5000_sale"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming coins5000_sale"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_3
    const-string v0, "com.digitalchocolate.adead.coins10000_sale"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming coins10000_sale."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_4
    const-string v0, "com.digitalchocolate.adead.coins15000_sale"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming coins15000_sale."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_5
    const-string v0, "com.digitalchocolate.adead.coins30000_sale"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming coins30000_sale."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_6
    const-string v0, "com.digitalchocolate.adead.coins50000_sale"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming coins50000_sale."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_7
    const-string v0, "com.digitalchocolate.adead.coins100000_sale"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming coins100000_sale."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_8
    const-string v0, "com.digitalchocolate.adead.cash10"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming cash10."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_9
    const-string v0, "com.digitalchocolate.adead.cash50"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming cash50."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_a
    const-string v0, "com.digitalchocolate.adead.cash100"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming cash100."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_b
    const-string v0, "com.digitalchocolate.adead.cash200"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming cash200."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_c
    const-string v0, "com.digitalchocolate.adead.cash300"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming cash300."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_d
    const-string v0, "com.digitalchocolate.adead.cash500_sale"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming cash500_sale."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

    :pswitch_e
    const-string v0, "com.digitalchocolate.adead.cash1000_sale"

    invoke-virtual {p2, v0}, Lcom/dchoc/Utils/Inventory;->getPurchase(Ljava/lang/String;)Lcom/dchoc/Utils/Purchase;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/DCiDead;->verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "DCiDead"

    const-string v2, "We have items. Consuming cash1000_sale."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v2, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/Utils/IabHelper;->consumeAsync(Lcom/dchoc/Utils/Purchase;Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;)V

    goto/16 :goto_0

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
