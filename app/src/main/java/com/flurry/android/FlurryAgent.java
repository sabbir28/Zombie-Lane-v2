package com.flurry.android;

import android.content.Context;
import android.view.ViewGroup;
import java.util.Map;

public class FlurryAgent {
    public static void onStartSession(Context context, String apiKey) {
    }

    public static void onEndSession(Context context) {
    }

    public static void logEvent(String eventId) {
    }

    public static void logEvent(String eventId, Map<String, String> parameters) {
    }

    public static void logEvent(String eventId, boolean timed) {
    }

    public static void logEvent(String eventId, Map<String, String> parameters, boolean timed) {
    }

    public static void endTimedEvent(String eventId) {
    }

    public static void onError(String errorId, String message, String errorClass) {
    }

    public static void onPageView() {
    }

    public static void setLogEnabled(boolean enabled) {
    }

    public static void setLogLevel(int logLevel) {
    }

    public static void setContinueSessionMillis(long millis) {
    }

    public static void setUseHttps(boolean useHttps) {
    }

    public static void setCaptureUncaughtExceptions(boolean isEnabled) {
    }

    public static void setUserId(String userId) {
    }

    public static void setUserCookies(Map<String, String> cookies) {
    }

    public static void setAge(int age) {
    }

    public static void setGender(byte gender) {
    }

    public static void setReportLocation(boolean reportLocation) {
    }

    public static void initializeAds(Context context) {
    }

    public static void setAdListener(Object listener) {
    }

    public static boolean isAdAvailable(Context context, String adSpace, FlurryAdSize size, long timeout) {
        return false;
    }

    public static boolean getAd(Context context, String adSpace, ViewGroup viewGroup, FlurryAdSize size, long timeout) {
        return false;
    }

    public static void removeAd(Context context, String adSpace, ViewGroup viewGroup) {
    }
}
