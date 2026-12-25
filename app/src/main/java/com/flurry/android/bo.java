package com.flurry.android;

import android.app.KeyguardManager;
import android.content.Context;
import android.content.Intent;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import android.view.Display;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.dchoc.hud.HUDButton;
import com.dchoc.idead.servlets.Servlets;
import com.facebook.internal.NativeProtocol;
import com.flurry.org.apache.avro.io.BinaryDecoder;
import com.flurry.org.apache.avro.io.BinaryEncoder;
import com.flurry.org.apache.avro.io.DecoderFactory;
import com.flurry.org.apache.avro.io.EncoderFactory;
import com.flurry.org.apache.avro.specific.SpecificDatumReader;
import com.flurry.org.apache.avro.specific.SpecificDatumWriter;
import com.flurry.org.apache.avro.specific.SpecificRecordBase;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.ExecutionException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.apache.http.HttpResponse;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.ByteArrayEntity;
import org.apache.http.params.BasicHttpParams;
import org.apache.http.params.HttpConnectionParams;

/* JADX INFO: loaded from: classes.dex */
final class bo implements ao {
    static String a = "FlurryAgent";
    static int b = 5;
    private static List<Integer> e;
    private static DecoderFactory f;
    private static z g;
    private long A;
    private long B;
    private Map<Integer, ByteBuffer> C;
    private String D;
    private Handler E;
    private ICustomAdNetworkHandler F;
    private FlurryAdListener G;
    private volatile boolean H;
    private Map<String, String> N;
    private AdUnit O;
    private final Map<String, String> P;
    private final Set<String> Q;
    aa c;
    bn d;
    private be h;
    private v i;
    private Display j;
    private String m;
    private String n;
    private String o;
    private String p;
    private volatile float t;
    private volatile float u;
    private volatile Map<String, String> v;
    private bl w;
    private AdUnit x;
    private String y;
    private long z;
    private boolean k = false;
    private File l = null;
    private boolean q = true;
    private volatile String r = null;
    private volatile String s = null;
    private volatile List<bl> I = new CopyOnWriteArrayList();
    private volatile Map<String, bl> J = new HashMap();
    private volatile List<bl> K = new ArrayList();
    private volatile List<String> L = new ArrayList();
    private volatile boolean M = false;

    bo() {
        HashMap map = new HashMap();
        map.put("open", "directOpen");
        map.put("expand", "doExpand");
        map.put("collapse", "doCollapse");
        this.P = Collections.unmodifiableMap(map);
        HashSet hashSet = new HashSet();
        hashSet.addAll(Arrays.asList("closeAd", "processRedirect", "nextFrame", "nextAdUnit", "notifyUser"));
        this.Q = Collections.unmodifiableSet(hashSet);
        HandlerThread handlerThread = new HandlerThread("FlurryAdThread");
        handlerThread.start();
        this.E = new Handler(handlerThread.getLooper());
        this.c = new aa();
        e = Arrays.asList(0, 1, 2, 3, 4, 5);
        f = new DecoderFactory();
        g = new z(this);
        this.i = new v(this);
    }

    final void a(Context context, p pVar) {
        if (!this.H) {
            this.y = pVar.a;
            this.d = new bn(context);
            this.H = true;
        }
        this.h = pVar.b;
        this.m = pVar.d;
        this.n = pVar.e;
        this.o = Build.VERSION.RELEASE;
        this.p = Build.DEVICE;
        this.j = ((WindowManager) context.getSystemService("window")).getDefaultDisplay();
        this.l = context.getFileStreamPath(".flurryadlog." + Integer.toString(this.y.hashCode(), 16));
        this.q = a(context, "market://details?id=" + context.getPackageName(), "android.intent.action.VIEW");
        this.v = new HashMap();
    }

    final void a(Context context, long j, long j2) {
        this.z = j;
        this.A = j2;
        this.B = 0L;
        this.d.a(context);
    }

    final void a(Context context) {
        this.d.a(context);
        this.d.a();
    }

    final void a() {
        this.d.a((Context) null);
        j();
    }

    final long b() {
        return this.z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean e(Context context) {
        return ((KeyguardManager) context.getSystemService("keyguard")).inKeyguardRestrictedInputMode();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean f(Context context) {
        if (context.checkCallingOrSelfPermission("android.permission.ACCESS_NETWORK_STATE") != 0) {
            return true;
        }
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) context.getSystemService("connectivity")).getActiveNetworkInfo();
        boolean z = activeNetworkInfo != null && (activeNetworkInfo.isConnected() || activeNetworkInfo.isRoaming());
        if (!z) {
            bm.d(a, "No connectivity found.");
            return z;
        }
        return z;
    }

    final String c() {
        return this.y;
    }

    final void a(ICustomAdNetworkHandler iCustomAdNetworkHandler) {
        if (iCustomAdNetworkHandler != null) {
            this.F = iCustomAdNetworkHandler;
        }
    }

    final synchronized long d() {
        long jElapsedRealtime = SystemClock.elapsedRealtime() - this.A;
        if (jElapsedRealtime <= this.B) {
            jElapsedRealtime = this.B + 1;
            this.B = jElapsedRealtime;
        }
        this.B = jElapsedRealtime;
        return this.B;
    }

    final void a(String str) {
        this.D = str;
    }

    final void a(Map<Integer, ByteBuffer> map) {
        this.C = map;
    }

    final void a(List<bl> list) {
        this.K = list;
    }

    final void a(FlurryAdListener flurryAdListener) {
        if (flurryAdListener != null) {
            this.G = flurryAdListener;
        }
    }

    final String e() {
        return this.D;
    }

    final void b(Map<String, String> map) {
        if (map != null) {
            this.N = map;
        }
    }

    final void f() {
        this.N = null;
    }

    final boolean g() {
        return this.H;
    }

    private boolean o() {
        if (!this.H) {
            bm.d(a, "Flurry Ads not initialized");
        }
        if (this.D == null) {
            bm.d(a, "Cannot identify UDID.");
        }
        return this.H;
    }

    final void a(boolean z) {
        this.M = z;
    }

    final synchronized void a(bl blVar) {
        if (this.I.size() < 32767) {
            this.I.add(blVar);
            this.J.put(blVar.b(), blVar);
        }
    }

    final boolean a(Context context, String str, FlurryAdSize flurryAdSize, ViewGroup viewGroup, long j) {
        if (!f(str)) {
            if (f(context) && !e(context)) {
                new n(this, context, str, flurryAdSize, viewGroup, j == 0, j == 0).execute(new Void[0]);
                if (j > 0) {
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    while (ac.a(jCurrentTimeMillis + j)) {
                        if (f(str)) {
                            return a(context, str, viewGroup);
                        }
                    }
                }
            } else if (!f(context) && this.G != null) {
                this.G.spaceDidFailToReceiveAd(str.toString());
            }
            return false;
        }
        if (!e(context)) {
            return a(context, str, viewGroup);
        }
        return false;
    }

    final void a(Context context, String str) {
        aj baVar;
        bl blVarA;
        AdFrame adFrame;
        String string;
        String string2;
        int i;
        AdNetworkView adFromNetwork;
        AdUnit adUnitA = this.c.a(str);
        if (adUnitA == null) {
            if (this.G != null) {
                this.G.spaceDidFailToReceiveAd(str.toString());
                return;
            }
            return;
        }
        if (this.G != null) {
            this.G.spaceDidReceiveAd(str.toString());
        }
        ba baVar2 = new ba();
        this.O = adUnitA;
        List<AdFrame> listC = adUnitA.c();
        if (listC.size() > 0) {
            AdFrame adFrame2 = listC.get(0);
            int iIntValue = adFrame2.a().intValue();
            String string3 = adFrame2.c().toString();
            String string4 = adFrame2.d().d().toString();
            bl blVarA2 = a(adFrame2.f().toString(), "requested", true);
            a(new bj("filled", Collections.emptyMap(), context, adUnitA, blVarA2, 0), this, 1);
            if (this.O == null) {
                baVar = new ba();
            } else {
                if (this.O != adUnitA) {
                    AdUnit adUnit = this.O;
                    adFrame = adUnit.c().get(0);
                    int iIntValue2 = adFrame.a().intValue();
                    string2 = adFrame.c().toString();
                    string = adFrame.d().d().toString();
                    blVarA = a(adFrame.f().toString(), "requested", true);
                    adUnitA = adUnit;
                    i = iIntValue2;
                } else {
                    blVarA = blVarA2;
                    adFrame = adFrame2;
                    string = string4;
                    string2 = string3;
                    i = iIntValue;
                }
                String str2 = "Processing ad request for binding: " + i + ", networkType: " + string2 + ", format: " + string;
                if (adUnitA.d().intValue() == 1 || i == 2 || i == 1 || i == 3) {
                    if (string.equals(AdCreative.kFormatTakeover)) {
                        this.w = blVarA;
                        this.x = adUnitA;
                        baVar = new bk(adUnitA);
                    } else {
                        baVar = new bh(new ap(context, this, blVarA, adUnitA, 0), adUnitA);
                    }
                } else if (i == 4) {
                    AdSpaceLayout adSpaceLayoutD = adFrame.d();
                    AdCreative adCreative = new AdCreative(adSpaceLayoutD.b().intValue(), adSpaceLayoutD.a().intValue(), adSpaceLayoutD.d().toString(), adSpaceLayoutD.c().toString(), adSpaceLayoutD.e().toString());
                    if (string2.equalsIgnoreCase("Admob")) {
                        String str3 = "Retrieving BannerView for:" + string2;
                        adFromNetwork = new ab(context, this, blVarA, adCreative);
                        adFromNetwork.d = 0;
                        adFromNetwork.c = adUnitA;
                    } else if (string2.equalsIgnoreCase("Millennial Media")) {
                        String str4 = "Retrieving BannerView for:" + string2;
                        adFromNetwork = new al(context, this, blVarA, adCreative);
                        adFromNetwork.d = 0;
                        adFromNetwork.c = adUnitA;
                    } else if (string2.equalsIgnoreCase("InMobi")) {
                        String str5 = "Retrieving BannerView for:" + string2;
                        adFromNetwork = new ae(context, this, blVarA, adCreative);
                        adFromNetwork.d = 0;
                        adFromNetwork.c = adUnitA;
                    } else if (string2.equalsIgnoreCase("Mobclix")) {
                        String str6 = "Retrieving BannerView for:" + string2;
                        adFromNetwork = new ag(context, this, blVarA, adCreative);
                        adFromNetwork.d = 0;
                        adFromNetwork.c = adUnitA;
                    } else if (string2.equalsIgnoreCase("Jumptap")) {
                        String str7 = "Retrieving BannerView for:" + string2;
                        adFromNetwork = new g(context, this, blVarA, adCreative);
                        adFromNetwork.d = 0;
                        adFromNetwork.c = adUnitA;
                    } else {
                        ICustomAdNetworkHandler iCustomAdNetworkHandler = this.F;
                        if (iCustomAdNetworkHandler != null) {
                            adFromNetwork = iCustomAdNetworkHandler.getAdFromNetwork(context, adCreative, string2);
                            if (adFromNetwork != null) {
                                adFromNetwork.a = this;
                                adFromNetwork.b = blVarA;
                                adFromNetwork.d = 0;
                                adFromNetwork.c = adUnitA;
                            } else {
                                bm.d(a, "CustomAdNetworkHandler returned null banner view");
                            }
                        } else {
                            bm.d(a, "No CustomAdNetworkHandler set");
                            adFromNetwork = null;
                        }
                    }
                    baVar = new bh(adFromNetwork, adUnitA);
                } else {
                    String str8 = "Do not support binding: " + i;
                    baVar = baVar2;
                }
            }
        } else {
            baVar = new ba();
        }
        this.d.a(str, baVar);
    }

    final boolean a(Context context, String str, ViewGroup viewGroup) {
        a(context, str);
        if (g(str) instanceof ba) {
            if (this.G != null) {
                this.G.spaceDidFailToReceiveAd(str.toString());
            }
            return false;
        }
        if (this.G != null) {
            this.G.spaceDidReceiveAd(str.toString());
        }
        b(context, str, viewGroup);
        return true;
    }

    final void a(Context context, String str, ViewGroup viewGroup, FlurryAdSize flurryAdSize) {
        if (f(str) && !e(context)) {
            a(context, str);
        } else if (!e(context)) {
            new n(this, context, str, flurryAdSize, viewGroup, true, false).execute(new Void[0]);
        }
    }

    final void b(Context context, String str, ViewGroup viewGroup) {
        aj ajVarG = g(str);
        if (ajVarG != null) {
            if (this.G != null) {
                if (ajVarG instanceof bh) {
                    this.G.shouldDisplayAd(str.toString(), FlurryAdType.WEB_BANNER);
                } else {
                    this.G.shouldDisplayAd(str.toString(), FlurryAdType.WEB_TAKEOVER);
                    this.G.onAdOpened(str.toString());
                }
            }
            ajVarG.a(context, viewGroup);
        }
    }

    final void b(String str) {
        if (o()) {
            x xVarA = this.d.a(str);
            if (xVarA == null) {
                h(str);
                return;
            }
            r rVarE = xVarA.e();
            if (rVarE != null) {
                rVarE.stop();
            }
            ViewGroup viewGroupC = xVarA.c();
            if (viewGroupC != null) {
                xVarA.removeAllViews();
                viewGroupC.removeView(xVarA);
            }
            h(str);
            this.d.b(str);
        }
    }

    static boolean a(Context context, String str, String str2) {
        Intent intent = new Intent(str2);
        intent.setData(Uri.parse(str));
        return ac.a(context, intent);
    }

    final void c(String str) {
        this.r = str;
    }

    final void d(String str) {
        this.s = str;
    }

    final void a(float f2, float f3) {
        this.t = f2;
        this.u = f3;
    }

    final void c(Map<String, String> map) {
        if (map != null && map.size() > 0) {
            for (Map.Entry<String, String> entry : map.entrySet()) {
                this.v.put(entry.getKey(), entry.getValue());
            }
        }
    }

    final void h() {
        this.v.clear();
    }

    final Map<String, String> i() {
        return this.v;
    }

    final void b(Context context, String str) {
        if (str.startsWith("market://details?id=")) {
            String strSubstring = str.substring("market://details?id=".length());
            if (this.q) {
                try {
                    ac.a(context, str);
                    return;
                } catch (Exception e2) {
                    bm.b(a, "Cannot launch Google Play url " + str, e2);
                    return;
                }
            }
            ac.a(context, "https://market.android.com/details?id=" + strSubstring);
            return;
        }
        bm.d(a, "Unexpected Google Play url scheme: " + str);
    }

    private void a(Context context, String str, boolean z) {
        if (o()) {
            this.E.post(new c(this, str, context, z));
        }
    }

    final boolean c(Context context, String str) {
        for (int i = 0; i < 5; i++) {
            if (f(context) && !e(context)) {
                HttpResponse httpResponseA = ac.a(this.h, str, 10000, HUDButton.BUTTON_WINDOW_LEVEL_UP_CLOSE, true);
                if (httpResponseA != null && httpResponseA.getStatusLine().getStatusCode() == 200) {
                    String str2 = "URL hit succeeded for: " + str;
                    return true;
                }
            } else {
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e2) {
                    e2.getMessage();
                }
            }
        }
        return false;
    }

    private String a(bl blVar, AdUnit adUnit, y yVar, String str) {
        Pattern patternCompile = Pattern.compile(".*?(%\\{\\w+\\}).*?");
        Matcher matcher = patternCompile.matcher(str);
        while (matcher.matches()) {
            str = this.i.a(blVar, adUnit, str, matcher.group(1));
            matcher = patternCompile.matcher(str);
        }
        return str;
    }

    private synchronized void a(SdkLogResponse sdkLogResponse) {
        if (sdkLogResponse.a().toString().equals("success")) {
            this.I.removeAll(this.K);
        }
    }

    final void b(Context context) {
        bm.c(a, "Initializing ads -- requesting ads with precaching enabled on the server");
        int i = 0;
        if (!FlurryAgent.a()) {
            i = 500;
        }
        this.E.postDelayed(new f(this, context), i);
    }

    final boolean a(Context context, String str, FlurryAdSize flurryAdSize, long j) {
        if (f(str)) {
            return true;
        }
        this.E.postDelayed(new h(this, context, str, flurryAdSize), !FlurryAgent.a() ? 500 : 0);
        long jCurrentTimeMillis = System.currentTimeMillis();
        while (ac.a(jCurrentTimeMillis + j)) {
            if (f(str)) {
                return true;
            }
        }
        return false;
    }

    final synchronized void j() {
        this.E.post(new i(this));
    }

    final void e(String str) {
        byte[] bArrP = p();
        if (bArrP != null) {
            a(bArrP, str);
        }
    }

    private byte[] p() {
        List<AdReportedId> listQ = q();
        synchronized (this.I) {
            List<SdkAdLog> listA = g.a(this.I);
            if (listA.size() == 0) {
                return null;
            }
            SdkLogRequest sdkLogRequestBuild = SdkLogRequest.a().setApiKey(this.y).setAdReportedIds(listQ).setSdkAdLogs(listA).setTestDevice(false).setAgentTimestamp(System.currentTimeMillis()).build();
            String str = "Got ad log request:" + sdkLogRequestBuild.toString();
            SpecificDatumWriter specificDatumWriter = new SpecificDatumWriter(SdkLogRequest.class);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            BinaryEncoder binaryEncoderDirectBinaryEncoder = EncoderFactory.get().directBinaryEncoder(byteArrayOutputStream, null);
            try {
                specificDatumWriter.write(sdkLogRequestBuild, binaryEncoderDirectBinaryEncoder);
                binaryEncoderDirectBinaryEncoder.flush();
                return byteArrayOutputStream.toByteArray();
            } catch (IOException e2) {
                e2.getMessage();
                return null;
            }
        }
    }

    private List<AdReportedId> q() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(AdReportedId.a().setId(ByteBuffer.wrap(this.D.getBytes())).setType(0).build());
        for (Map.Entry<Integer, ByteBuffer> entry : this.C.entrySet()) {
            arrayList.add(AdReportedId.a().setId(entry.getValue()).setType(entry.getKey().intValue()).build());
        }
        return arrayList;
    }

    private byte[] b(String str, int i, int i2, boolean z, FlurryAdSize flurryAdSize) {
        AdRequest adRequestBuild = AdRequest.a().setApiKey(this.y).setAdSpaceName("").setBindings(e).setAdReportedIds(q()).setLocation(Location.a().setLat(this.t).setLon(this.u).build()).setTestDevice(this.M).setAgentVersion(Integer.toString(FlurryAgent.getAgentVersion())).setSessionId(this.z).setAdViewContainer(AdViewContainer.a().setScreenHeight(this.j.getHeight()).setScreenWidth(this.j.getWidth()).setViewHeight(i2).setViewWidth(i).build()).setLocale(this.m).setTimezone(this.n).setOsVersion(this.o).setDevicePlatform(this.p).build();
        if (z) {
            adRequestBuild.a(Boolean.valueOf(z));
        } else {
            adRequestBuild.a(str);
        }
        if (flurryAdSize != null) {
            adRequestBuild.a(TestAds.a().setAdspacePlacement(flurryAdSize.a()).build());
        }
        if (this.N != null) {
            HashMap map = new HashMap();
            for (Map.Entry<String, String> entry : this.N.entrySet()) {
                map.put(entry.getKey(), entry.getValue());
            }
            adRequestBuild.a(map);
        }
        String str2 = "Got ad request  " + adRequestBuild;
        SpecificDatumWriter specificDatumWriter = new SpecificDatumWriter(AdRequest.class);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        BinaryEncoder binaryEncoderDirectBinaryEncoder = EncoderFactory.get().directBinaryEncoder(byteArrayOutputStream, null);
        try {
            specificDatumWriter.write(adRequestBuild, binaryEncoderDirectBinaryEncoder);
            binaryEncoderDirectBinaryEncoder.flush();
            return byteArrayOutputStream.toByteArray();
        } catch (IOException e2) {
            e2.getMessage();
            return new byte[0];
        }
    }

    private boolean a(byte[] bArr, String str) {
        String str2;
        String string;
        String str3;
        if (str == null) {
            return false;
        }
        if (str.equals("/v3/getAds.do")) {
            StringBuilder sb = new StringBuilder();
            if (this.r != null) {
                str3 = this.r;
            } else {
                str3 = FlurryAgent.getUseHttps() ? "https://ads.flurry.com" : "http://ads.flurry.com";
            }
            string = sb.append(str3).append(str).toString();
        } else {
            StringBuilder sb2 = new StringBuilder();
            if (this.s != null) {
                str2 = this.s;
            } else {
                str2 = FlurryAgent.getUseHttps() ? "https://adlog.flurry.com" : "http://adlog.flurry.com";
            }
            string = sb2.append(str2).append(str).toString();
        }
        byte[] bArrB = b(bArr, string);
        if (bArrB != null) {
            try {
                if (str.equals("/postAdLog.do")) {
                    b(bArrB);
                }
            } catch (IOException e2) {
                bm.b(a, "IOException: " + e2.toString());
            }
        }
        return true;
    }

    private byte[] b(byte[] bArr, String str) {
        ByteArrayEntity byteArrayEntity = new ByteArrayEntity(bArr);
        byteArrayEntity.setContentType("avro/binary");
        HttpPost httpPost = new HttpPost(str);
        httpPost.setEntity(byteArrayEntity);
        httpPost.setHeader("accept", "avro/binary");
        httpPost.setHeader("FM-Checksum", Integer.toString(a(bArr)));
        BasicHttpParams basicHttpParams = new BasicHttpParams();
        HttpConnectionParams.setConnectionTimeout(basicHttpParams, 10000);
        HttpConnectionParams.setSoTimeout(basicHttpParams, HUDButton.BUTTON_WINDOW_LEVEL_UP_CLOSE);
        httpPost.getParams().setBooleanParameter("http.protocol.expect-continue", false);
        try {
            HttpResponse httpResponseExecute = this.h.a(basicHttpParams).execute(httpPost);
            int statusCode = httpResponseExecute.getStatusLine().getStatusCode();
            if (statusCode == 200 && httpResponseExecute.getEntity() != null && httpResponseExecute.getEntity().getContentLength() != 0) {
                bm.c(a, "Request successful");
                byte[] bArrA = a(httpResponseExecute.getEntity().getContent());
                byteArrayEntity.consumeContent();
                String string = Integer.toString(a(bArrA));
                if (!httpResponseExecute.containsHeader("FM-Checksum") || httpResponseExecute.getFirstHeader("FM-Checksum").getValue().equals(string)) {
                    return bArrA;
                }
            } else {
                bm.b(a, "Request failed with HTTP " + statusCode);
            }
        } catch (IOException e2) {
            bm.b(a, "IOException: " + e2.toString());
        }
        return null;
    }

    private static byte[] a(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[128];
        while (true) {
            int i = inputStream.read(bArr);
            if (i != -1) {
                byteArrayOutputStream.write(bArr, 0, i);
            } else {
                return byteArrayOutputStream.toByteArray();
            }
        }
    }

    private static <A extends SpecificRecordBase> A a(byte[] bArr, Class<A> cls) {
        try {
            return (A) new SpecificDatumReader(cls).read(null, f.binaryDecoder(new ByteArrayInputStream(bArr), (BinaryDecoder) null));
        } catch (IOException e2) {
            String str = "IOException in parseAvroBinary:" + e2.getMessage();
            return null;
        } catch (ClassCastException e3) {
            String str2 = "ClassCastException in parseAvroBinary:" + e3.getMessage();
            return null;
        }
    }

    private static int a(byte[] bArr) {
        CrcMessageDigest crcMessageDigest = new CrcMessageDigest();
        crcMessageDigest.update(bArr);
        return crcMessageDigest.getChecksum();
    }

    private void b(byte[] bArr) {
        SdkLogResponse sdkLogResponse = (SdkLogResponse) a(bArr, SdkLogResponse.class);
        if (sdkLogResponse != null) {
            String str = "got an AdLogResponse:" + sdkLogResponse;
            if (sdkLogResponse.a().toString().equals("success")) {
                a(sdkLogResponse);
                return;
            }
            Iterator<CharSequence> it = sdkLogResponse.b().iterator();
            while (it.hasNext()) {
                bm.b(a, it.next().toString());
            }
        }
    }

    final synchronized void k() {
        DataOutputStream dataOutputStream;
        try {
            try {
                try {
                    if (ah.a(this.l)) {
                        dataOutputStream = new DataOutputStream(new FileOutputStream(this.l));
                        try {
                            dataOutputStream.writeShort(46586);
                            synchronized (this.I) {
                                a(this.I, dataOutputStream);
                            }
                            dataOutputStream.writeShort(0);
                            ac.a(dataOutputStream);
                        } catch (Throwable th) {
                            th = th;
                            bm.b(a, "", th);
                            ac.a(dataOutputStream);
                        }
                    } else {
                        ac.a((Closeable) null);
                    }
                } catch (Throwable th2) {
                    th = th2;
                    dataOutputStream = null;
                }
            } catch (Throwable th3) {
                throw th3;
            }
        } catch (Throwable th4) {
            th = th4;
        }
    }

    final synchronized void l() {
        new k(this).execute(new Void[0]);
    }

    final synchronized void a(DataInputStream dataInputStream) {
        while (dataInputStream.readUnsignedShort() != 0) {
            synchronized (this.I) {
                this.I.add(new bl(dataInputStream));
            }
        }
        this.k = true;
    }

    private synchronized void a(List<bl> list, DataOutputStream dataOutputStream) {
        int size = list.size();
        for (int i = 0; i < size; i++) {
            try {
                list.get(i).a(dataOutputStream);
            } catch (IOException e2) {
                bm.a(a, "unable to convert adLog to byte[]: " + list.get(i).b());
            }
        }
    }

    final synchronized bl a(bl blVar, String str, boolean z, Map<String, String> map) {
        synchronized (blVar) {
            if (!this.I.contains(blVar)) {
                this.I.add(blVar);
            }
            blVar.a(a(str, z, map));
        }
        return blVar;
    }

    private bl a(String str, String str2, boolean z) {
        bl blVarA = this.J.get(str);
        if (blVarA == null) {
            blVarA = ac.a(this, str);
        }
        return a(blVarA, str2, true, (Map<String, String>) null);
    }

    private synchronized at a(String str, boolean z, Map<String, String> map) {
        return new at(str, z, d(), map);
    }

    final void b(bl blVar) {
        this.w = blVar;
    }

    final bl m() {
        return this.w;
    }

    final void a(AdUnit adUnit) {
        this.x = adUnit;
    }

    final AdUnit n() {
        return this.x;
    }

    private static List<y> a(AdFrame adFrame, bj bjVar) {
        ArrayList arrayList = new ArrayList();
        List<Callback> listE = adFrame.e();
        String str = bjVar.a;
        for (Callback callback : listE) {
            if (callback.a().toString().equals(str)) {
                for (CharSequence charSequence : callback.b()) {
                    HashMap map = new HashMap();
                    String string = charSequence.toString();
                    int iIndexOf = string.indexOf(63);
                    if (iIndexOf != -1) {
                        String strSubstring = string.substring(0, iIndexOf);
                        String strSubstring2 = string.substring(iIndexOf + 1);
                        if (strSubstring2.contains("%{eventParams}")) {
                            strSubstring2 = strSubstring2.replace("%{eventParams}", "");
                            map.putAll(bjVar.b);
                        }
                        map.putAll(ac.e(strSubstring2));
                        string = strSubstring;
                    }
                    arrayList.add(new y(string, map, bjVar));
                }
            }
        }
        return arrayList;
    }

    public final void a(bj bjVar, ao aoVar, int i) {
        y yVar;
        boolean z;
        String str = "onEvent:event=" + bjVar.a + ",params=" + bjVar.b;
        List<y> listA = a(bjVar.d.c().get(bjVar.f), bjVar);
        if (listA.isEmpty()) {
            for (Map.Entry<String, String> entry : this.P.entrySet()) {
                if (entry.getKey().equals(bjVar.a)) {
                    listA.add(new y(entry.getValue(), bjVar.b, bjVar));
                }
            }
        }
        if (bjVar.a.equals("adWillClose")) {
            if (bjVar.a.equals("clicked")) {
                if (this.G != null) {
                    this.G.onAdClicked(bjVar.d.a().toString());
                    this.G.onAdClosed(bjVar.d.a().toString());
                }
            } else if (this.G != null) {
                this.G.onAdClosed(bjVar.d.a().toString());
            }
            Iterator<y> it = listA.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z = false;
                    break;
                }
                if (this.Q.contains(it.next().a)) {
                    z = true;
                    break;
                }
            }
            if (!z) {
                listA.add(new y("closeAd", Collections.emptyMap(), bjVar));
            }
        }
        if (bjVar.a.equals("renderFailed") && this.G != null) {
            this.G.onRenderFailed(bjVar.d.a().toString());
        }
        if (bjVar.a.equals("clicked") && this.G != null) {
            this.G.onAdClicked(bjVar.d.a().toString());
            this.G.onAdOpened(bjVar.d.a().toString());
        }
        y yVar2 = null;
        for (y yVar3 : listA) {
            if (yVar3.a.equals("logEvent")) {
                yVar3.b.put("__sendToServer", "true");
                yVar = yVar3;
            } else {
                yVar = yVar2;
            }
            if (yVar3.a.equals("loadAdComponents")) {
                for (Map.Entry<String, String> entry2 : yVar3.c.b.entrySet()) {
                    yVar3.b.put(entry2.getKey().toString(), entry2.getValue().toString());
                }
            }
            aoVar.a(yVar3, this, i + 1);
            yVar2 = yVar;
        }
        if (yVar2 == null) {
            HashMap map = new HashMap();
            map.put("__sendToServer", Servlets.PARAMETER_FALSE);
            aoVar.a(new y("logEvent", map, bjVar), this, i + 1);
        }
    }

    @Override // com.flurry.android.ao
    public final void a(y yVar, bo boVar, int i) {
        long j;
        String str;
        String str2 = "performAction:action=" + yVar.a + ",params=" + yVar.b + ",triggering event=" + yVar.c.a;
        String str3 = yVar.a;
        Context context = yVar.c.c;
        bl blVar = yVar.c.e;
        AdUnit adUnit = yVar.c.d;
        if (i > 10) {
            String str4 = "Maximum depth for event/action loop exceeded when performing action:" + str3 + Servlets.VALUE_SEPARATOR + yVar.b + ",triggered by:" + yVar.c.a;
            return;
        }
        if (str3.equals("directOpen")) {
            if (yVar.c.b.containsKey(NativeProtocol.IMAGE_URL_KEY)) {
                String str5 = yVar.c.b.get(NativeProtocol.IMAGE_URL_KEY);
                if (str5.startsWith("market://")) {
                    if (this.G != null) {
                        this.G.onApplicationExit(adUnit.a().toString());
                    }
                    b(context, str5);
                    return;
                }
                Intent intent = new Intent();
                intent.setClass(context, FlurryFullscreenTakeoverActivity.class);
                intent.putExtra(NativeProtocol.IMAGE_URL_KEY, str5);
                if (ac.a(context, intent)) {
                    context.startActivity(intent);
                    if (this.G != null) {
                        this.G.onAdOpened(adUnit.a().toString());
                        return;
                    }
                    return;
                }
                bm.d(a, "Can't start FlurryFullscreenTakeoverActivity, was it declared in the manifest? Falling back to default browser");
                ac.a(context, str5);
                return;
            }
            bm.b(a, "failed to perform directOpen action: no url in " + yVar.c.a);
            return;
        }
        if (str3.equals("processRedirect")) {
            if (yVar.b.containsKey(NativeProtocol.IMAGE_URL_KEY)) {
                if (this.G != null) {
                    this.G.onApplicationExit(adUnit.a().toString());
                }
                String str6 = yVar.b.get(NativeProtocol.IMAGE_URL_KEY);
                if (str6.startsWith("http")) {
                    String strA = a(blVar, adUnit, yVar, str6);
                    try {
                        str = new ai(this, context, strA).execute(new Void[0]).get();
                    } catch (InterruptedException e2) {
                        e2.printStackTrace();
                        str = "";
                    } catch (ExecutionException e3) {
                        e3.printStackTrace();
                        str = "";
                    }
                    if (str != null) {
                        a(context, str, true);
                        return;
                    } else {
                        bm.d(a, "Redirect URL could not be found for: " + strA);
                        return;
                    }
                }
                a(context, str6, false);
                return;
            }
            return;
        }
        if (str3.equals("verifyUrl")) {
            if (yVar.b.containsKey(NativeProtocol.IMAGE_URL_KEY)) {
                Intent launchIntentForPackage = context.getPackageManager().getLaunchIntentForPackage(yVar.b.get(NativeProtocol.IMAGE_URL_KEY));
                boVar.a(new bj(launchIntentForPackage != null && ac.a(context, launchIntentForPackage) ? "urlVerified" : "urlNotVerified", Collections.emptyMap(), yVar.c.c, adUnit, blVar, yVar.c.f), this, i + 1);
                return;
            }
            return;
        }
        if (str3.equals("launchPackage")) {
            if (yVar.b.containsKey("package")) {
                String str7 = yVar.b.get("package");
                Intent launchIntentForPackage2 = context.getPackageManager().getLaunchIntentForPackage(str7);
                if (launchIntentForPackage2 == null || !ac.a(context, launchIntentForPackage2)) {
                    a(context, "https://play.google.com/store/apps/details?id=" + str7, false);
                    return;
                } else {
                    context.startActivity(launchIntentForPackage2);
                    return;
                }
            }
            return;
        }
        if (str3.equals("sendUrlAsync")) {
            if (yVar.b.containsKey(NativeProtocol.IMAGE_URL_KEY)) {
                if (this.G != null) {
                    this.G.onApplicationExit(adUnit.a().toString());
                }
                String strA2 = a(blVar, adUnit, yVar, yVar.b.get(NativeProtocol.IMAGE_URL_KEY));
                String str8 = "url after is: " + strA2;
                this.E.post(new d(this, context, strA2));
                return;
            }
            return;
        }
        if (str3.equals("sendAdLogs")) {
            j();
            return;
        }
        if (str3.equals("logEvent")) {
            boolean z = yVar.b.containsKey("__sendToServer") && yVar.b.get("__sendToServer").equals("true");
            yVar.b.remove("__sendToServer");
            a(yVar.c.e, yVar.c.a, z, yVar.b);
            return;
        }
        if (!str3.equals("nextFrame")) {
            if (str3.equals("nextAdUnit")) {
                x xVarA = this.d.a(adUnit.a().toString());
                if (xVarA != null) {
                    if (!yVar.b.containsKey("delay")) {
                        j = 30;
                    } else {
                        try {
                            j = Long.parseLong(yVar.b.get("delay"));
                        } catch (NumberFormatException e4) {
                            String str9 = "caught NumberFormatException with delay parameter in nextAdUnit:" + yVar.b.get("delay");
                            j = 30;
                        }
                    }
                    xVarA.a((int) (j * 1000));
                    this.d.a(xVarA);
                    return;
                }
                this.O = this.c.a(yVar.c.d.a().toString());
                return;
            }
            String str10 = "Unknown action:" + str3 + ",triggered by:" + yVar.c.a;
        }
    }

    final List<AdUnit> a(String str, int i, int i2, boolean z, FlurryAdSize flurryAdSize) {
        String str2;
        byte[] bArrB = b(str, i, i2, z, flurryAdSize);
        if (bArrB == null || bArrB.length < 1) {
            return Collections.emptyList();
        }
        if (this.r != null) {
            str2 = this.r + "/v3/getAds.do";
        } else {
            str2 = FlurryAgent.getUseHttps() ? "https://ads.flurry.com/v3/getAds.do" : "http://ads.flurry.com/v3/getAds.do";
        }
        byte[] bArrB2 = b(bArrB, str2);
        if (bArrB2 == null || bArrB2.length < 1) {
            return Collections.emptyList();
        }
        AdResponse adResponse = (AdResponse) a(bArrB2, AdResponse.class);
        if (adResponse == null) {
            return Collections.emptyList();
        }
        String str3 = "adResponse: " + adResponse;
        if (adResponse.b().size() > 0) {
            bm.b(a, "Ad server responded with the following error(s):");
            Iterator<CharSequence> it = adResponse.b().iterator();
            while (it.hasNext()) {
                bm.b(a, it.next().toString());
            }
            return Collections.emptyList();
        }
        if (adResponse.a() == null || adResponse.a().size() == 0) {
            bm.b(a, "Ad server responded but sent no ad units.");
            return Collections.emptyList();
        }
        return adResponse.a();
    }

    final void b(List<AdUnit> list) {
        this.c.a(list);
    }

    private boolean f(String str) {
        return this.c.b(str);
    }

    private aj g(String str) {
        return this.d.c(str);
    }

    private void h(String str) {
        this.d.d(str);
    }
}
