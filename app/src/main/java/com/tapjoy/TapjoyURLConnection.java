package com.tapjoy;

import android.net.Uri;
import com.dchoc.hud.HUDButton;
import com.dchoc.idead.servlets.ServletRequest;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.Hashtable;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class TapjoyURLConnection {
    private static final String TAPJOY_URL_CONNECTION = "TapjoyURLConnection";

    public String connectToURL(String str) {
        return connectToURL(str, "");
    }

    public String connectToURL(String str, String str2) {
        String string;
        try {
            String strReplaceAll = (str + str2).replaceAll(" ", ServletRequest.WHITE_SPACE_URL);
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "baseURL: " + str);
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "requestURL: " + strReplaceAll);
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(strReplaceAll).openConnection();
            httpURLConnection.setConnectTimeout(HUDButton.BUTTON_WINDOW_LEVEL_UP_CLOSE);
            httpURLConnection.setReadTimeout(30000);
            httpURLConnection.connect();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream(), "UTF-8"));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = bufferedReader.readLine()) != null) {
                sb.append(line).append('\n');
            }
            string = sb.toString().trim();
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "--------------------");
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "response size: " + string.length());
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "response: ");
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "" + string);
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "--------------------");
            return string;
        } catch (Exception e2) {
            TapjoyLog.e(TAPJOY_URL_CONNECTION, "Exception: " + e2.toString());
            return null;
        }
    }

    public String connectToURLwithPOST(String str, Hashtable<String, String> hashtable, Hashtable<String, String> hashtable2) {
        String string = null;
        try {
            String strReplaceAll = str.replaceAll(" ", ServletRequest.WHITE_SPACE_URL);
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "baseURL: " + str);
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "requestURL: " + strReplaceAll);

            StringBuilder postData = new StringBuilder();
            for (Map.Entry<String, String> entry : hashtable.entrySet()) {
                if (postData.length() > 0) postData.append("&");
                postData.append(URLEncoder.encode(entry.getKey(), "UTF-8")).append("=").append(URLEncoder.encode(entry.getValue(), "UTF-8"));
                TapjoyLog.i(TAPJOY_URL_CONNECTION, "key: " + entry.getKey() + ", value: " + Uri.encode(entry.getValue()));
            }
            if (hashtable2 != null && hashtable2.size() > 0) {
                for (Map.Entry<String, String> entry2 : hashtable2.entrySet()) {
                    if (postData.length() > 0) postData.append("&");
                    postData.append(URLEncoder.encode("data[" + entry2.getKey() + "]", "UTF-8")).append("=").append(URLEncoder.encode(entry2.getValue(), "UTF-8"));
                    TapjoyLog.i(TAPJOY_URL_CONNECTION, "key: " + entry2.getKey() + ", value: " + Uri.encode(entry2.getValue()));
                }
            }

            byte[] postDataBytes = postData.toString().getBytes("UTF-8");
            HttpURLConnection conn = (HttpURLConnection) new URL(strReplaceAll).openConnection();
            conn.setRequestMethod("POST");
            conn.setConnectTimeout(HUDButton.BUTTON_WINDOW_LEVEL_UP_CLOSE);
            conn.setReadTimeout(30000);
            conn.setDoOutput(true);
            conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
            conn.setRequestProperty("Content-Length", String.valueOf(postDataBytes.length));

            try (OutputStream os = conn.getOutputStream()) {
                os.write(postDataBytes);
            }

            int responseCode = conn.getResponseCode();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(responseCode >= 400 ? conn.getErrorStream() : conn.getInputStream(), "UTF-8"));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = bufferedReader.readLine()) != null) {
                sb.append(line).append('\n');
            }
            string = sb.toString().trim();

            TapjoyLog.i(TAPJOY_URL_CONNECTION, "--------------------");
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "response status: " + responseCode);
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "response size: " + string.length());
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "response: ");
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "" + string);
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "--------------------");
        } catch (Exception e3) {
            TapjoyLog.e(TAPJOY_URL_CONNECTION, "Exception: " + e3.toString());
        }
        return string;
    }

    public String getContentLength(String str) {
        String headerField;
        try {
            String strReplaceAll = str.replaceAll(" ", ServletRequest.WHITE_SPACE_URL);
            TapjoyLog.i(TAPJOY_URL_CONNECTION, "requestURL: " + strReplaceAll);
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(strReplaceAll).openConnection();
            httpURLConnection.setConnectTimeout(HUDButton.BUTTON_WINDOW_LEVEL_UP_CLOSE);
            httpURLConnection.setReadTimeout(30000);
            headerField = httpURLConnection.getHeaderField("content-length");
        } catch (Exception e) {
            TapjoyLog.e(TAPJOY_URL_CONNECTION, "Exception: " + e.toString());
            headerField = null;
        }
        TapjoyLog.i(TAPJOY_URL_CONNECTION, "content-length: " + headerField);
        return headerField;
    }
}
