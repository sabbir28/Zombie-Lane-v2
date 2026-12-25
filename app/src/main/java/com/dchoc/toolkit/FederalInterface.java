package com.dchoc.toolkit;

import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.telephony.TelephonyManager;
import com.dchoc.amagicbox.AMBHttpClient;
import com.dchoc.idead.servlets.GetAccountInformation;
import com.dchoc.iphonewrappers.DeviceWrapper;
import com.tapjoy.TapjoyConstants;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import javax.microedition.io.Connector;
import javax.microedition.io.HttpConnection;
import javax.microedition.midlet.MIDlet;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class FederalInterface {
    private static final String FEDERAL_GAME_ID = "Dead_Android";
    private static final String GAME_SECRET_KEY = "EGMOZ3V9V8UH52KWLX5CNZBIR";
    public static final int ZOMBIE_CASH_CURRENCY_ID = 85;
    public static final int ZOMBIE_COIN_CURRENCY_ID = 86;
    private static String FEDERAL_DEV_SERVER_TRACK_START_URL = "http://federaldev.digitalchocolate.com/account/track_start_mobile_session";
    private static String FEDERAL_LIVE_SERVER_TRACK_START_URL = "http://federal.digitalchocolate.com/account/track_start_mobile_session";
    private static String FEDERAL_STAGE_SERVER_TRACK_START_URL = "http://federalstage.digitalchocolate.com/account/track_start_mobile_session";
    private static String FEDERAL_CURRENT_SERVER_TRACK_START_URL = FEDERAL_LIVE_SERVER_TRACK_START_URL;
    private static String FEDERAL_STAGE_SERVER_TRACK_PURCHASE_URL = "http://federalstage.digitalchocolate.com/payment/track_mobile_purchase";
    private static String FEDERAL_DEV_SERVER_TRACK_PURCHASE_URL = "http://federaldev.digitalchocolate.com/payment/track_mobile_purchase";
    private static String FEDERAL_LIVE_SERVER_TRACK_PURCHASE_URL = "http://federal.digitalchocolate.com/payment/track_mobile_purchase";
    private static String FEDERAL_CURRENT_SERVER_TRACK_PURCHASE_URL = FEDERAL_LIVE_SERVER_TRACK_PURCHASE_URL;
    private static String PREFS_NAME = "com.dchoc.aDead.fed.session.info";

    private static boolean checkForNetwork() {
        ConnectivityManager connectivityManager = (ConnectivityManager) MIDlet.getMIDletInstance().getSystemService("connectivity");
        return connectivityManager.getNetworkInfo(0).isAvailable() || connectivityManager.getNetworkInfo(1).isAvailable();
    }

    private static String generateMD5(String str) {
        byte[] bytes;
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            try {
                bytes = str.getBytes("UTF-8");
            } catch (UnsupportedEncodingException e) {
                bytes = str.getBytes();
            }
            StringBuilder sb = new StringBuilder();
            byte[] bArrDigest = messageDigest.digest(bytes);
            for (byte b : bArrDigest) {
                sb.append(Integer.toHexString((b & 240) >>> 4));
                sb.append(Integer.toHexString(b & 15));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e2) {
            throw new RuntimeException(e2);
        }
    }

    private static String[] getAllPendingSessionData() {
        SharedPreferences sharedPreferences = MIDlet.getMIDletInstance().getSharedPreferences(PREFS_NAME, 0);
        String[] strArr = new String[sharedPreferences.getAll().size()];
        for (int i = 0; i < strArr.length; i++) {
            strArr[i] = sharedPreferences.getString("session_" + i, null);
            System.out.println("allPendingSessionData[i] = " + strArr[i]);
        }
        return strArr;
    }

    private static void makeConnection(String str, String str2) throws JSONException, IOException {
        HttpConnection httpConnection = (HttpConnection) Connector.open(str);
        httpConnection.setRequestMethod(HttpConnection.POST);
        httpConnection.setRequestProperty("Content-Type", AMBHttpClient.CONTENT_TYPE_JSON);
        httpConnection.setRequestProperty("Accept", AMBHttpClient.CONTENT_TYPE_JSON);
        OutputStream outputStreamOpenOutputStream = httpConnection.openOutputStream();
        outputStreamOpenOutputStream.write(str2.getBytes());
        outputStreamOpenOutputStream.flush();
        readFromInputStream(httpConnection);
        outputStreamOpenOutputStream.close();
    }

    private static void persistSessionData(String str) {
        System.out.println("FederalInterface.persistSessionData");
        SharedPreferences sharedPreferences = MIDlet.getMIDletInstance().getSharedPreferences(PREFS_NAME, 0);
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        editorEdit.putString("session_" + sharedPreferences.getAll().size(), str);
        editorEdit.commit();
        getAllPendingSessionData();
    }

    private static void readFromInputStream(HttpConnection httpConnection) {
        int i = 0;
        try {
            httpConnection.getResponseCode();
            byte[] bArr = new byte[4096];
            DataInputStream dataInputStream = new DataInputStream(httpConnection.openInputStream());
            StringBuffer stringBuffer = new StringBuffer();
            while (true) {
                int i2 = dataInputStream.read(bArr);
                if (i2 == -1) {
                    dataInputStream.close();
                    return;
                } else {
                    stringBuffer.append(new String(bArr, 0, i2));
                    i += i2;
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private static void resetAllSessionData() {
        SharedPreferences.Editor editorEdit = MIDlet.getMIDletInstance().getSharedPreferences(PREFS_NAME, 0).edit();
        editorEdit.clear();
        editorEdit.commit();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void startSessionInFed() {
        return;
    }

    private static void startSessionInFedUnused() {
        String deviceId = null;
        try {
            deviceId = ((TelephonyManager) MIDlet.getMIDletInstance().getSystemService("phone")).getDeviceId();
        } catch (Exception e) {
        }
        if (deviceId == null || deviceId.length() == 0) {
            deviceId = DeviceWrapper.getUDID();
        }
        long jCurrentTimeMillis = System.currentTimeMillis() / 1000;
        String strGenerateMD5 = generateMD5(FEDERAL_GAME_ID + deviceId + jCurrentTimeMillis + GAME_SECRET_KEY);
        String str = FEDERAL_CURRENT_SERVER_TRACK_START_URL;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("ad_id", deviceId);
            jSONObject.put("game_id", FEDERAL_GAME_ID);
            jSONObject.put("start_at", jCurrentTimeMillis);
            jSONObject.put("hash", strGenerateMD5);
            if (!checkForNetwork()) {
                persistSessionData(jSONObject.toString());
                return;
            }
            String[] allPendingSessionData = getAllPendingSessionData();
            if (allPendingSessionData.length != 0) {
                for (String str2 : allPendingSessionData) {
                    makeConnection(str, str2);
                }
                resetAllSessionData();
            }
            makeConnection(str, jSONObject.toString());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void startUserSessionInFed() {
        new Thread() { // from class: com.dchoc.toolkit.FederalInterface.1
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                FederalInterface.startSessionInFed();
            }
        }.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void trackPurchase(int i, String str, int i2, String str2, String str3, int i3) {
        String deviceId = null;
        try {
            deviceId = ((TelephonyManager) MIDlet.getMIDletInstance().getSystemService("phone")).getDeviceId();
        } catch (Exception e) {
        }
        if (deviceId == null || deviceId.length() == 0) {
            deviceId = DeviceWrapper.getUDID();
        }
        long jCurrentTimeMillis = System.currentTimeMillis() / 1000;
        String strGenerateMD5 = generateMD5(FEDERAL_GAME_ID + deviceId + i3 + i2 + str2 + i + str + jCurrentTimeMillis + GAME_SECRET_KEY);
        String str4 = FEDERAL_CURRENT_SERVER_TRACK_PURCHASE_URL;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("game_id", FEDERAL_GAME_ID);
            jSONObject.put("ad_id", deviceId);
            jSONObject.put(TapjoyConstants.TJC_CURRENCY_ID, i3);
            jSONObject.put("payment_type", i2);
            jSONObject.put("transaction_id", str2);
            jSONObject.put(GetAccountInformation.ELEMENT_AMOUNT, i);
            jSONObject.put("price", str);
            jSONObject.put("price_currency", str3);
            jSONObject.put("game_currency_id", i3);
            jSONObject.put("created_at", jCurrentTimeMillis);
            jSONObject.put("hash", strGenerateMD5);
            makeConnection(str4, jSONObject.toString());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void trackPurchaseInFed(final int i, final String str, final int i2, final String str2, final String str3, final int i3) {
        new Thread() { // from class: com.dchoc.toolkit.FederalInterface.2
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                FederalInterface.trackPurchase(i, str, i2, str2, str3, i3);
            }
        }.start();
    }
}
