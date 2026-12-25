package com.flurry.android;

import android.content.Context;
import android.net.Uri;
import android.os.AsyncTask;
import com.dchoc.hud.HUDButton;
import com.dchoc.idead.tracking.CRMEvents;
import org.apache.http.HttpResponse;

/* JADX INFO: loaded from: classes.dex */
final class ai extends AsyncTask<Void, Void, String> {
    private final String a = getClass().getSimpleName();
    private Context b;
    private String c;
    private /* synthetic */ bo d;

    @Override // android.os.AsyncTask
    protected final /* bridge */ /* synthetic */ String doInBackground(Void[] voidArr) {
        return a();
    }

    public ai(bo boVar, Context context, String str) {
        this.d = boVar;
        this.b = context;
        this.c = str;
    }

    private String a() {
        for (int i = 0; i < 5; i++) {
            try {
                if (Uri.parse(this.c).getScheme().equals("http")) {
                    if (bo.f(this.b) && !bo.e(this.b)) {
                        HttpResponse httpResponseA = ac.a(this.d.h, this.c, 10000, HUDButton.BUTTON_WINDOW_LEVEL_UP_CLOSE, false);
                        if (httpResponseA == null) {
                            continue;
                        } else {
                            int statusCode = httpResponseA.getStatusLine().getStatusCode();
                            if (statusCode == 200) {
                                String str = "Redirect URL found for: " + this.c;
                                return this.c;
                            }
                            if (statusCode >= 300 && statusCode < 400) {
                                String str2 = "NumRedirects: " + (i + 1);
                                if (httpResponseA.containsHeader(CRMEvents.LOCATION)) {
                                    this.c = httpResponseA.getFirstHeader(CRMEvents.LOCATION).getValue();
                                }
                            } else {
                                String str3 = "Bad Response status code: " + statusCode;
                                return null;
                            }
                        }
                    } else {
                        try {
                            Thread.sleep(100L);
                        } catch (InterruptedException e) {
                            e.getMessage();
                        }
                    }
                } else {
                    if (bo.a(this.b, this.c, "android.intent.action.VIEW")) {
                        return this.c;
                    }
                    return null;
                }
            } catch (Throwable th) {
                th.printStackTrace();
                return null;
            }
        }
        return null;
    }
}
