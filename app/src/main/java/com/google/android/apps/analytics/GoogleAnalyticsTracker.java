package com.google.android.apps.analytics;

import android.content.Context;

public class GoogleAnalyticsTracker {
    private static final GoogleAnalyticsTracker INSTANCE = new GoogleAnalyticsTracker();

    public static GoogleAnalyticsTracker getInstance() {
        return INSTANCE;
    }

    public void startNewSession(String accountId, Context context) {
    }

    public void startNewSession(String accountId, int dispatchPeriod, Context context) {
    }

    public void trackPageView(String pageUrl) {
    }

    public void trackEvent(String category, String action, String label, int value) {
    }

    public void dispatch() {
    }

    public void stopSession() {
    }
}
