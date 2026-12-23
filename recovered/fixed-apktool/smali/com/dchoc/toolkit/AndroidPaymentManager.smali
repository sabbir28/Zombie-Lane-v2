.class public Lcom/dchoc/toolkit/AndroidPaymentManager;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IPaymentManager;
.implements Ljava/lang/Runnable;


# static fields
.field private static final EVENT_BUY:I = 0x1

.field private static final EVENT_BUY_ASYNCH:I = 0x2

.field private static final EVENT_BUY_ASYNCH_AFTER_RELAUNCH:I = 0x7

.field public static final EVENT_CANCEL:I = 0x3

.field private static final EVENT_ERROR_BUY:I = 0x4

.field private static final EVENT_ERROR_PRODUCTS:I = 0x6

.field private static final EVENT_ERROR_RESTORE:I = 0xa

.field private static final EVENT_LOGIN_FAILED:I = 0x8

.field private static final EVENT_PRODUCTS:I = 0x5

.field private static final EVENT_RESTORE:I = 0x9

.field private static final RECORD_STORE:Ljava/lang/String; = "appstore"

.field public static final REQUEST_NONE:I = 0x0

.field private static final REQUEST_PRODUCTS:I = 0x1

.field private static final REQUEST_PURCHASE:I = 0x2

.field private static final REQUEST_RESTORE:I = 0x3

.field private static currentRequest:I

.field private static event:I

.field public static purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

.field private static sm_paymentManager:Lcom/dchoc/toolkit/IPaymentManager;


# instance fields
.field private listener:Lcom/dchoc/toolkit/IPaymentListener;

.field private menu:Lcom/dchoc/toolkit/IMenu;

.field private products:Lcom/dchoc/toolkit/ProductResponse;

.field private running:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "appstore"

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->readRecordByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    sput v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->event:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->running:Z

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method private getProducts()[Lcom/dchoc/toolkit/Product;
    .locals 5

    const/16 v0, 0x38

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v2

    :try_start_0
    invoke-virtual {v2}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v3

    new-array v0, v3, [Lcom/dchoc/toolkit/Product;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v3, :cond_0

    invoke-direct {p0, v2}, Lcom/dchoc/toolkit/AndroidPaymentManager;->readProductFromResource(Lcom/dchoc/toolkit/DChocByteArray;)Lcom/dchoc/toolkit/Product;

    move-result-object v4

    aput-object v4, v0, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    :cond_0
    return-object v0
.end method

.method public static getUsedPaymentManager()Lcom/dchoc/toolkit/IPaymentManager;
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->sm_paymentManager:Lcom/dchoc/toolkit/IPaymentManager;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/toolkit/AndroidPaymentManager;

    invoke-direct {v0}, Lcom/dchoc/toolkit/AndroidPaymentManager;-><init>()V

    sput-object v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->sm_paymentManager:Lcom/dchoc/toolkit/IPaymentManager;

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->sm_paymentManager:Lcom/dchoc/toolkit/IPaymentManager;

    return-object v0
.end method

.method private initMenus()V
    .locals 6

    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocMIDlet;->getNewMenuObject()Lcom/dchoc/toolkit/IMenu;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    sget v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x0

    const/4 v2, 0x5

    const/4 v3, 0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/dchoc/toolkit/IMenu;->setScreen(III)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const-string v1, "App Store"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/dchoc/toolkit/IMenu;->setTitleBar(Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "Buy"

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "Buy asynch"

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const-string v3, "Cancel"

    const/4 v4, 0x0

    const/4 v5, 0x3

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x3

    const/4 v2, 0x0

    const-string v3, "Error"

    const/4 v4, 0x0

    const/4 v5, 0x4

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x4

    const/4 v2, 0x0

    const-string v3, "Login failed"

    const/4 v4, 0x0

    const/16 v5, 0x8

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/dchoc/toolkit/IMenu;->setSoftkey(II)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    add-int/lit8 v1, v1, -0x28

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    add-int/lit8 v2, v2, -0x28

    invoke-interface {v0, v1, v2}, Lcom/dchoc/toolkit/IMenu;->setSize(II)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    invoke-interface {v0}, Lcom/dchoc/toolkit/IMenu;->setVisible()V

    return-void

    :cond_1
    sget v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/dchoc/toolkit/IMenu;->setScreen(III)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const-string v1, "App Store"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/dchoc/toolkit/IMenu;->setTitleBar(Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "Restore products"

    const/4 v4, 0x0

    const/16 v5, 0x9

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "Error"

    const/4 v4, 0x0

    const/16 v5, 0xa

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    goto :goto_0

    :cond_2
    sget v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/dchoc/toolkit/IMenu;->setScreen(III)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const-string v1, "App Store"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/dchoc/toolkit/IMenu;->setTitleBar(Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "Get products"

    const/4 v4, 0x0

    const/4 v5, 0x5

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "Error"

    const/4 v4, 0x0

    const/4 v5, 0x6

    invoke-interface/range {v0 .. v5}, Lcom/dchoc/toolkit/IMenu;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    goto :goto_0
.end method

.method private readProductFromResource(Lcom/dchoc/toolkit/DChocByteArray;)Lcom/dchoc/toolkit/Product;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readUTF()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v3

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Product "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Product "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v7

    const/4 v6, 0x0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v8

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readUTF()Ljava/lang/String;

    move-result-object v9

    const-string v5, ""

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, ""

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :cond_2
    const/4 v5, 0x1

    if-le v1, v5, :cond_5

    const/16 v5, 0x8

    if-ge v1, v5, :cond_5

    div-int/lit8 v8, v8, 0x2

    move-object v5, v9

    :goto_0
    const/16 v0, 0xe

    if-eq v1, v0, :cond_3

    const/16 v0, 0xf

    if-ne v1, v0, :cond_4

    :cond_3
    mul-int/lit8 v0, v8, 0x3

    div-int/lit8 v8, v0, 0x4

    move-object v5, v9

    :cond_4
    new-instance v0, Lcom/dchoc/toolkit/Product;

    invoke-direct/range {v0 .. v9}, Lcom/dchoc/toolkit/Product;-><init>(ILjava/lang/String;BLjava/lang/String;Ljava/lang/String;Lcom/dchoc/toolkit/DChocImage;IILjava/lang/String;)V

    return-object v0

    :cond_5
    move-object v5, v0

    goto :goto_0
.end method

.method public static setCurrentRequestState(I)V
    .locals 0

    sput p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    return-void
.end method

.method public static setEvent(I)V
    .locals 0

    sput p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->event:I

    return-void
.end method


# virtual methods
.method public doDraw(Ljavax/microedition/lcdui/Graphics;)V
    .locals 2

    const/16 v1, 0x14

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    invoke-interface {v0, p1, v1, v1}, Lcom/dchoc/toolkit/IMenu;->doDraw(Ljavax/microedition/lcdui/Graphics;II)V

    :cond_0
    return-void
.end method

.method public isInAppPaymentSupported()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public keyEventOccurred(II)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    invoke-interface {v0, p1, p2}, Lcom/dchoc/toolkit/IMenu;->keyEventOccurred(II)V

    :cond_0
    return-void
.end method

.method public logicUpdate(I)I
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-boolean v2, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->running:Z

    if-nez v2, :cond_1

    iput-boolean v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->running:Z

    new-instance v2, Ljava/lang/Thread;

    invoke-direct {v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    sget v2, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    sget v2, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    :cond_0
    sput v1, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    :cond_1
    sget v2, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    if-nez v2, :cond_2

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    :goto_0
    return v0

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method public pointerEventOccurred(III)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->menu:Lcom/dchoc/toolkit/IMenu;

    invoke-interface {v0, p1, p2, p3}, Lcom/dchoc/toolkit/IMenu;->pointerEventOccurred(III)V

    :cond_0
    return-void
.end method

.method public purchaseProduct(Lcom/dchoc/toolkit/PurchaseRequest;)V
    .locals 1

    const/4 v0, 0x2

    sput v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    sput-object p1, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    return-void
.end method

.method public requestAvailableProducts()V
    .locals 1

    const/4 v0, 0x5

    sput v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->event:I

    const/4 v0, 0x1

    sput v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    return-void
.end method

.method public restoreCompletedTransactions()V
    .locals 1

    const/4 v0, 0x3

    sput v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->currentRequest:I

    return-void
.end method

.method public run()V
    .locals 3

    sget v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->event:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/dchoc/toolkit/AndroidPaymentManager;->getProducts()[Lcom/dchoc/toolkit/Product;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Lcom/dchoc/toolkit/ProductResponse;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lcom/dchoc/toolkit/ProductResponse;-><init>([Lcom/dchoc/toolkit/Product;Z)V

    iput-object v1, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->products:Lcom/dchoc/toolkit/ProductResponse;

    :goto_0
    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->listener:Lcom/dchoc/toolkit/IPaymentListener;

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->products:Lcom/dchoc/toolkit/ProductResponse;

    invoke-interface {v0, v1}, Lcom/dchoc/toolkit/IPaymentListener;->availableProductsReceived(Lcom/dchoc/toolkit/ProductResponse;)V

    :cond_0
    return-void

    :cond_1
    new-instance v0, Lcom/dchoc/toolkit/ProductResponse;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/dchoc/toolkit/ProductResponse;-><init>([Lcom/dchoc/toolkit/Product;Z)V

    iput-object v0, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->products:Lcom/dchoc/toolkit/ProductResponse;

    goto :goto_0
.end method

.method public setPaymentListener(Lcom/dchoc/toolkit/IPaymentListener;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidPaymentManager;->listener:Lcom/dchoc/toolkit/IPaymentListener;

    return-void
.end method
