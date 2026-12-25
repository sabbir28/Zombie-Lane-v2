package com.dchoc.amagicbox;

/* JADX INFO: loaded from: classes.dex */
public class FederalConfig {
    private String currencyId;
    private String gameId;
    private String key;

    public String getKey() {
        return this.key;
    }

    public void setKey(String key) {
        this.key = key;
    }

    public String getGameId() {
        return this.gameId;
    }

    public void setGameId(String gameId) {
        this.gameId = gameId;
    }

    @Deprecated
    public String getCurrencyId() {
        return this.currencyId;
    }

    @Deprecated
    public void setCurrencyId(String currencyId) {
        this.currencyId = currencyId;
    }

    public String toString() {
        return "FederalConfig [key=" + this.key + ", gameId=" + this.gameId + ", currencyId=" + this.currencyId + "]";
    }
}
