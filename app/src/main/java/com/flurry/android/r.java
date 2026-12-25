package com.flurry.android;

import android.content.Context;
import android.view.ViewGroup;
import android.widget.AbsoluteLayout;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
abstract class r extends RelativeLayout {
    bo a;
    bl b;
    AdUnit c;
    int d;
    private Context e;

    public abstract void initLayout(Context context);

    r(Context context, bo boVar, bl blVar) {
        super(context);
        a(context, boVar, blVar);
    }

    r(Context context) {
        super(context);
        a(context, null, null);
    }

    private void a(Context context, bo boVar, bl blVar) {
        this.e = context;
        this.a = boVar;
        this.b = blVar;
    }

    final void a(String str, Map<String, String> map) {
        String str2 = "AppSpotBannerView.onEvent " + str;
        this.a.a(this.b, str, true, map);
        if (this.c != null) {
            this.a.a(new bj(str, map, this.e, this.c, this.b, this.d), this.a, 0);
        }
    }

    boolean a() {
        return !this.c.c().get(this.d).d().d().toString().equals(AdCreative.kFormatTakeover);
    }

    public void stop() {
    }

    final void a(ViewGroup viewGroup, x xVar) {
        if (this.c != null && this.c.c().size() >= 1) {
            AdSpaceLayout adSpaceLayoutD = this.c.c().get(0).d();
            ViewGroup.LayoutParams layoutParams = null;
            if (viewGroup instanceof LinearLayout) {
                layoutParams = new LinearLayout.LayoutParams(ac.a(this.e, adSpaceLayoutD.a().intValue()), ac.a(this.e, adSpaceLayoutD.b().intValue()));
            } else if (viewGroup instanceof AbsoluteLayout) {
                layoutParams = new AbsoluteLayout.LayoutParams(ac.a(this.e, adSpaceLayoutD.a().intValue()), ac.a(this.e, adSpaceLayoutD.b().intValue()), 0, 0);
            } else if (viewGroup instanceof FrameLayout) {
                layoutParams = new FrameLayout.LayoutParams(ac.a(this.e, adSpaceLayoutD.a().intValue()), ac.a(this.e, adSpaceLayoutD.b().intValue()), 0);
            } else if (viewGroup instanceof RelativeLayout) {
                RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(ac.a(this.e, adSpaceLayoutD.a().intValue()), ac.a(this.e, adSpaceLayoutD.b().intValue()));
                String[] strArrSplit = adSpaceLayoutD.e().toString().split("-");
                layoutParams = layoutParams2;
                if (strArrSplit.length == 2) {
                    if (strArrSplit[0].equals(Constants.ALIGN_BOTTOM)) {
                        layoutParams2.addRule(12);
                    } else if (strArrSplit[0].equals(Constants.ALIGN_TOP)) {
                        layoutParams2.addRule(10);
                    } else if (strArrSplit[0].equals(Constants.ALIGN_MIDDLE)) {
                        layoutParams2.addRule(15);
                    }
                    if (strArrSplit[1].equals(Constants.ALIGN_CENTER)) {
                        layoutParams2.addRule(14);
                        layoutParams = layoutParams2;
                    } else if (strArrSplit[1].equals("l")) {
                        layoutParams2.addRule(9);
                        layoutParams = layoutParams2;
                    } else {
                        layoutParams = layoutParams2;
                        if (strArrSplit[1].equals("r")) {
                            layoutParams2.addRule(11);
                            layoutParams = layoutParams2;
                        }
                    }
                }
            }
            if (layoutParams != null) {
                xVar.setLayoutParams(layoutParams);
            } else {
                String str = "Ad space layout and alignment from the server is being ignored for ViewGroup subclass " + viewGroup.getClass().getSimpleName();
            }
        }
    }
}
