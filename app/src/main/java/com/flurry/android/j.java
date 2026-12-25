package com.flurry.android;

import android.util.Log;
import com.google.ads.Ad;
import com.google.ads.AdListener;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
final class j implements AdListener {
    private /* synthetic */ ab a;

    j(ab abVar) {
        this.a = abVar;
    }

    public final void onReceiveAd(Ad ad) {
        this.a.onAdFilled(Collections.emptyMap());
        Log.d("FlurryAgent", "Admob Interstitial received takeover.");
        this.a.onAdShown(Collections.emptyMap());
        this.a.f.show();
    }

    public final void onFailedToReceiveAd(Ad ad, com.google.ads.AdRequest.ErrorCode errorCode) {
        this.a.onAdUnFilled(Collections.emptyMap());
        Log.d("FlurryAgent", "Admob Interstitial failed to receive takeover.");
    }

    public final void onPresentScreen(Ad ad) {
        Log.d("FlurryAgent", "Admob Interstitial present on screen.");
    }

    public final void onDismissScreen(Ad ad) {
        this.a.onAdClosed(Collections.emptyMap());
        Log.i("FlurryAgent", "Admob Interstitial dismissed from screen.");
    }

    public final void onLeaveApplication(Ad ad) {
        this.a.onAdClicked(Collections.emptyMap());
        Log.i("FlurryAgent", "Admob Interstitial leave application.");
    }
}
