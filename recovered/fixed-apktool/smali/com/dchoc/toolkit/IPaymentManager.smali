.class public interface abstract Lcom/dchoc/toolkit/IPaymentManager;
.super Ljava/lang/Object;


# static fields
.field public static final STATE_DONE:I = 0x1

.field public static final STATE_NOT_FINISHED:I


# virtual methods
.method public abstract doDraw(Ljavax/microedition/lcdui/Graphics;)V
.end method

.method public abstract isInAppPaymentSupported()Z
.end method

.method public abstract keyEventOccurred(II)V
.end method

.method public abstract logicUpdate(I)I
.end method

.method public abstract pointerEventOccurred(III)V
.end method

.method public abstract purchaseProduct(Lcom/dchoc/toolkit/PurchaseRequest;)V
.end method

.method public abstract requestAvailableProducts()V
.end method

.method public abstract restoreCompletedTransactions()V
.end method

.method public abstract setPaymentListener(Lcom/dchoc/toolkit/IPaymentListener;)V
.end method
