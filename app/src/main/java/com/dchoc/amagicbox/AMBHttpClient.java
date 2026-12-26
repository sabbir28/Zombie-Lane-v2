package com.dchoc.amagicbox;

import android.util.Log;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

/* JADX INFO: loaded from: classes.dex */
public class AMBHttpClient {
    public static final String CONTENT_TYPE_JSON = "application/json";

    public HttpResult httpGet(String urlStr, int timeOut, String desc) {
        int code = 500;
        String body = null;
        if (desc == null) {
            desc = "";
        }
        HttpURLConnection connection = null;
        try {
            URL url = new URL(urlStr);
            connection = (HttpURLConnection) url.openConnection();
            connection.setRequestMethod("GET");
            connection.setConnectTimeout(timeOut * 1000);
            connection.setReadTimeout(timeOut * 1000);
            connection.setDoInput(true);

            long t = System.currentTimeMillis();
            if (AMagicBox.logEnabled) {
                Log.d(AMagicBox.TAG, String.format("%s: calling %s with timeOut of %d ms...", desc, urlStr, Integer.valueOf(timeOut)));
            }

            code = connection.getResponseCode();
            body = readStream(code >= 400 ? connection.getErrorStream() : connection.getInputStream());
            long t2 = System.currentTimeMillis() - t;

            if (AMagicBox.logEnabled) {
                Log.d(AMagicBox.TAG, String.format("HTTP GET Completed (%.3f s): %s: calling %s resulted in HTTP response code %d and body: %s", (t2 / 1000.0d), desc, urlStr, Integer.valueOf(code), body));
            }
        } catch (Throwable e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, String.format("HTTP GET Failed: %s: calling %s with timeOut of %d ms!", desc, urlStr, Integer.valueOf(timeOut)), e);
            }
            code = 500;
        } finally {
            if (connection != null) {
                try {
                    connection.disconnect();
                } catch (Throwable ignored) {
                }
            }
        }
        return new HttpResult(code, body);
    }

    public HttpResult httpPost(String urlStr, String data, String contentType, int timeOut, String desc) {
        int code = 500;
        String body = null;
        if (desc == null) {
            desc = "";
        }
        HttpURLConnection connection = null;
        try {
            URL url = new URL(urlStr);
            connection = (HttpURLConnection) url.openConnection();
            connection.setRequestMethod("POST");
            connection.setConnectTimeout(timeOut * 1000);
            connection.setReadTimeout(timeOut * 1000);
            connection.setDoOutput(true);
            connection.setDoInput(true);
            if (contentType != null) {
                connection.setRequestProperty("Content-Type", contentType);
            }

            if (AMagicBox.logEnabled) {
                Log.d(AMagicBox.TAG, String.format("%s: calling %s with payload %s and timeOut of %d ms...", desc, urlStr, data, Integer.valueOf(timeOut)));
            }

            long t = System.currentTimeMillis();
            if (data != null) {
                try (OutputStream os = connection.getOutputStream()) {
                    byte[] input = data.getBytes("UTF-8");
                    os.write(input, 0, input.length);
                }
            }

            code = connection.getResponseCode();
            body = readStream(code >= 400 ? connection.getErrorStream() : connection.getInputStream());
            long t2 = System.currentTimeMillis() - t;

            if (AMagicBox.logEnabled) {
                Log.d(AMagicBox.TAG, String.format("HTTP POST Completed (%.3f s): %s: calling %s resulted in HTTP response code %d and body:\n%s", (t2 / 1000.0d), desc, urlStr, Integer.valueOf(code), body));
            }
        } catch (Throwable e) {
            if (AMagicBox.logEnabled) {
                Log.e(AMagicBox.TAG, String.format("HTTP POST Failed: %s: calling %s with payload %s and timeOut of %d ms!", desc, urlStr, data, Integer.valueOf(timeOut)), e);
            }
            code = 500;
        } finally {
            if (connection != null) {
                try {
                    connection.disconnect();
                } catch (Throwable ignored) {
                }
            }
        }
        return new HttpResult(code, body);
    }

    private String readStream(java.io.InputStream inputStream) {
        if (inputStream == null) {
            return null;
        }
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(inputStream, "UTF-8"))) {
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line).append("\n");
            }
            return sb.toString().trim();
        } catch (Throwable e) {
            return null;
        }
    }
}
