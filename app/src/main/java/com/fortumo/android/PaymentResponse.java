package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
public class PaymentResponse {
    private long a;
    private int b;
    private String c;
    private String d;
    private String e;
    private String f;
    private String g;
    private String h;
    private String i;
    private String j;
    private String k;

    protected PaymentResponse() {
    }

    public PaymentResponse(df dfVar) {
        this.a = dfVar.b();
        this.b = dfVar.f();
        this.c = dfVar.d();
        this.d = dfVar.A();
        this.e = dfVar.n();
        this.f = dfVar.i();
        this.g = dfVar.g();
        this.i = dfVar.q();
        this.h = dfVar.p();
        this.j = dfVar.r();
        this.k = dfVar.s();
    }

    public long getMessageId() {
        return this.a;
    }

    public int getBillingStatus() {
        return this.b;
    }

    public String getProductName() {
        return this.c;
    }

    public String getPaymentCode() {
        return this.e;
    }

    public String getUserId() {
        return this.f;
    }

    public String getServiceId() {
        return this.g;
    }

    public String getCreditName() {
        return this.h;
    }

    public String getCreditAmount() {
        return this.i;
    }

    public String getPriceCurrency() {
        return this.j;
    }

    public String getPriceAmount() {
        return this.k;
    }

    protected final void a(long j) {
        this.a = j;
    }

    protected final void a(int i) {
        this.b = i;
    }

    protected final void a(String str) {
        this.c = str;
    }

    protected final void b(String str) {
        this.e = str;
    }

    protected final void c(String str) {
        this.f = str;
    }

    protected final void d(String str) {
        this.g = str;
    }

    protected final void e(String str) {
        this.h = str;
    }

    protected final void f(String str) {
        this.i = str;
    }

    protected final void g(String str) {
        this.j = str;
    }

    protected final void h(String str) {
        this.k = str;
    }

    protected final void i(String str) {
        this.d = str;
    }

    public String getSku() {
        return this.d;
    }
}
