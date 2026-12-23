package com.dchoc.toolkit;

/* JADX INFO: loaded from: classes.dex */
public interface IPaymentListener {
    void availableProductsReceived(ProductResponse productResponse);

    void productPurchased(PaymentTransaction paymentTransaction);
}
