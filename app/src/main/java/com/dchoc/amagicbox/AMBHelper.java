package com.dchoc.amagicbox;

import android.content.Context;
import android.content.SharedPreferences;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.util.Log;
import com.dchoc.idead.servlets.ServletRequest;
import com.tapjoy.TapjoyConstants;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class AMBHelper {
    private static final String BLKLISTED_ANDROID_ID = "9774d56d682e549c";
    private static final String SP_APP_UID_FIELD = "appUId";
    private static final String SP_NAME = "aMagicBox_sp.xml";

    public static String getPUid(Context c) {
        String pUid = null;
        try {
            TelephonyManager tManager = (TelephonyManager) c.getSystemService("phone");
            pUid = tManager.getDeviceId();
        } catch (Exception e) {
        }
        if (Utils.isEmptyOrNull(pUid)) {
            pUid = Settings.Secure.getString(c.getContentResolver(), TapjoyConstants.TJC_ANDROID_ID);
            if (pUid.equals(BLKLISTED_ANDROID_ID) || Utils.isEmptyOrNull(pUid)) {
                try {
                    Class<?> classSysProps = Class.forName("android.os.SystemProperties");
                    Method get = classSysProps.getMethod("get", String.class);
                    pUid = (String) get.invoke(classSysProps, "ro.serialno");
                } catch (Exception e2) {
                }
                if (Utils.isEmptyOrNull(pUid)) {
                    pUid = getAppUid(c);
                }
            }
        }
        String pUid2 = Utils.sha1(pUid);
        if (AMagicBox.logEnabled) {
            Log.v(AMagicBox.TAG, " hashed pUid:[ " + pUid2 + " ]");
        }
        return pUid2;
    }

    public static String getAppUid(Context c) {
        SharedPreferences sp = c.getSharedPreferences(SP_NAME, 0);
        String appUid = sp.getString(SP_APP_UID_FIELD, null);
        if (appUid == null) {
            appUid = Utils.sha1(UUID.randomUUID().toString());
            SharedPreferences.Editor editor = sp.edit();
            editor.putString(SP_APP_UID_FIELD, appUid);
            editor.commit();
        }
        if (AMagicBox.logEnabled) {
            Log.v(AMagicBox.TAG, "appUid:[ " + appUid + " ]");
        }
        return appUid;
    }

    public static String generateHash(JSONObject jsonParams, String secretKey) {
        if (jsonParams != null && jsonParams.length() > 0 && !Utils.isEmptyOrNull(secretKey)) {
            try {
                List<String> paramList = new ArrayList<>();
                Iterator<String> jsonPramItr = jsonParams.keys();
                while (jsonPramItr.hasNext()) {
                    paramList.add(jsonPramItr.next());
                }
                Collections.sort(paramList);
                StringBuilder sb = new StringBuilder();
                for (String paramName : paramList) {
                    sb.append(jsonParams.get(paramName));
                }
                return Utils.generateMD5(sb.append(secretKey).toString());
            } catch (Exception e) {
                if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, e.getMessage(), e);
                }
            }
        }
        return null;
    }

    public static String getQueryURLFromParams(Map<String, String> params) {
        StringBuffer urlParams = new StringBuffer("");
        if (params == null) {
            return urlParams.toString();
        }
        List<String> keys = new ArrayList<>(params.keySet());
        Collections.sort(keys);
        for (String s : keys) {
            if (urlParams.length() != 0) {
                urlParams = urlParams.append(ServletRequest.PARAMS_SEPARATOR);
            }
            urlParams = urlParams.append(s).append(ServletRequest.VALUE_SEPARATOR).append(params.get(s));
        }
        return urlParams.toString();
    }

    public static String getSignedQueryURL(Map<String, String> params, String key) {
        String urlParams = getQueryURLFromParams(params);
        String base = urlParams.replace(ServletRequest.PARAMS_SEPARATOR, "").replace(ServletRequest.VALUE_SEPARATOR, "");
        String sig = Utils.generateMD5(base + key);
        if (AMagicBox.logEnabled) {
            Log.i(AMagicBox.TAG, "CRM library generated sig " + sig + " from key " + key + " and sorted parameter list: " + base);
        }
        return urlParams + ServletRequest.SIGNATURE_PREFIX + sig;
    }

    public static int getRealCurrecyDelta(double realPrice) {
        return (int) (100.0d * realPrice);
    }

    public static Map<Constants.EventParameter, String> sanitizeOrCreateParameterMap(Map<Constants.EventParameter, String> parameters) {
        Map<Constants.EventParameter, String> sanitizedParameterMap = new HashMap<>();
        if (parameters != null) {
            for (Constants.EventParameter key : parameters.keySet()) {
                String value = parameters.get(key);
                if (value != null) {
                    if (value.length() > 255) {
                        value = value.trim().substring(0, 254);
                    }
                    sanitizedParameterMap.put(key, value);
                }
            }
        }
        return sanitizedParameterMap;
    }

    public static Map<String, String> convertMap(Map<Constants.EventParameter, String> parameters) {
        Map<String, String> simpleMap = new HashMap<>();
        if (parameters != null) {
            for (Constants.EventParameter key : parameters.keySet()) {
                simpleMap.put(key.getId(), parameters.get(key));
            }
        }
        return simpleMap;
    }
}
