package com.dchoc.compat;

import android.app.AlertDialog;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.os.Bundle;
import android.os.StrictMode;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import com.mascotcapsule.micro3d.v3.Graphics3D;
import com.tapjoy.TapjoyConstants;
import javax.microedition.lcdui.Displayable;
import javax.microedition.lcdui.IDCView;
import javax.microedition.midlet.MIDlet;

/* JADX INFO: loaded from: classes.dex */
public final class Compat {
    public static final String CHANNEL_ID = "zombielane_reminders";
    private static boolean sAllJoynAvailable;
    private static boolean sAllJoynChecked;
    private static String sDeviceId;

    private Compat() {
    }

    public static void ensureNotificationChannel(Context context) {
        if (Build.VERSION.SDK_INT >= 26) {
            try {
                NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
                if (notificationManager != null) {
                    notificationManager.createNotificationChannel(new NotificationChannel(CHANNEL_ID, "Game reminders", 3));
                }
            } catch (Throwable th) {
            }
        }
    }

    public static PendingIntent getActivities(Context context, int i, Intent[] intentArr, int i2) {
        return PendingIntent.getActivities(context, i, intentArr, piFlags(i2));
    }

    public static PendingIntent getActivities(Context context, int i, Intent[] intentArr, int i2, Bundle bundle) {
        return PendingIntent.getActivities(context, i, intentArr, piFlags(i2), bundle);
    }

    public static PendingIntent getActivity(Context context, int i, Intent intent, int i2) {
        return PendingIntent.getActivity(context, i, intent, piFlags(i2));
    }

    public static PendingIntent getBroadcast(Context context, int i, Intent intent, int i2) {
        return PendingIntent.getBroadcast(context, i, intent, piFlags(i2));
    }

    public static String getDeviceId(TelephonyManager telephonyManager) {
        String string;
        String str = sDeviceId;
        if (str != null) {
            return str;
        }
        try {
            MIDlet mIDletInstance = MIDlet.getMIDletInstance();
            if (mIDletInstance == null || (string = Settings.Secure.getString(mIDletInstance.getContentResolver(), TapjoyConstants.TJC_ANDROID_ID)) == null || string.length() == 0) {
                return "zombielane000000";
            }
            sDeviceId = string;
            return string;
        } catch (Throwable th) {
            return "zombielane000000";
        }
    }

    public static String getLine1Number(TelephonyManager telephonyManager) {
        return null;
    }

    public static PendingIntent getService(Context context, int i, Intent intent, int i2) {
        return PendingIntent.getService(context, i, intent, piFlags(i2));
    }

    public static String getSubscriberId(TelephonyManager telephonyManager) {
        return null;
    }

    public static boolean isAllJoynAvailable() {
        if (!sAllJoynChecked) {
            sAllJoynChecked = true;
            try {
                System.loadLibrary("alljoyn_java");
                sAllJoynAvailable = true;
            } catch (Throwable th) {
            }
        }
        return sAllJoynAvailable;
    }

    public static void onActivityCreate(Context context) {
        try {
            StrictMode.setThreadPolicy(new StrictMode.ThreadPolicy.Builder().permitAll().build());
        } catch (Throwable th) {
        }
        ensureNotificationChannel(context);
        showCredit(context);
    }

    private static int piFlags(int i) {
        return (Build.VERSION.SDK_INT < 23 || (100663296 & i) != 0) ? i : i | Graphics3D.PRIMITVE_QUADS;
    }

    public static Intent registerReceiver(Context context, BroadcastReceiver broadcastReceiver, IntentFilter intentFilter) {
        return Build.VERSION.SDK_INT >= 33 ? context.registerReceiver(broadcastReceiver, intentFilter, 2) : context.registerReceiver(broadcastReceiver, intentFilter);
    }

    public static void showCredit(Context context) {
        new AlertDialog.Builder(context).setTitle("Zombie Lane").setMessage("Fixed by SABBIR28.GITHUB.IO").setPositiveButton("OK", (DialogInterface.OnClickListener) null).show();
    }

    public static float sqrt(float f) {
        return (float) Math.sqrt(f);
    }

    public static void wakeRenderer() {
        try {
            IDCView view = Displayable.getView();
            if (view != null) {
                view.doRequestRender();
            }
        } catch (Throwable unused) {
        }
    }
}
