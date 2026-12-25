package com.dchoc;

import android.accounts.Account;
import android.accounts.AccountManager;
import android.app.Activity;
import android.app.Application;
import android.graphics.BitmapFactory;
import android.net.ConnectivityManager;
import android.net.wifi.WifiManager;
import android.util.Log;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public class IFAndroidHelper {
    public static final boolean CALL_MIDLET_RUN_FROM_GL_VIEW_DRAW_FRAME = true;
    public static final float IPHONE_HEIGHT = 320.0f;
    public static final float IPHONE_WIDTH = 480.0f;
    private static IFAndroidHelper instance = null;
    private float actualHeight;
    private float actualWidth;
    private boolean backKeyPressValid;
    private boolean backKeyPressed;
    private BitmapFactory.Options bmfOptions;
    private Activity currentActivity;
    private boolean wasPaused;

    private IFAndroidHelper() {
        this.bmfOptions = null;
        if (this.bmfOptions == null) {
            this.bmfOptions = new BitmapFactory.Options();
            this.bmfOptions.inTempStorage = new byte[16384];
            this.bmfOptions.inInputShareable = true;
            this.bmfOptions.inPurgeable = true;
        }
    }

    public static IFAndroidHelper getInstance() {
        if (instance == null) {
            instance = new IFAndroidHelper();
        }
        return instance;
    }

    public void checkAndSetBackKeyValidity() {
        this.backKeyPressValid = this.backKeyPressed;
        this.backKeyPressed = false;
    }

    public void enableWifi() {
    }

    public float getActualHeight() {
        return this.actualHeight;
    }

    public float getActualWidth() {
        return this.actualWidth;
    }

    public BitmapFactory.Options getBmpFactoryOptions() {
        return this.bmfOptions;
    }

    public Activity getCurrentActivity() {
        return this.currentActivity;
    }

    public Application getCurrentApplicationInstance() {
        return this.currentActivity.getApplication();
    }

    public String gmailAccountName() {
        String str = null;
        for (Account account : ((AccountManager) this.currentActivity.getSystemService("account")).getAccounts()) {
            System.out.println("Account Type = " + account.type);
            if (account.type.equalsIgnoreCase("com.google")) {
                str = account.name;
                break;
            }
        }
        if (str == null) {
            return "default";
        }
        return str.indexOf("@") != -1 ? str.substring(0, str.indexOf("@")) : str;
    }

    public void inValidateBackKeyPress() {
        this.backKeyPressValid = false;
    }

    public boolean isBackKeyPressValid() {
        return this.backKeyPressValid;
    }

    public boolean isWiFiAvailable() {
        boolean zBooleanValue;
        boolean zIsAvailable = ((ConnectivityManager) this.currentActivity.getSystemService("connectivity")).getNetworkInfo(1).isAvailable();
        if (!zIsAvailable) {
            WifiManager wifiManager = (WifiManager) getCurrentActivity().getSystemService("wifi");
            Method[] declaredMethods = wifiManager.getClass().getDeclaredMethods();
            int length = declaredMethods.length;
            int i = 0;
            while (i < length) {
                Method method = declaredMethods[i];
                if ("isWifiApEnabled".equals(method.getName())) {
                    try {
                        zBooleanValue = ((Boolean) method.invoke(wifiManager, new Object[0])).booleanValue();
                    } catch (Exception e) {
                        e.printStackTrace();
                        zBooleanValue = zIsAvailable;
                    }
                } else {
                    zBooleanValue = zIsAvailable;
                }
                i++;
                zIsAvailable = zBooleanValue;
            }
        }
        return zIsAvailable;
    }

    public boolean isWifiEnabled() {
        boolean zBooleanValue;
        boolean zIsWifiEnabled = ((WifiManager) this.currentActivity.getSystemService("wifi")).isWifiEnabled();
        if (!zIsWifiEnabled) {
            WifiManager wifiManager = (WifiManager) getCurrentActivity().getSystemService("wifi");
            Method[] declaredMethods = wifiManager.getClass().getDeclaredMethods();
            int length = declaredMethods.length;
            int i = 0;
            while (i < length) {
                Method method = declaredMethods[i];
                if ("isWifiApEnabled".equals(method.getName())) {
                    try {
                        zBooleanValue = ((Boolean) method.invoke(wifiManager, new Object[0])).booleanValue();
                    } catch (Exception e) {
                        e.printStackTrace();
                        zBooleanValue = zIsWifiEnabled;
                    }
                } else {
                    zBooleanValue = zIsWifiEnabled;
                }
                i++;
                zIsWifiEnabled = zBooleanValue;
            }
        }
        return zIsWifiEnabled;
    }

    public int scaleToIphoneXDimension(float f) {
        return (int) ((480.0f * f) / this.actualWidth);
    }

    public int scaleToIphoneYDimension(float f) {
        return (int) ((320.0f * f) / this.actualHeight);
    }

    public int scaledValueXDimension(float f) {
        return (int) (((double) ((this.actualWidth * f) / 480.0f)) + 0.5d);
    }

    public int scaledValueYDimension(float f) {
        return (int) (((double) ((this.actualHeight * f) / 320.0f)) + 0.5d);
    }

    public void setActualHeight(float f) {
        this.actualHeight = f;
    }

    public void setActualWidth(float f) {
        this.actualWidth = f;
    }

    public void setBackKeyPressed() {
        this.backKeyPressed = true;
    }

    public void setCurrentActivity(Activity activity) {
        Log.i(AllJoynService.TAG, "IFAH$setCurrentActivity " + activity.getComponentName());
        this.currentActivity = activity;
    }

    public void setWasPaused(boolean z) {
        this.wasPaused = z;
    }

    public boolean wasPaused() {
        return this.wasPaused;
    }
}
