package com.dchoc.amagicbox;

/* JADX INFO: loaded from: classes.dex */
public class HttpResult {
    private String body;
    private int statusCode;

    public HttpResult(int i, String str) {
        this.statusCode = i;
        this.body = str;
    }

    public String getBody() {
        return this.body;
    }

    public int getStatusCode() {
        return this.statusCode;
    }

    public void setBody(String str) {
        this.body = str;
    }

    public void setStatusCode(int i) {
        this.statusCode = i;
    }

    public String toString() {
        return "HttpResult [statusCode=" + this.statusCode + ", body=" + this.body + "]";
    }
}
