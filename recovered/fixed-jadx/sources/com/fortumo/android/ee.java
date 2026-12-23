package com.fortumo.android;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Handler;
import android.os.Looper;
import java.io.IOException;
import org.apache.http.HttpResponse;
import org.apache.http.HttpVersion;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.client.params.HttpClientParams;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.params.BasicHttpParams;
import org.apache.http.params.HttpConnectionParams;
import org.apache.http.params.HttpProtocolParams;

/* JADX INFO: loaded from: classes.dex */
public abstract class ee {
    public static String a;
    protected Context b;
    private HttpClient c;
    private volatile HttpGet d;

    public ee(Context context) {
        BasicHttpParams basicHttpParams = new BasicHttpParams();
        HttpProtocolParams.setVersion(basicHttpParams, HttpVersion.HTTP_1_1);
        HttpConnectionParams.setStaleCheckingEnabled(basicHttpParams, false);
        HttpConnectionParams.setSocketBufferSize(basicHttpParams, 8192);
        HttpClientParams.setRedirecting(basicHttpParams, true);
        this.c = new DefaultHttpClient(basicHttpParams);
        this.b = context;
    }

    protected static String a(String... strArr) {
        StringBuilder sb = new StringBuilder();
        for (String str : strArr) {
            sb.append(str);
        }
        return ck.a(sb.toString());
    }

    protected final ez a(eh ehVar) {
        HttpResponse httpResponseExecute;
        String str = "Firing GET request to " + ehVar.a.toString();
        HttpConnectionParams.setConnectionTimeout(this.c.getParams(), ehVar.c);
        HttpConnectionParams.setSoTimeout(this.c.getParams(), ehVar.c);
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.b.getSystemService("connectivity")).getActiveNetworkInfo();
        int i = 0;
        while (true) {
            int i2 = i;
            this.d = new HttpGet(ehVar.a);
            if (a != null) {
                this.d.setHeader("User-Agent", a);
                String str2 = "User agent : " + a;
            }
            if (activeNetworkInfo == null) {
                break;
            }
            try {
                if (activeNetworkInfo.getState() == NetworkInfo.State.DISCONNECTED) {
                    break;
                }
                httpResponseExecute = this.c.execute(this.d);
                try {
                    ez ezVar = new ez(httpResponseExecute.getEntity().getContent(), httpResponseExecute.getStatusLine().getStatusCode());
                    a(ezVar);
                    return ezVar;
                } catch (IOException e) {
                    e = e;
                    if (i2 >= ehVar.b - 1 || ((e instanceof ed) && ((ed) e).a())) {
                        return new ez(e);
                    }
                    try {
                        httpResponseExecute.getEntity().consumeContent();
                        httpResponseExecute.getEntity().getContent().close();
                    } catch (Exception e2) {
                    }
                    this.d.abort();
                    try {
                        Thread.sleep(ehVar.d);
                    } catch (InterruptedException e3) {
                    }
                    i = i2 + 1;
                }
            } catch (IOException e4) {
                e = e4;
                httpResponseExecute = null;
            }
            i = i2 + 1;
        }
        throw new ed(true, -2, "current data connectivity is in disconnected state");
    }

    protected void a(ez ezVar) {
    }

    public final void b(eh ehVar) {
        new ef(this, ehVar, new Handler(Looper.getMainLooper())).start();
    }

    protected void b(ez ezVar) {
    }

    public void d() {
        this.d.abort();
    }
}
