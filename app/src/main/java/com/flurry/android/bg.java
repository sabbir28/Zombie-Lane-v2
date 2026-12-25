package com.flurry.android;

import android.util.Log;
import com.google.ads.Ad;
import com.google.ads.AdListener;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
final class bg implements AdListener {
    private /* synthetic */ ab a;

    bg(ab abVar) {
        this.a = abVar;
    }

    public final void onReceiveAd(Ad ad) {
        this.a.onAdFilled(Collections.emptyMap());
        this.a.onAdShown(Collections.emptyMap());
        Log.d("FlurryAgent", "Admob AdView received ad.");
    }

    public final void onFailedToReceiveAd(Ad ad, com.google.ads.AdRequest.ErrorCode errorCode) {
        this.a.onAdUnFilled(Collections.emptyMap());
        Log.d("FlurryAgent", "Admob AdView failed to receive ad.");
    }

    public final void onPresentScreen(Ad ad) {
        Log.d("FlurryAgent", "Admob AdView present on screen.");
    }

    public final void onDismissScreen(Ad ad) {
        this.a.onAdClosed(Collections.emptyMap());
        Log.i("FlurryAgent", "Admob AdView dismissed from screen.");
    }

    public final void onLeaveApplication(Ad ad) {
        this.a.onAdClicked(Collections.emptyMap());
        Log.i("FlurryAgent", "Admob AdView leave application.");
    }
}
