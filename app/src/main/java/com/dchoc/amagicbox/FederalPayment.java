package com.dchoc.amagicbox;

/* JADX INFO: loaded from: classes.dex */
public class FederalPayment {
    private int amount;
    private long createdAt;
    private String currencyCode;
    private int gameCurrencyId;
    private Constants.FederalPaymentMethod paymentType;
    private double realPrice;
    private String transactionId;

    public FederalPayment(Constants.FederalPaymentMethod paymentMethod, String transactionId, int amount, int gameCurrencyId, double realPrice, String currencyCode, long createdAt) {
        this.paymentType = paymentMethod;
        this.transactionId = transactionId;
        this.amount = amount;
        this.realPrice = realPrice;
        this.createdAt = createdAt;
        this.currencyCode = currencyCode;
        this.gameCurrencyId = gameCurrencyId;
    }

    public Constants.FederalPaymentMethod getPaymentType() {
        return this.paymentType;
    }

    public String getTransactionId() {
        return this.transactionId;
    }

    public int getAmount() {
        return this.amount;
    }

    public double getRealPrice() {
        return this.realPrice;
    }

    public String getCurrencyCode() {
        return this.currencyCode;
    }

    public long getCreatedAt() {
        return this.createdAt;
    }

    public int getGameCurrencyId() {
        return this.gameCurrencyId;
    }

    public boolean validate() {
        return !Utils.isEmptyOrNull(this.transactionId) && this.amount > 0 && this.realPrice > 0.0d && this.createdAt > 0 && !Utils.isEmptyOrNull(this.currencyCode) && this.gameCurrencyId > 0;
    }

    public String toString() {
        return "FederalPayment [paymentType=" + this.paymentType + ", transactionId=" + this.transactionId + ", amount=" + this.amount + ", realPrice=" + this.realPrice + ", createdAt=" + this.createdAt + ", currencyCode=" + this.currencyCode + ", currencyId=" + this.gameCurrencyId + "]";
    }
}
