package com.flurry.android;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.media.MediaPlayer;
import android.net.Uri;
import android.support.v4.view.ViewCompat;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.MediaController;
import android.widget.RelativeLayout;
import com.dchoc.idead.servlets.Servlets;
import com.facebook.internal.NativeProtocol;
import com.tapjoy.TapjoyConstants;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class ap extends r implements DialogInterface.OnKeyListener, MediaPlayer.OnCompletionListener, MediaPlayer.OnErrorListener, MediaPlayer.OnPreparedListener, ao {
    private List<String> A;
    private final String e;
    private ProgressDialog f;
    private az g;
    private WebView h;
    private WebChromeClient i;
    private View j;
    private int k;
    private WebChromeClient.CustomViewCallback l;
    private Dialog m;
    private FrameLayout n;
    private Dialog o;
    private FrameLayout p;
    private AlertDialog q;
    private List<AdFrame> r;
    private boolean s;
    private Map<String, AdUnit> t;
    private Map<String, bl> u;
    private Context v;
    private Activity w;
    private bo x;
    private aa y;
    private String z;

    ap(Context context, bo boVar, bl blVar, AdUnit adUnit, int i) {
        super(context, boVar, blVar);
        this.e = getClass().getSimpleName();
        this.z = null;
        this.v = context;
        if (context instanceof Activity) {
            this.w = (Activity) context;
        }
        setClickable(true);
        this.c = adUnit;
        this.d = i;
        this.b = blVar;
        if (this.c != null) {
            this.r = this.c.c();
            this.s = this.c.d().intValue() == 1;
            if (this.s) {
                this.u = new HashMap();
                this.t = new HashMap();
                this.u.put(blVar.b(), blVar);
                this.t.put(adUnit.c().get(0).f().toString(), adUnit);
            }
            this.x = boVar;
            this.y = this.x.c;
            this.c = this.c;
            this.b = this.b;
            this.A = new LinkedList();
        }
    }

    private void e() {
        if (d().equals(AdCreative.kFormatTakeover)) {
            try {
                ((Activity) this.v).finish();
                a("adClosed", Collections.emptyMap(), this.c, this.b, this.d, 0);
                return;
            } catch (ClassCastException e) {
                String str = "caught class cast exception: " + e;
                return;
            }
        }
        this.x.b(this.c.a().toString());
    }

    @Override // com.flurry.android.r
    public final void initLayout(Context context) {
        removeAllViews();
        int iB = b();
        try {
            Activity activity = (Activity) this.v;
            if (iB == 3) {
                activity.setRequestedOrientation(0);
            }
        } catch (ClassCastException e) {
            e.toString();
        }
        setFocusable(true);
        setFocusableInTouchMode(true);
        switch (b()) {
            case 1:
            case 2:
                if (this.h == null) {
                    this.h = new WebView(context);
                    this.h.setWebViewClient(new ax(this));
                    this.h.getSettings().setJavaScriptEnabled(true);
                    this.h.setVerticalScrollBarEnabled(false);
                    this.h.setHorizontalScrollBarEnabled(false);
                    this.h.setBackgroundColor(0);
                    this.i = new bf(this);
                    this.h.setWebChromeClient(this.i);
                }
                if (b() == 1) {
                    if (this.z != null) {
                        this.h.loadUrl(this.z);
                    } else {
                        this.h.loadUrl(f());
                    }
                } else if (b() == 2) {
                    this.h.loadDataWithBaseURL("base://url/", f(), "text/html", "utf-8", "base://url/");
                }
                this.h.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
                break;
            case 3:
                if (this.g == null) {
                    this.g = new az(context);
                    this.g.setOnPreparedListener(this);
                    this.g.setOnCompletionListener(this);
                    this.g.setOnErrorListener(this);
                    this.g.setMediaController(new MediaController(context));
                }
                this.g.setVideoURI(Uri.parse(f()));
                bm.a(this.e, "URI: " + Uri.parse(f()).toString());
                this.g.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
                addView(this.g);
                ((RelativeLayout) this.g.getParent()).setGravity(17);
                this.f = new ProgressDialog(context);
                this.f.setProgressStyle(0);
                this.f.setMessage("Loading...");
                this.f.setCancelable(true);
                this.f.setOnKeyListener(this);
                this.f.show();
                break;
            default:
                a("renderFailed", Collections.emptyMap(), this.c, this.b, this.d, 0);
                break;
        }
    }

    @Override // com.flurry.android.ao
    public final void a(y yVar, bo boVar, int i) {
        int i2;
        int iA;
        int iB;
        String str;
        String str2;
        String str3;
        String str4 = yVar.a;
        bj bjVar = yVar.c;
        Map<String, String> map = yVar.b;
        if (i > 10) {
            String str5 = "Maximum depth for event/action loop exceeded when performing action:" + str4 + Servlets.VALUE_SEPARATOR + map + ",triggered by:" + bjVar.a;
            return;
        }
        String str6 = "performAction(action=" + str4 + ",params=" + yVar.b + ",triggering event=" + bjVar.a + ")";
        if (str4.equals("nextAdUnit")) {
            try {
                x xVar = (x) getParent();
                if (xVar != null) {
                    try {
                        i2 = Integer.parseInt(yVar.b.get("delay"));
                    } catch (NumberFormatException e) {
                        i2 = 0;
                    }
                    xVar.a(i2 * 1000);
                    this.a.d.a(xVar);
                }
            } catch (ClassCastException e2) {
                e2.toString();
                e();
            }
        } else if (str4.equals("nextFrame")) {
            int i3 = this.d + 1;
            String str7 = map.get("offset");
            if (str7 != null) {
                if (str7.equals("next")) {
                    i3 = this.d + 1;
                } else if (!str7.equals("current")) {
                    try {
                        i3 = Integer.parseInt(str7);
                    } catch (NumberFormatException e3) {
                        String str8 = "caught: " + e3.getMessage();
                    }
                } else {
                    return;
                }
            }
            if (this.s) {
                String str9 = yVar.c.b.get(TapjoyConstants.TJC_GUID);
                if (str9 != null) {
                    this.c = b(str9);
                    this.r = this.c.c();
                    this.b = yVar.c.e;
                    if (d().equals(AdCreative.kFormatTakeover)) {
                        this.x.a(this.c);
                        this.x.b(this.b);
                    }
                    this.d = i3;
                    this.s = false;
                    initLayout(this.v);
                }
            } else if (i3 != this.d && i3 < this.r.size()) {
                AdFrame adFrame = this.c.c().get(i3);
                String strD = d();
                String string = adFrame.d().d().toString();
                if (string.equals(strD)) {
                    this.d = i3;
                    initLayout(this.v);
                } else if (string.equals(AdCreative.kFormatTakeover)) {
                    this.x.b(this.b);
                    this.x.a(this.c);
                    Intent intent = new Intent();
                    intent.putExtra("frameIndex", i3);
                    intent.setClass(this.v, FlurryFullscreenTakeoverActivity.class);
                    this.v.startActivity(intent);
                }
            }
        } else if (str4.equals("closeAd")) {
            e();
        } else if (str4.equals("notifyUser")) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this.v);
            if (map.containsKey("message") && map.containsKey("confirmDisplay") && map.containsKey("cancelDisplay")) {
                str = map.get("message");
                str2 = map.get("confirmDisplay");
                str3 = map.get("cancelDisplay");
            } else {
                str = "Are you sure?";
                str2 = "Cancel";
                str3 = "OK";
            }
            builder.setMessage(str).setCancelable(false).setPositiveButton(str3, new av(this, bjVar, i)).setNegativeButton(str2, new ar(this, bjVar, i));
            this.q = builder.create();
            if (this.g != null && b() == 3) {
                this.g.pause();
            }
            this.q.show();
        } else if (str4.equals("loadAdComponents")) {
            int i4 = 1;
            int i5 = 3;
            if (map.containsKey("min") && map.containsKey("max")) {
                try {
                    i4 = Integer.parseInt(map.get("min"));
                    i5 = Integer.parseInt(map.get("max"));
                } catch (NumberFormatException e4) {
                    i4 = 1;
                    i5 = 3;
                }
            }
            this.c.a().toString();
            List<AdUnit> listA = a(i4, i5);
            listA.add(this.c);
            if (listA.size() > 0) {
                this.c.a().toString();
                this.h.loadUrl("javascript:(function() {var multiadwraps=document.getElementsByClassName('multiAdWrap');if(multiadwraps.length>0){var template=document.getElementsByClassName('multiAdWrap')[0];var compiled=Hogan.compile(template.innerHTML);template.innerHTML='';template.innerHTML=compiled.render(JSON.parse(" + a(listA) + "));}})();");
                this.h.loadUrl("javascript:flurryadapter.callComplete();");
                for (AdUnit adUnit : listA) {
                    HashMap map2 = new HashMap();
                    map2.put(TapjoyConstants.TJC_GUID, adUnit.c().get(0).f().toString());
                    a("rendered", map2, adUnit, a(adUnit.c().get(0).f().toString()), 0, 0);
                }
                if (!a(this.h)) {
                    addView(this.h);
                }
            } else {
                a("renderFailed", Collections.emptyMap(), this.c, this.b, this.d, 0);
            }
        } else if (str4.equals("doExpand")) {
            int iA2 = ac.a(this.v);
            int iB2 = ac.b(this.v);
            if (yVar.c.b.containsKey(AdCreative.kFixWidth) && yVar.c.b.containsKey(AdCreative.kFixHeight)) {
                try {
                    iA = ac.a(this.v, Integer.parseInt(yVar.c.b.get(AdCreative.kFixWidth)));
                    iB = ac.a(this.v, Integer.parseInt(yVar.c.b.get(AdCreative.kFixHeight)));
                } catch (NumberFormatException e5) {
                    e5.getMessage();
                    iA = ac.a(this.v);
                    iB = ac.b(this.v);
                }
            } else {
                iA = iA2;
                iB = iB2;
            }
            String str10 = "expand to width = " + iA + " height = " + iB;
            try {
                if (((x) getParent()) != null && this.o == null) {
                    String str11 = "expand(" + iA + Servlets.VALUE_SEPARATOR + iB + ")";
                    if (this.h != null && -1 != indexOfChild(this.h)) {
                        removeView(this.h);
                    }
                    if (this.p == null) {
                        this.p = new FrameLayout(this.v);
                        this.p.setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
                        if (this.h != null && this.h.getParent() == null) {
                            this.p.addView(this.h, new FrameLayout.LayoutParams(-1, -1, 17));
                        }
                    }
                    if (this.o == null) {
                        this.o = new Dialog(this.v, R.style.Theme.Black.NoTitleBar.Fullscreen);
                        this.o.setContentView(this.p, new ViewGroup.LayoutParams(-1, -1));
                        this.o.setOnDismissListener(new au(this));
                        this.o.setCancelable(true);
                        this.o.show();
                    }
                }
                if (yVar.c.b.containsKey(NativeProtocol.IMAGE_URL_KEY)) {
                    this.z = yVar.c.b.get(NativeProtocol.IMAGE_URL_KEY);
                    initLayout(this.v);
                }
            } catch (ClassCastException e6) {
                e6.getMessage();
            }
        } else if (str4.equals("doCollapse")) {
            int iIntValue = this.r.get(this.d).d().a().intValue();
            int iIntValue2 = this.r.get(this.d).d().b().intValue();
            int iA3 = ac.a(this.v, iIntValue);
            int iA4 = ac.a(this.v, iIntValue2);
            if (this.z != null) {
                this.z = null;
                initLayout(this.v);
            }
            try {
                if (((x) getParent()) != null && this.o != null) {
                    String str12 = "collapse(" + iA3 + Servlets.VALUE_SEPARATOR + iA4 + ")";
                    if (this.o != null && this.o.isShowing()) {
                        this.o.hide();
                        this.o.setOnDismissListener(null);
                        this.o.dismiss();
                    }
                    this.o = null;
                    if (this.p != null) {
                        if (this.h != null && -1 != this.p.indexOfChild(this.h)) {
                            this.p.removeView(this.h);
                        }
                        this.p = null;
                    }
                    if (this.h != null && this.h.getParent() == null) {
                        addView(this.h);
                    }
                }
            } catch (ClassCastException e7) {
                String str13 = "action doCollapse failed:" + e7.getMessage();
            }
        } else {
            this.a.a(yVar, boVar, i);
        }
        if (!this.A.contains(yVar.c.a) || this.h == null) {
            return;
        }
        this.h.loadUrl("javascript:flurryadapter.callComplete('" + yVar.c.a + "');");
        this.A.remove(yVar.c.a);
    }

    @Override // android.media.MediaPlayer.OnCompletionListener
    public final void onCompletion(MediaPlayer mediaPlayer) {
        a("videoCompleted", Collections.emptyMap(), this.c, this.b, this.d, 0);
    }

    @Override // android.media.MediaPlayer.OnPreparedListener
    public final void onPrepared(MediaPlayer mediaPlayer) {
        if (b() == 3) {
            if (this.f.isShowing()) {
                this.f.dismiss();
            }
            if (this.q == null || !this.q.isShowing()) {
                this.g.start();
            }
            a("rendered", Collections.emptyMap(), this.c, this.b, this.d, 0);
            a("videoStart", Collections.emptyMap(), this.c, this.b, this.d, 0);
        }
    }

    @Override // android.media.MediaPlayer.OnErrorListener
    public final boolean onError(MediaPlayer mediaPlayer, int i, int i2) {
        if (this.f != null && this.f.isShowing()) {
            this.f.dismiss();
        }
        a("renderFailed", Collections.emptyMap(), this.c, this.b, this.d, 0);
        removeView(this.g);
        return false;
    }

    @Override // com.flurry.android.r
    public final void stop() {
        if (b() == 3) {
            if (this.f != null && this.f.isShowing()) {
                this.f.dismiss();
            }
            if (this.g != null && this.g.isPlaying()) {
                this.g.stopPlayback();
            }
        }
        if ((b() == 1 || b() == 2) && this.h != null) {
            if (this.m != null && this.m.isShowing()) {
                this.m.hide();
                this.m.setOnDismissListener(null);
                this.m.dismiss();
            }
            this.m = null;
            if (this.j != null && this.i != null) {
                this.i.onHideCustomView();
            }
            if (this.o != null && this.o.isShowing()) {
                this.o.hide();
                this.o.setOnDismissListener(null);
                this.o.dismiss();
            }
            this.o = null;
            this.h.loadUrl("javascript:if(window.mraid){window.mraid.close();};");
        }
    }

    final void a(String str, Map<String, String> map, AdUnit adUnit, bl blVar, int i, int i2) {
        String str2 = "fireEvent(event=" + str + ",params=" + map + ")";
        this.a.a(new bj(str, map, this.v, adUnit, blVar, i), this, i2);
    }

    final int b() {
        return this.r.get(this.d).a().intValue();
    }

    final String c() {
        return this.r.get(this.d).c().toString();
    }

    private String f() {
        return this.r.get(this.d).b().toString();
    }

    final String d() {
        return this.r.get(this.d).d().d().toString();
    }

    private static String a(List<AdUnit> list) {
        StringBuilder sb = new StringBuilder();
        sb.append("'{\"adComponents\":[");
        Iterator<AdUnit> it = list.iterator();
        while (it.hasNext()) {
            sb.append(ac.d(it.next().c().get(0).c().toString()));
            if (it.hasNext()) {
                sb.append(Servlets.VALUE_SEPARATOR);
            }
        }
        sb.append("]}'");
        return sb.toString();
    }

    private List<AdUnit> a(int i, int i2) {
        List<AdUnit> listA = this.y.a(this.c.a().toString(), i2);
        for (AdUnit adUnit : listA) {
            if (adUnit.c().size() > 0) {
                this.t.put(adUnit.c().get(0).f().toString(), adUnit);
            }
        }
        return listA;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public bl a(String str) {
        if (this.u == null) {
            return null;
        }
        bl blVar = this.u.get(str);
        if (blVar == null) {
            bl blVarA = ac.a(this.x, str);
            this.u.put(str, blVarA);
            return blVarA;
        }
        return blVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public AdUnit b(String str) {
        if (this.t == null) {
            return null;
        }
        return this.t.get(str);
    }

    @Override // com.flurry.android.r
    final boolean a() {
        if (!(this.o != null)) {
            if (!(this.m != null)) {
                return true;
            }
        }
        return false;
    }

    final boolean a(View view) {
        ViewParent parent = view.getParent();
        return parent != null && parent == this;
    }

    @Override // android.content.DialogInterface.OnKeyListener
    public final boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
        String str = "onkey,keycode=" + i + ",event=" + keyEvent.getAction();
        if (dialogInterface != this.f || i != 4 || keyEvent.getAction() != 0) {
            return false;
        }
        a("adWillClose", Collections.emptyMap(), this.c, this.b, this.d, 0);
        dialogInterface.dismiss();
        return true;
    }
}
