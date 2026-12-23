package com.dchoc.amagicbox;

import android.content.Context;
import android.content.SharedPreferences;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.util.Log;
import com.dchoc.compat.Compat;
import com.dchoc.idead.servlets.ServletRequest;
import com.tapjoy.TapjoyConstants;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class AMBHelper {
    private static final String BLKLISTED_ANDROID_ID = "9774d56d682e549c";
    private static final String SP_APP_UID_FIELD = "appUId";
    private static final String SP_NAME = "aMagicBox_sp.xml";

    public static Map<String, String> convertMap(Map<Constants.EventParameter, String> map) {
        HashMap map2 = new HashMap();
        if (map != null) {
            for (Constants.EventParameter eventParameter : map.keySet()) {
                map2.put(eventParameter.getId(), map.get(eventParameter));
            }
        }
        return map2;
    }

    public static String generateHash(JSONObject jSONObject, String str) {
        if (jSONObject != null && jSONObject.length() > 0 && !Utils.isEmptyOrNull(str)) {
            try {
                ArrayList arrayList = new ArrayList();
                Iterator<String> itKeys = jSONObject.keys();
                while (itKeys.hasNext()) {
                    arrayList.add(itKeys.next());
                }
                Collections.sort(arrayList);
                StringBuilder sb = new StringBuilder();
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    sb.append(jSONObject.get((String) it.next()));
                }
                return Utils.generateMD5(sb.append(str).toString());
            } catch (Exception e) {
                if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, e.getMessage(), e);
                }
            }
        }
        return null;
    }

    public static String getAppUid(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences(SP_NAME, 0);
        String string = sharedPreferences.getString(SP_APP_UID_FIELD, null);
        if (string == null) {
            string = Utils.sha1(UUID.randomUUID().toString());
            SharedPreferences.Editor editorEdit = sharedPreferences.edit();
            editorEdit.putString(SP_APP_UID_FIELD, string);
            editorEdit.commit();
        }
        if (AMagicBox.logEnabled) {
            Log.v(AMagicBox.TAG, "appUid:[ " + string + " ]");
        }
        return string;
    }

    public static String getPUid(Context context) {
        String string = null;
        try {
            string = Compat.getDeviceId((TelephonyManager) context.getSystemService("phone"));
        } catch (Exception e) {
        }
        if (Utils.isEmptyOrNull(string)) {
            string = Settings.Secure.getString(context.getContentResolver(), TapjoyConstants.TJC_ANDROID_ID);
            if (string.equals(BLKLISTED_ANDROID_ID) || Utils.isEmptyOrNull(string)) {
                try {
                    Class<?> cls = Class.forName("android.os.SystemProperties");
                    string = (String) cls.getMethod("get", String.class).invoke(cls, "ro.serialno");
                } catch (Exception e2) {
                }
                if (Utils.isEmptyOrNull(string)) {
                    string = getAppUid(context);
                }
            }
        }
        String strSha1 = Utils.sha1(string);
        if (AMagicBox.logEnabled) {
            Log.v(AMagicBox.TAG, " hashed pUid:[ " + strSha1 + " ]");
        }
        return strSha1;
    }

    public static String getQueryURLFromParams(Map<String, String> map) {
        StringBuffer stringBuffer = new StringBuffer("");
        if (map == null) {
            return stringBuffer.toString();
        }
        ArrayList<String> arrayList = new ArrayList(map.keySet());
        Collections.sort(arrayList);
        for (String str : arrayList) {
            if (stringBuffer.length() != 0) {
                stringBuffer = stringBuffer.append(ServletRequest.PARAMS_SEPARATOR);
            }
            stringBuffer = stringBuffer.append(str).append(ServletRequest.VALUE_SEPARATOR).append(map.get(str));
        }
        return stringBuffer.toString();
    }

    public static int getRealCurrecyDelta(double d) {
        return (int) (100.0d * d);
    }

    public static String getSignedQueryURL(Map<String, String> map, String str) {
        String queryURLFromParams = getQueryURLFromParams(map);
        String strReplace = queryURLFromParams.replace(ServletRequest.PARAMS_SEPARATOR, "").replace(ServletRequest.VALUE_SEPARATOR, "");
        String strGenerateMD5 = Utils.generateMD5(strReplace + str);
        if (AMagicBox.logEnabled) {
            Log.i(AMagicBox.TAG, "CRM library generated sig " + strGenerateMD5 + " from key " + str + " and sorted parameter list: " + strReplace);
        }
        return queryURLFromParams + ServletRequest.SIGNATURE_PREFIX + strGenerateMD5;
    }

    public static Map<Constants.EventParameter, String> sanitizeOrCreateParameterMap(Map<Constants.EventParameter, String> map) {
        HashMap map2 = new HashMap();
        if (map != null) {
            for (Constants.EventParameter eventParameter : map.keySet()) {
                String strSubstring = map.get(eventParameter);
                if (strSubstring != null) {
                    if (strSubstring.length() > 255) {
                        strSubstring = strSubstring.trim().substring(0, 254);
                    }
                    map2.put(eventParameter, strSubstring);
                }
            }
        }
        return map2;
    }
}
