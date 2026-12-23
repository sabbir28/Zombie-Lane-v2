package com.flurry.android;

import android.util.Log;
import com.millennialmedia.android.MMAdView;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
final class ay implements MMAdView.MMAdListener {
    private /* synthetic */ al a;

    ay(al alVar) {
        this.a = alVar;
    }

    public final void MMAdCachingCompleted(MMAdView mMAdView, boolean z) {
        Log.d("FlurryAgent", "Millennial MMAdView Interstitial caching completed." + System.currentTimeMillis() + " fInter_success = " + this.a.e + " success = " + z);
        if (this.a.e) {
            return;
        }
        mMAdView.display();
    }

    public final void MMAdClickedToOverlay(MMAdView mMAdView) {
        this.a.onAdClicked(Collections.emptyMap());
        Log.d("FlurryAgent", "Millennial MMAdView Interstitial clicked to overlay." + System.currentTimeMillis());
    }

    public final void MMAdFailed(MMAdView mMAdView) {
        this.a.onAdUnFilled(Collections.emptyMap());
        Log.d("FlurryAgent", "Millennial MMAdView Interstitial failed to load ad.");
    }

    public final void MMAdOverlayLaunched(MMAdView mMAdView) {
        this.a.onAdFilled(Collections.emptyMap());
        this.a.onAdShown(Collections.emptyMap());
        this.a.onAdClosed(Collections.emptyMap());
        Log.d("FlurryAgent", "Millennial MMAdView Interstitial overlay launched." + System.currentTimeMillis());
    }

    public final void MMAdRequestIsCaching(MMAdView mMAdView) {
        Log.d("FlurryAgent", "Millennial MMAdView Interstitial request is caching.");
    }

    public final void MMAdReturned(MMAdView mMAdView) {
        Log.d("FlurryAgent", "Millennial MMAdView In returned interstitial ad.");
    }
}
