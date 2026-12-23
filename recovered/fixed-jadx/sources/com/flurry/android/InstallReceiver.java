package com.flurry.android;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Log;
import com.dchoc.idead.servlets.ServletRequest;
import java.io.File;
import java.io.FileInputStream;
import java.net.URLDecoder;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class InstallReceiver extends BroadcastReceiver {
    private final Handler a;
    private File b = null;

    public InstallReceiver() {
        HandlerThread handlerThread = new HandlerThread("InstallReceiver");
        handlerThread.start();
        this.a = new Handler(handlerThread.getLooper());
    }

    static Map<String, List<String>> a(String str) {
        HashMap map = new HashMap();
        String[] strArrSplit = str.split(ServletRequest.PARAMS_SEPARATOR);
        int length = strArrSplit.length;
        for (int i = 0; i < length; i++) {
            String[] strArrSplit2 = strArrSplit[i].split(ServletRequest.VALUE_SEPARATOR);
            if (strArrSplit2.length != 2) {
                bm.a("InstallReceiver", "Invalid referrer Element: " + strArrSplit[i] + " in referrer tag " + str);
            } else {
                String strDecode = URLDecoder.decode(strArrSplit2[0]);
                String strDecode2 = URLDecoder.decode(strArrSplit2[1]);
                if (map.get(strDecode) == null) {
                    map.put(strDecode, new ArrayList());
                }
                ((List) map.get(strDecode)).add(strDecode2);
            }
        }
        StringBuilder sb = new StringBuilder();
        if (map.get("utm_source") == null) {
            sb.append("Campaign Source is missing.\n");
        }
        if (map.get("utm_medium") == null) {
            sb.append("Campaign Medium is missing.\n");
        }
        if (map.get("utm_campaign") == null) {
            sb.append("Campaign Name is missing.\n");
        }
        if (sb.length() > 0) {
            Log.w("Detected missing referrer keys", sb.toString());
        }
        return map;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String b(File file) throws Throwable {
        FileInputStream fileInputStream;
        Throwable th;
        StringBuffer stringBuffer;
        try {
            fileInputStream = new FileInputStream(file);
            try {
                try {
                    stringBuffer = new StringBuffer();
                    try {
                        byte[] bArr = new byte[1024];
                        while (true) {
                            int i = fileInputStream.read(bArr);
                            if (i <= 0) {
                                break;
                            }
                            stringBuffer.append(new String(bArr, 0, i));
                        }
                        ac.a(fileInputStream);
                    } catch (Throwable th2) {
                        th = th2;
                        bm.b("InstallReceiver", "Error when loading persistent file", th);
                        ac.a(fileInputStream);
                    }
                } catch (Throwable th3) {
                    th = th3;
                    stringBuffer = null;
                }
            } catch (Throwable th4) {
                th = th4;
                ac.a(fileInputStream);
                throw th;
            }
        } catch (Throwable th5) {
            fileInputStream = null;
            th = th5;
            ac.a(fileInputStream);
            throw th;
        }
        if (stringBuffer != null) {
            return stringBuffer.toString();
        }
        return null;
    }

    private synchronized void b(String str) {
        this.a.post(new bc(this, str));
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        bm.c("InstallReceiver", "Received an Install nofication of " + intent.getAction());
        this.b = context.getFileStreamPath(".flurryinstallreceiver.");
        bm.c("InstallReceiver", "fInstallReceiverFile is " + this.b);
        if (FlurryAgent.isCaptureUncaughtExceptions()) {
            Thread.setDefaultUncaughtExceptionHandler(new FlurryAgent.FlurryDefaultExceptionHandler());
        }
        String string = intent.getExtras().getString("referrer");
        bm.c("InstallReceiver", "Received an Install referrer of " + string);
        if (string == null || !"com.android.vending.INSTALL_REFERRER".equals(intent.getAction())) {
            bm.c("InstallReceiver", "referrer is null");
            return;
        }
        if (!string.contains(ServletRequest.VALUE_SEPARATOR)) {
            bm.c("InstallReceiver", "referrer is before decoding: " + string);
            string = URLDecoder.decode(string);
            bm.c("InstallReceiver", "referrer is: " + string);
        }
        b(string);
    }
}
