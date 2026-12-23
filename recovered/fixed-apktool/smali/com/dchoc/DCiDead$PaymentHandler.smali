.class public Lcom/dchoc/DCiDead$PaymentHandler;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/DCiDead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PaymentHandler"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 8

    const/high16 v7, 0x447a0000    # 1000.0f

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/16 v3, 0x2711

    invoke-static {v2}, Lcom/dchoc/toolkit/AndroidPaymentManager;->setCurrentRequestState(I)V

    sput-boolean v2, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    sget-boolean v0, Lcom/dchoc/hud/HUDSlot;->googleButtonPressed:Z

    if-eqz v0, :cond_5

    sget-boolean v0, Lcom/dchoc/DCiDead;->googleSetupSuccessful:Z

    if-eqz v0, :cond_5

    const-string v0, "PJ"

    const-string v1, "USE_GOOGLE_IN_APP_PURCHASE"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    sget-object v0, Lcom/dchoc/DCiDead;->purchaseInfo:Lcom/dchoc/PurchaseObject;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/PurchaseObject;

    invoke-direct {v0}, Lcom/dchoc/PurchaseObject;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->purchaseInfo:Lcom/dchoc/PurchaseObject;

    :cond_0
    sput-boolean v2, Lcom/dchoc/DCiDead;->mIsItemPurchased:Z

    sget-object v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v6

    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "selected item :: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    packed-switch v6, :pswitch_data_0

    :goto_0
    :pswitch_0
    const-string v0, "PJ"

    const-string v1, "after launch purhcase flow"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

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

    div-float/2addr v1, v7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6}, Lcom/dchoc/windows/WindowMarket;->getProductAmount(I)I

    move-result v1

    sget-boolean v2, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v2, :cond_1

    invoke-static {v6}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Cash - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " USD"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Purchase Cash Started"

    invoke-static {v3, v2}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    :goto_1
    invoke-static {v6}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Cash"

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v2, v1, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v2, v1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3, v2}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_2
    :goto_2
    return-void

    :pswitch_1
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.coins1000"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_2
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.coins5000_sale"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_3
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.coins10000_sale"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_4
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.coins15000_sale"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_5
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.coins30000_sale"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_6
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.coins50000_sale"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_7
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.coins100000_sale"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_8
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.cash10"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_9
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.cash50"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_a
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.cash100"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_b
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.cash200"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_c
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.cash300"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_d
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.cash500_sale"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :pswitch_e
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "com.digitalchocolate.adead.cash1000_sale"

    sget-object v4, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/Utils/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_3
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Coins - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " USD"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Purchase Coins Started"

    invoke-static {v3, v2}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_1

    :cond_4
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Coins"

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v2, v1, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v2, v1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3, v2}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_2

    :cond_5
    sget-boolean v0, Lcom/dchoc/hud/HUDSlot;->paypalButtonPressed:Z

    if-eqz v0, :cond_2

    :try_start_0
    sget-object v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowMarket;->getProductAmount(I)I

    move-result v1

    new-instance v2, Lcom/paypal/android/MEP/PayPalPayment;

    invoke-direct {v2}, Lcom/paypal/android/MEP/PayPalPayment;-><init>()V

    sget-object v3, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v3}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v3

    sget-object v4, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v4}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/toolkit/Product;->getPrice()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/toolkit/Product;->getPriceInBigDecimal(I)Ljava/math/BigDecimal;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/paypal/android/MEP/PayPalPayment;->setSubtotal(Ljava/math/BigDecimal;)V

    const-string v3, "USD"

    invoke-virtual {v2, v3}, Lcom/paypal/android/MEP/PayPalPayment;->setCurrencyType(Ljava/lang/String;)V

    const-string v3, "contact@switchcompagnie.eu"

    invoke-virtual {v2, v3}, Lcom/paypal/android/MEP/PayPalPayment;->setRecipient(Ljava/lang/String;)V

    const-string v3, "Digital Chocolate, Inc."

    invoke-virtual {v2, v3}, Lcom/paypal/android/MEP/PayPalPayment;->setMerchantName(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v4}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/toolkit/Product;->getDescription()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v4}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/toolkit/Product;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/paypal/android/MEP/PayPalPayment;->setDescription(Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/paypal/android/MEP/PayPalPayment;->setPaymentType(I)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    const-string v4, ""

    const-string v5, "Please wait..."

    const/4 v6, 0x1

    invoke-static {v3, v4, v5, v6}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Landroid/app/ProgressDialog;

    move-result-object v3

    sput-object v3, Lcom/dchoc/DCiDead;->smAndroidPleaseWaitDialog:Landroid/app/ProgressDialog;

    invoke-static {}, Lcom/paypal/android/MEP/PayPal;->getInstance()Lcom/paypal/android/MEP/PayPal;

    move-result-object v3

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Lcom/paypal/android/MEP/PayPal;->checkout(Lcom/paypal/android/MEP/PayPalPayment;Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v2

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    const v4, 0x186a0

    invoke-virtual {v3, v2, v4}, Ljavax/microedition/midlet/MIDlet;->startActivityForResult(Landroid/content/Intent;I)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v3}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/toolkit/Product;->getPrice()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v7

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-boolean v3, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v3, :cond_6

    invoke-static {v0}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v3

    if-eqz v3, :cond_7

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Cash - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " USD"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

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

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Purchase Cash Started"

    invoke-static {v4, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_6
    :goto_3
    invoke-static {v0}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Cash"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v0, v1, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_2

    :catch_0
    move-exception v0

    const-string v0, "JR"

    const-string v1, ">>>>> PAYPAL ACTIVITY START FAILURE >>>>>>"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    :cond_7
    :try_start_1
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Coins - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " USD"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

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

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Purchase Coins Started"

    invoke-static {v4, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_3

    :cond_8
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Coins"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v0, v1, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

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
