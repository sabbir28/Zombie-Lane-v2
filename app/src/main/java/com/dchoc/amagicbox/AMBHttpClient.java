package com.dchoc.amagicbox;

import android.util.Log;
import java.io.IOException;
import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.StatusLine;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.client.methods.HttpUriRequest;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.params.BasicHttpParams;
import org.apache.http.params.HttpConnectionParams;
import org.apache.http.params.HttpParams;
import org.apache.http.util.EntityUtils;

/* JADX INFO: loaded from: classes.dex */
public class AMBHttpClient {
    public static final String CONTENT_TYPE_JSON = "application/json";

    public HttpResult httpGet(String url, int timeOut, String desc) {
        int code;
        String body = null;
        if (desc == null) {
            desc = "";
        }
        try {
            HttpUriRequest httpGet = new HttpGet(url);
            HttpParams hpParams = new BasicHttpParams();
            HttpConnectionParams.setConnectionTimeout(hpParams, timeOut * 1000);
            HttpConnectionParams.setSoTimeout(hpParams, timeOut * 1000);
            HttpClient client = new DefaultHttpClient(hpParams);
            long t = System.currentTimeMillis();
            if (AMagicBox.logEnabled) {
                Log.d(AMagicBox.TAG, String.format("%s: calling %s with timeOut of %d ms...", desc, url, Integer.valueOf(timeOut)));
            }
            HttpResponse response = client.execute(httpGet);
            long t2 = System.currentTimeMillis() - t;
            StatusLine statusLine = response.getStatusLine();
            code = statusLine.getStatusCode();
            body = getBody(response.getEntity());
            if (AMagicBox.logEnabled) {
                Log.d(AMagicBox.TAG, String.format("HTTP GET Completed (" + (t2 / 1000.0d) + " s): %s: calling %s with timeOut of %d ms resulted in HTTP response code %d and body: %s", desc, url, Integer.valueOf(timeOut), Integer.valueOf(code), body));
            }
        } catch (Throwable e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, String.format("HTTP GET Failed: %s: calling %s with timeOut of %d ms!", desc, url, Integer.valueOf(timeOut)), e);
            }
            code = 500;
        }
        return new HttpResult(code, body);
    }

    public HttpResult httpPost(String url, String data, String contentType, int timeOut, String desc) {
        int code;
        String body = null;
        if (desc == null) {
            desc = "";
        }
        try {
            HttpParams hpParams = new BasicHttpParams();
            HttpConnectionParams.setConnectionTimeout(hpParams, timeOut * 1000);
            HttpConnectionParams.setSoTimeout(hpParams, timeOut * 1000);
            HttpClient client = new DefaultHttpClient(hpParams);
            HttpPost httpPost = new HttpPost(url);
            httpPost.addHeader("Content-Type", contentType);
            httpPost.setEntity(new StringEntity(data));
            if (AMagicBox.logEnabled) {
                Log.d(AMagicBox.TAG, String.format("%s: calling %s with payload %s and timeOut of %d ms...", desc, url, data, Integer.valueOf(timeOut)));
            }
            long t = System.currentTimeMillis();
            HttpResponse response = client.execute(httpPost);
            long t2 = System.currentTimeMillis() - t;
            StatusLine statusLine = response.getStatusLine();
            code = statusLine.getStatusCode();
            body = getBody(response.getEntity());
            if (AMagicBox.logEnabled) {
                Log.d(AMagicBox.TAG, String.format("HTTP POST Completed (" + (t2 / 1000.0d) + " s): %s: calling %s with payload %s and timeOut of %d ms resulted in HTTP response code %d and body:\n%s", desc, url, data, Integer.valueOf(timeOut), Integer.valueOf(code), body));
            }
        } catch (Throwable e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, String.format("HTTP POST Failed: %s: calling %s with payload %s and timeOut of %d ms!", desc, url, data, Integer.valueOf(timeOut)), e);
            }
            code = 500;
        }
        return new HttpResult(code, body);
    }

    private String getBody(HttpEntity entity) throws IOException {
        if (entity == null) {
            return null;
        }
        String body = EntityUtils.toString(entity);
        return body;
    }
}
