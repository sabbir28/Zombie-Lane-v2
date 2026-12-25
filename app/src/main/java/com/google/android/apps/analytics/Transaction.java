package com.google.android.apps.analytics;

public class Transaction {
    public static class Builder {
        public Builder(String orderId, double totalCost) {
        }

        public Builder setStoreName(String storeName) {
            return this;
        }

        public Builder setTotalTax(double totalTax) {
            return this;
        }

        public Builder setShippingCost(double shippingCost) {
            return this;
        }

        public Transaction build() {
            return new Transaction();
        }
    }
}
