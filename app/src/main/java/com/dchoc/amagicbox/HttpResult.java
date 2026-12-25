package com.dchoc.amagicbox;

/* JADX INFO: loaded from: classes.dex */
public class HttpResult {
    private String body;
    private int statusCode;

    public HttpResult(int statusCode, String body) {
        this.statusCode = statusCode;
        this.body = body;
    }

    public String getBody() {
        return this.body;
    }

    public void setBody(String body) {
        this.body = body;
    }

    public int getStatusCode() {
        return this.statusCode;
    }

    public void setStatusCode(int statusCode) {
        this.statusCode = statusCode;
    }

    public String toString() {
        return "HttpResult [statusCode=" + this.statusCode + ", body=" + this.body + "]";
    }
}
