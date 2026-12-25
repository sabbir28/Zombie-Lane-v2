package com.fortumo.android;

import android.content.Context;
import android.location.Criteria;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import com.dchoc.hud.HUDButton;
import com.tapjoy.TapjoyConstants;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.security.KeyStore;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.WeakHashMap;
import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.conn.scheme.PlainSocketFactory;
import org.apache.http.conn.scheme.Scheme;
import org.apache.http.conn.scheme.SchemeRegistry;
import org.apache.http.entity.ByteArrayEntity;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.impl.conn.tsccm.ThreadSafeClientConnManager;
import org.apache.http.params.BasicHttpParams;
import org.apache.http.params.HttpConnectionParams;
import org.apache.http.params.HttpParams;

/* JADX INFO: loaded from: classes.dex */
public final class d implements LocationListener {
    private static final String[] a = {"9774d56d682e549c", "dead00beef"};
    private static volatile String b = null;
    private static volatile String c = "http://data.flurry.com/aap.do";
    private static volatile String d = "https://data.flurry.com/aap.do";
    private static volatile String e = null;
    private static volatile String f = "http://ad.flurry.com/getCanvas.do";
    private static volatile String g = null;
    private static volatile String h = "http://ad.flurry.com/getAndroidApp.do";
    private static final d i = new d();
    private static long j = TapjoyConstants.TIMER_INCREMENT;
    private static boolean k = true;
    private static boolean l = true;
    private boolean A;
    private long B;
    private long D;
    private long E;
    private long F;
    private int L;
    private Location M;
    private boolean P;
    private int Q;
    private final Handler m;
    private File n;
    private long r;
    private String t;
    private String u;
    private String v;
    private List x;
    private LocationManager y;
    private String z;
    private File o = null;
    private volatile boolean p = false;
    private volatile boolean q = false;
    private Map s = new WeakHashMap();
    private boolean w = true;
    private List C = new ArrayList();
    private String G = "";
    private String H = "";
    private byte I = -1;
    private String J = "";
    private byte K = -1;
    private Map N = new HashMap();
    private List O = new ArrayList();
    private List R = new ArrayList();
    private w S = new w();

    static /* synthetic */ void a(d dVar, Context context, boolean z) {
        Location locationE = null;
        if (z) {
            try {
                locationE = dVar.e(context);
            } catch (Throwable th) {
                i.b("FlurryAgent", "", th);
                return;
            }
        }
        synchronized (dVar) {
            dVar.M = locationE;
        }
        dVar.g();
    }

    static /* synthetic */ void d(d dVar) {
        boolean z;
        try {
            synchronized (dVar) {
                z = !dVar.p && SystemClock.elapsedRealtime() - dVar.r > j && dVar.C.size() > 0;
            }
            if (z) {
                dVar.g();
            }
        } catch (Throwable th) {
            i.b("FlurryAgent", "", th);
        }
    }

    static {
        new b();
    }

    final void a(Throwable th) {
        th.printStackTrace();
        String message = "";
        StackTraceElement[] stackTrace = th.getStackTrace();
        if (stackTrace != null && stackTrace.length > 0) {
            StackTraceElement stackTraceElement = stackTrace[0];
            StringBuilder sb = new StringBuilder();
            sb.append(stackTraceElement.getClassName()).append(".").append(stackTraceElement.getMethodName()).append(":").append(stackTraceElement.getLineNumber());
            if (th.getMessage() != null) {
                sb.append(" (" + th.getMessage() + ")");
            }
            message = sb.toString();
        } else if (th.getMessage() != null) {
            message = th.getMessage();
        }
        try {
            i.a("uncaught", message, th.getClass().toString());
        } catch (Throwable th2) {
            i.b("FlurryAgent", "", th2);
        }
        this.s.clear();
        a((Context) null, true);
    }

    private d() {
        HandlerThread handlerThread = new HandlerThread("FlurryAgent");
        handlerThread.start();
        this.m = new Handler(handlerThread.getLooper());
    }

    public static void a(String str) {
        synchronized (i) {
            i.v = str;
        }
    }

    public static void a() {
        synchronized (i) {
            i.a();
        }
    }

    public static void b() {
        synchronized (i) {
            if (i.p) {
                i.b("FlurryAgent", "Cannot setCaptureUncaughtExceptions after onSessionStart");
            } else {
                l = false;
            }
        }
    }

    public static void a(Context context, String str) {
        if (context == null) {
            throw new NullPointerException("Null context");
        }
        if (str == null || str.length() == 0) {
            throw new IllegalArgumentException("Api key not specified");
        }
        try {
            i.b(context, str);
        } catch (Throwable th) {
            i.b("FlurryAgent", "", th);
        }
    }

    public static void a(Context context) {
        if (context == null) {
            throw new NullPointerException("Null context");
        }
        try {
            i.a(context, false);
        } catch (Throwable th) {
            i.b("FlurryAgent", "", th);
        }
    }

    public static void b(String str) {
        try {
            i.b(str, (Map) null);
        } catch (Throwable th) {
            i.b("FlurryAgent", "Failed to log event: " + str, th);
        }
    }

    public static void a(String str, Map map) {
        try {
            i.b(str, map);
        } catch (Throwable th) {
            i.b("FlurryAgent", "Failed to log event: " + str, th);
        }
    }

    private synchronized void b(Context context, String str) {
        if (this.t != null && !this.t.equals(str)) {
            i.b("FlurryAgent", "onStartSession called with different api keys: " + this.t + " and " + str);
        }
        if (((Context) this.s.put(context, context)) != null) {
            i.d("FlurryAgent", "onStartSession called with duplicate context, use a specific Activity or Service as context instead of using a global context");
        }
        if (!this.p) {
            i.a("FlurryAgent", "Initializing Flurry session");
            this.t = str;
            this.o = context.getFileStreamPath(".flurryagent." + Integer.toString(this.t.hashCode(), 16));
            this.n = context.getFileStreamPath(".flurryb.");
            if (l) {
                Thread.setDefaultUncaughtExceptionHandler(new e());
            }
            Context applicationContext = context.getApplicationContext();
            if (this.v == null) {
                this.v = d(applicationContext);
            }
            String packageName = applicationContext.getPackageName();
            if (this.u != null && !this.u.equals(packageName)) {
                i.b("FlurryAgent", "onStartSession called from different application packages: " + this.u + " and " + packageName);
            }
            this.u = packageName;
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            if (jElapsedRealtime - this.r > j) {
                i.a("FlurryAgent", "New session");
                this.D = System.currentTimeMillis();
                this.E = jElapsedRealtime;
                this.F = -1L;
                this.J = "";
                this.L = 0;
                this.M = null;
                this.H = TimeZone.getDefault().getID();
                this.G = Locale.getDefault().getLanguage() + "_" + Locale.getDefault().getCountry();
                this.N = new HashMap();
                this.O = new ArrayList();
                this.P = true;
                this.R = new ArrayList();
                this.Q = 0;
                a(new o(this, applicationContext, this.w));
            } else {
                i.a("FlurryAgent", "Continuing previous session");
                if (!this.C.isEmpty()) {
                    this.C.remove(this.C.size() - 1);
                }
            }
            this.p = true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x002c  */
    /* JADX WARN: Code duplicated, block: B:15:0x002f A[Catch: all -> 0x0087, TryCatch #0 {, blocks: (B:4:0x0003, B:6:0x000d, B:7:0x0014, B:9:0x0018, B:11:0x0020, B:15:0x002f, B:17:0x003b, B:18:0x005f, B:20:0x006e, B:21:0x0075, B:24:0x0082), top: B:29:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:17:0x003b A[Catch: all -> 0x0087, TryCatch #0 {, blocks: (B:4:0x0003, B:6:0x000d, B:7:0x0014, B:9:0x0018, B:11:0x0020, B:15:0x002f, B:17:0x003b, B:18:0x005f, B:20:0x006e, B:21:0x0075, B:24:0x0082), top: B:29:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:20:0x006e A[Catch: all -> 0x0087, TryCatch #0 {, blocks: (B:4:0x0003, B:6:0x000d, B:7:0x0014, B:9:0x0018, B:11:0x0020, B:15:0x002f, B:17:0x003b, B:18:0x005f, B:20:0x006e, B:21:0x0075, B:24:0x0082), top: B:29:0x0003 }] */
    /* JADX WARN: Code duplicated, block: B:24:0x0082 A[Catch: all -> 0x0087, TRY_ENTER, TRY_LEAVE, TryCatch #0 {, blocks: (B:4:0x0003, B:6:0x000d, B:7:0x0014, B:9:0x0018, B:11:0x0020, B:15:0x002f, B:17:0x003b, B:18:0x005f, B:20:0x006e, B:21:0x0075, B:24:0x0082), top: B:29:0x0003 }] */
    private synchronized void a(Context context, boolean z) {
        Context applicationContext;
        String packageName;
        if (context != null) {
            if (((Context) this.s.remove(context)) == null) {
                i.d("FlurryAgent", "onEndSession called without context from corresponding onStartSession");
            }
            if (this.p && this.s.isEmpty()) {
                i.a("FlurryAgent", "Ending session");
                i();
                if (context == null) {
                    applicationContext = null;
                } else {
                    applicationContext = context.getApplicationContext();
                }
                if (context != null) {
                    packageName = applicationContext.getPackageName();
                    if (!this.u.equals(packageName)) {
                        i.b("FlurryAgent", "onEndSession called from different application package, expected: " + this.u + " actual: " + packageName);
                    }
                }
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                this.r = jElapsedRealtime;
                this.F = jElapsedRealtime - this.E;
                if (this.z == null) {
                    i.b("FlurryAgent", "Not creating report because of bad Android ID or generated ID is null");
                }
                a(new m(this, z));
                this.p = false;
            }
        } else if (this.p) {
            i.a("FlurryAgent", "Ending session");
            i();
            if (context == null) {
                applicationContext = null;
            } else {
                applicationContext = context.getApplicationContext();
            }
            if (context != null) {
                packageName = applicationContext.getPackageName();
                if (!this.u.equals(packageName)) {
                    i.b("FlurryAgent", "onEndSession called from different application package, expected: " + this.u + " actual: " + packageName);
                }
            }
            long jElapsedRealtime2 = SystemClock.elapsedRealtime();
            this.r = jElapsedRealtime2;
            this.F = jElapsedRealtime2 - this.E;
            if (this.z == null) {
                i.b("FlurryAgent", "Not creating report because of bad Android ID or generated ID is null");
            }
            a(new m(this, z));
            this.p = false;
        }
        throw th;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void e() {
        DataOutputStream dataOutputStream;
        DataOutputStream dataOutputStream2 = null;
        try {
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                dataOutputStream = new DataOutputStream(byteArrayOutputStream);
                try {
                    dataOutputStream.writeShort(1);
                    dataOutputStream.writeUTF(this.v);
                    dataOutputStream.writeLong(this.D);
                    dataOutputStream.writeLong(this.F);
                    dataOutputStream.writeLong(0L);
                    dataOutputStream.writeUTF(this.G);
                    dataOutputStream.writeUTF(this.H);
                    dataOutputStream.writeByte(this.I);
                    dataOutputStream.writeUTF(this.J == null ? "" : this.J);
                    if (this.M == null) {
                        dataOutputStream.writeBoolean(false);
                    } else {
                        dataOutputStream.writeBoolean(true);
                        dataOutputStream.writeDouble(a(this.M.getLatitude()));
                        dataOutputStream.writeDouble(a(this.M.getLongitude()));
                        dataOutputStream.writeFloat(this.M.getAccuracy());
                    }
                    dataOutputStream.writeInt(0);
                    dataOutputStream.writeByte(-1);
                    dataOutputStream.writeByte(-1);
                    dataOutputStream.writeByte(this.K);
                    dataOutputStream.writeBoolean(false);
                    dataOutputStream.writeShort(this.N.size());
                    for (Map.Entry entry : this.N.entrySet()) {
                        dataOutputStream.writeUTF((String) entry.getKey());
                        dataOutputStream.writeInt(((r) entry.getValue()).a);
                    }
                    dataOutputStream.writeShort(this.O.size());
                    Iterator it = this.O.iterator();
                    while (it.hasNext()) {
                        dataOutputStream.write(((f) it.next()).a());
                    }
                    dataOutputStream.writeBoolean(this.P);
                    dataOutputStream.writeInt(this.L);
                    dataOutputStream.writeShort(this.R.size());
                    for (g gVar : this.R) {
                        dataOutputStream.writeLong(gVar.a);
                        dataOutputStream.writeUTF(gVar.b);
                        dataOutputStream.writeUTF(gVar.c);
                        dataOutputStream.writeUTF(gVar.d);
                    }
                    dataOutputStream.writeShort(0);
                    this.C.add(byteArrayOutputStream.toByteArray());
                    c.a(dataOutputStream);
                } catch (IOException e2) {
                    e = e2;
                    dataOutputStream2 = dataOutputStream;
                    try {
                        i.b("FlurryAgent", "", e);
                        c.a(dataOutputStream2);
                    } catch (Throwable th) {
                        th = th;
                        dataOutputStream = dataOutputStream2;
                        c.a(dataOutputStream);
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    c.a(dataOutputStream);
                    throw th;
                }
            } catch (IOException e3) {
                e = e3;
            } catch (Throwable th3) {
                th = th3;
                dataOutputStream = null;
            }
        } catch (Throwable th4) {
            throw th4;
        }
    }

    private static double a(double d2) {
        return Math.round(d2 * 1000.0d) / 1000.0d;
    }

    private void a(Runnable runnable) {
        this.m.post(runnable);
    }

    private synchronized void b(String str, Map map) {
        if (this.O == null) {
            i.b("FlurryAgent", "onEvent called before onStartSession.  Event: " + str);
        } else {
            long jElapsedRealtime = SystemClock.elapsedRealtime() - this.E;
            String strA = c.a(str, 255);
            if (strA.length() != 0) {
                r rVar = (r) this.N.get(strA);
                if (rVar == null) {
                    if (this.N.size() < 100) {
                        r rVar2 = new r();
                        rVar2.a = 1;
                        this.N.put(strA, rVar2);
                        i.a("FlurryAgent", "Event count incremented: " + strA);
                    } else if (i.a("FlurryAgent")) {
                        i.a("FlurryAgent", "Too many different events. Event not counted: " + strA);
                    }
                } else {
                    rVar.a++;
                    i.a("FlurryAgent", "Event count incremented: " + strA);
                }
                if (k && this.O.size() < 200 && this.Q < 16000) {
                    if (map == null) {
                        map = Collections.emptyMap();
                    }
                    if (map.size() > 10) {
                        if (i.a("FlurryAgent")) {
                            i.a("FlurryAgent", "MaxEventParams exceeded: " + map.size());
                        }
                    } else {
                        f fVar = new f(strA, map, jElapsedRealtime);
                        if (fVar.a().length + this.Q <= 16000) {
                            this.O.add(fVar);
                            this.Q = fVar.a().length + this.Q;
                            i.a("FlurryAgent", "Logged event: " + strA);
                        } else {
                            this.Q = 16000;
                            this.P = false;
                            i.a("FlurryAgent", "Event Log size exceeded. No more event details logged.");
                        }
                    }
                } else {
                    this.P = false;
                }
            }
        }
    }

    private synchronized void a(String str, String str2, String str3) {
        if (this.R == null) {
            i.b("FlurryAgent", "onError called before onStartSession.  Error: " + str);
        } else {
            this.L++;
            if (this.R.size() < 10) {
                g gVar = new g();
                gVar.a = System.currentTimeMillis();
                gVar.b = c.a(str, 255);
                gVar.c = c.a(str2, 512);
                gVar.d = c.a(str3, 255);
                this.R.add(gVar);
                i.a("FlurryAgent", "Error logged: " + gVar.b);
            } else {
                i.a("FlurryAgent", "Max errors logged. No more errors logged.");
            }
        }
    }

    private synchronized byte[] f() {
        DataOutputStream dataOutputStream;
        byte[] byteArray;
        try {
            try {
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    dataOutputStream = new DataOutputStream(byteArrayOutputStream);
                    try {
                        dataOutputStream.writeShort(15);
                        dataOutputStream.writeShort(0);
                        dataOutputStream.writeLong(0L);
                        dataOutputStream.writeShort(0);
                        dataOutputStream.writeShort(3);
                        dataOutputStream.writeShort(121);
                        dataOutputStream.writeLong(System.currentTimeMillis());
                        dataOutputStream.writeUTF(this.t);
                        dataOutputStream.writeUTF(this.v);
                        dataOutputStream.writeShort(0);
                        dataOutputStream.writeUTF(this.z);
                        dataOutputStream.writeLong(this.B);
                        dataOutputStream.writeLong(this.D);
                        dataOutputStream.writeShort(6);
                        dataOutputStream.writeUTF("device.model");
                        dataOutputStream.writeUTF(Build.MODEL);
                        dataOutputStream.writeUTF("build.brand");
                        dataOutputStream.writeUTF(Build.BRAND);
                        dataOutputStream.writeUTF("build.id");
                        dataOutputStream.writeUTF(Build.ID);
                        dataOutputStream.writeUTF("version.release");
                        dataOutputStream.writeUTF(Build.VERSION.RELEASE);
                        dataOutputStream.writeUTF("build.device");
                        dataOutputStream.writeUTF(Build.DEVICE);
                        dataOutputStream.writeUTF("build.product");
                        dataOutputStream.writeUTF(Build.PRODUCT);
                        int size = this.C.size();
                        dataOutputStream.writeShort(size);
                        for (int i2 = 0; i2 < size; i2++) {
                            dataOutputStream.write((byte[]) this.C.get(i2));
                        }
                        this.x = new ArrayList(this.C);
                        dataOutputStream.close();
                        byteArray = byteArrayOutputStream.toByteArray();
                        c.a(dataOutputStream);
                    } catch (Throwable th) {
                        th = th;
                        i.b("FlurryAgent", "Error when generating report", th);
                        c.a(dataOutputStream);
                        byteArray = null;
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
        return byteArray;
    }

    private boolean a(byte[] bArr) {
        boolean zA = false;
        String str = c;
        if (str != null) {
            try {
                zA = a(bArr, str);
            } catch (Exception e2) {
                i.a("FlurryAgent", "Sending report exception: " + e2.getMessage());
            }
            if (zA) {
            }
        }
        return zA;
    }

    private boolean a(byte[] bArr, String str) throws IOException {
        boolean z = true;
        if (!"local".equals(str)) {
            i.a("FlurryAgent", "Sending report to: " + str);
            ByteArrayEntity byteArrayEntity = new ByteArrayEntity(bArr);
            byteArrayEntity.setContentType("application/octet-stream");
            HttpPost httpPost = new HttpPost(str);
            httpPost.setEntity(byteArrayEntity);
            BasicHttpParams basicHttpParams = new BasicHttpParams();
            HttpConnectionParams.setConnectionTimeout(basicHttpParams, 10000);
            HttpConnectionParams.setSoTimeout(basicHttpParams, HUDButton.BUTTON_WINDOW_LEVEL_UP_CLOSE);
            httpPost.getParams().setBooleanParameter("http.protocol.expect-continue", false);
            HttpResponse httpResponseExecute = a(basicHttpParams).execute(httpPost);
            int statusCode = httpResponseExecute.getStatusLine().getStatusCode();
            synchronized (this) {
                if (statusCode == 200) {
                    i.a("FlurryAgent", "Report successful");
                    this.A = true;
                    this.C.removeAll(this.x);
                    HttpEntity entity = httpResponseExecute.getEntity();
                    i.a("FlurryAgent", "Processing report response");
                    if (entity != null && entity.getContentLength() != 0) {
                        try {
                            a(new DataInputStream(entity.getContent()));
                            entity.consumeContent();
                        } catch (Throwable th) {
                            entity.consumeContent();
                            throw th;
                        }
                    }
                } else {
                    i.a("FlurryAgent", "Report failed. HTTP response: " + statusCode);
                    z = false;
                }
                this.x = null;
            }
        }
        return z;
    }

    private static void a(DataInputStream dataInputStream) throws IOException {
        int unsignedShort;
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        HashMap map3 = new HashMap();
        HashMap map4 = new HashMap();
        HashMap map5 = new HashMap();
        HashMap map6 = new HashMap();
        do {
            unsignedShort = dataInputStream.readUnsignedShort();
            int i2 = dataInputStream.readInt();
            switch (unsignedShort) {
                case 258:
                    dataInputStream.readInt();
                    break;
                case 259:
                    byte b2 = dataInputStream.readByte();
                    int unsignedShort2 = dataInputStream.readUnsignedShort();
                    x[] xVarArr = new x[unsignedShort2];
                    for (int i3 = 0; i3 < unsignedShort2; i3++) {
                        xVarArr[i3] = new x(dataInputStream);
                    }
                    map.put(Byte.valueOf(b2), xVarArr);
                    break;
                case 260:
                case 261:
                case 265:
                case 267:
                default:
                    i.a("FlurryAgent", "Unknown chunkType: " + unsignedShort);
                    dataInputStream.skipBytes(i2);
                    break;
                case 262:
                    int unsignedShort3 = dataInputStream.readUnsignedShort();
                    for (int i4 = 0; i4 < unsignedShort3; i4++) {
                        a aVar = new a(dataInputStream);
                        map2.put(Long.valueOf(aVar.a), aVar);
                    }
                    break;
                case 263:
                    int i5 = dataInputStream.readInt();
                    for (int i6 = 0; i6 < i5; i6++) {
                        p pVar = new p(dataInputStream);
                        map4.put(pVar.a, pVar);
                        i.a("FlurryAgent", "Parsed hook: " + pVar);
                    }
                    break;
                case 264:
                    break;
                case 266:
                    byte b3 = dataInputStream.readByte();
                    for (int i7 = 0; i7 < b3; i7++) {
                        n nVar = new n(dataInputStream);
                        map5.put(Byte.valueOf(nVar.a), nVar);
                    }
                    break;
                case 268:
                    int i8 = dataInputStream.readInt();
                    for (int i9 = 0; i9 < i8; i9++) {
                        map6.put(Short.valueOf(dataInputStream.readShort()), Long.valueOf(dataInputStream.readLong()));
                    }
                    break;
                case 269:
                    dataInputStream.skipBytes(i2);
                    break;
                case 270:
                    dataInputStream.skipBytes(i2);
                    break;
                case 271:
                    byte b4 = dataInputStream.readByte();
                    for (int i10 = 0; i10 < b4; i10++) {
                        if (((n) map5.get(Byte.valueOf(dataInputStream.readByte()))) != null) {
                            dataInputStream.readUTF();
                            dataInputStream.readUnsignedShort();
                            dataInputStream.readInt();
                            dataInputStream.readUTF();
                            dataInputStream.readUnsignedShort();
                            dataInputStream.readInt();
                            dataInputStream.readUTF();
                            dataInputStream.readUnsignedShort();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                            dataInputStream.readInt();
                        }
                    }
                    break;
                case 272:
                    long j2 = dataInputStream.readLong();
                    l lVar = (l) map3.get(Long.valueOf(j2));
                    if (lVar == null) {
                        lVar = new l();
                    }
                    dataInputStream.readUTF();
                    dataInputStream.readInt();
                    map3.put(Long.valueOf(j2), lVar);
                    break;
                case 273:
                    dataInputStream.skipBytes(i2);
                    break;
            }
        } while (unsignedShort != 264);
    }

    private void g() {
        try {
            i.a("FlurryAgent", "generating report");
            byte[] bArrF = f();
            if (bArrF != null) {
                if (a(bArrF)) {
                    i.a("FlurryAgent", "Done sending " + (this.p ? "initial " : "") + "agent report");
                    h();
                }
            } else {
                i.a("FlurryAgent", "Error generating report");
            }
        } catch (IOException e2) {
            i.a("FlurryAgent", "", e2);
        } catch (Throwable th) {
            i.b("FlurryAgent", "", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v10, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r1v7, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r1v8 */
    public synchronized void b(Context context) {
        DataInputStream dataInputStream;
        this.z = c(context);
        if (this.o.exists()) {
            String r1 = "loading persistent data: " + this.o.getAbsolutePath();
            i.c("FlurryAgent", r1);
            try {
                try {
                    dataInputStream = new DataInputStream(new FileInputStream(this.o));
                    try {
                        if (dataInputStream.readUnsignedShort() == 46586) {
                            b(dataInputStream);
                        } else {
                            i.a("FlurryAgent", "Unexpected file type");
                        }
                        c.a(dataInputStream);
                    } catch (Throwable th) {
                        th = th;
                        i.b("FlurryAgent", "Error when loading persistent file", th);
                        c.a(dataInputStream);
                    }
                } catch (Throwable th2) {
                    th = th2;
                    r1 = 0;
                    c.a((Closeable) r1);
                    throw th;
                }
                try {
                    if (!this.q) {
                        if (this.o.delete()) {
                            i.a("FlurryAgent", "Deleted persistence file");
                        } else {
                            i.b("FlurryAgent", "Cannot delete persistence file");
                        }
                    }
                } catch (Throwable th3) {
                    i.b("FlurryAgent", "", th3);
                }
            } catch (Throwable th4) {
                th = th4;
                c.a((Closeable) r1);
                throw th;
            }
        } else {
            i.c("FlurryAgent", "Agent cache file doesn't exist.");
        }
        if (!this.q) {
            this.A = false;
            this.B = this.D;
            this.q = true;
        }
        if (this.z == null) {
            this.z = "ID" + Long.toString(Double.doubleToLongBits(Math.random()) + (37 * (System.nanoTime() + ((long) (this.t.hashCode() * 37)))), 16);
            i.c("FlurryAgent", "Generated id");
        }
        this.S.a(this.z);
        if (!this.z.startsWith("AND") && !this.n.exists()) {
            c(context, this.z);
        }
    }

    private synchronized void b(DataInputStream dataInputStream) {
        int i2 = 0;
        synchronized (this) {
            int unsignedShort = dataInputStream.readUnsignedShort();
            if (unsignedShort > 2) {
                i.b("FlurryAgent", "Unknown agent file version: " + unsignedShort);
                throw new IOException("Unknown agent file version: " + unsignedShort);
            }
            if (unsignedShort >= 2) {
                String utf = dataInputStream.readUTF();
                i.a("FlurryAgent", "Loading API key: " + c(this.t));
                if (utf.equals(this.t)) {
                    String utf2 = dataInputStream.readUTF();
                    if (this.z == null) {
                        i.a("FlurryAgent", "Loading phoneId: " + utf2);
                    }
                    this.z = utf2;
                    this.A = dataInputStream.readBoolean();
                    this.B = dataInputStream.readLong();
                    i.a("FlurryAgent", "Loading session reports");
                    while (true) {
                        int unsignedShort2 = dataInputStream.readUnsignedShort();
                        if (unsignedShort2 == 0) {
                            break;
                        }
                        byte[] bArr = new byte[unsignedShort2];
                        dataInputStream.readFully(bArr);
                        this.C.add(0, bArr);
                        i2++;
                        i.a("FlurryAgent", "Session report added: " + i2);
                    }
                    i.a("FlurryAgent", "Persistent file loaded");
                    this.q = true;
                } else {
                    i.a("FlurryAgent", "Api keys do not match, old: " + c(utf) + ", new: " + c(this.t));
                }
            } else {
                i.d("FlurryAgent", "Deleting old file version: " + unsignedShort);
            }
        }
    }

    private static String c(String str) {
        if (str != null && str.length() > 4) {
            StringBuilder sb = new StringBuilder();
            for (int i2 = 0; i2 < str.length() - 4; i2++) {
                sb.append('*');
            }
            sb.append(str.substring(str.length() - 4));
            return sb.toString();
        }
        return str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void h() {
        DataOutputStream dataOutputStream;
        try {
            try {
                if (a(this.o)) {
                    dataOutputStream = new DataOutputStream(new FileOutputStream(this.o));
                    try {
                        try {
                            dataOutputStream.writeShort(46586);
                            dataOutputStream.writeShort(2);
                            dataOutputStream.writeUTF(this.t);
                            dataOutputStream.writeUTF(this.z);
                            dataOutputStream.writeBoolean(this.A);
                            dataOutputStream.writeLong(this.B);
                            for (int size = this.C.size() - 1; size >= 0; size--) {
                                byte[] bArr = (byte[]) this.C.get(size);
                                int length = bArr.length;
                                if (length + 2 + dataOutputStream.size() > 50000) {
                                    i.a("FlurryAgent", "discarded sessions: " + size);
                                    break;
                                } else {
                                    dataOutputStream.writeShort(length);
                                    dataOutputStream.write(bArr);
                                }
                            }
                            dataOutputStream.writeShort(0);
                            c.a(dataOutputStream);
                        } catch (Throwable th) {
                            th = th;
                            c.a(dataOutputStream);
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        i.b("FlurryAgent", "", th);
                        c.a(dataOutputStream);
                    }
                } else {
                    c.a((Closeable) null);
                }
            } catch (Throwable th3) {
                th = th3;
                dataOutputStream = null;
                c.a(dataOutputStream);
                throw th;
            }
        } catch (Throwable th4) {
            throw th4;
        }
    }

    private static boolean a(File file) {
        File parentFile = file.getParentFile();
        if (parentFile.mkdirs() || parentFile.exists()) {
            return true;
        }
        i.b("FlurryAgent", "Unable to create persistent dir: " + parentFile);
        return false;
    }

    private synchronized void c(Context context, String str) {
        DataOutputStream dataOutputStream;
        this.n = context.getFileStreamPath(".flurryb.");
        if (a(this.n)) {
            try {
                try {
                    dataOutputStream = new DataOutputStream(new FileOutputStream(this.n));
                    try {
                        dataOutputStream.writeInt(1);
                        dataOutputStream.writeUTF(str);
                        c.a(dataOutputStream);
                    } catch (Throwable th) {
                        th = th;
                        i.b("FlurryAgent", "Error when saving b file", th);
                        c.a(dataOutputStream);
                    }
                } catch (Throwable th2) {
                    th = th2;
                    dataOutputStream = null;
                }
            } catch (Throwable th3) {
                th = th3;
                c.a(dataOutputStream);
                throw th;
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r2v17 */
    /* JADX WARN: Type inference failed for: r2v2, types: [boolean] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r2v8 */
    private String c(Context context) throws Throwable {
        DataInputStream dataInputStream;
        String utf = null;
        boolean z = false;
        if (this.z != null) {
            return this.z;
        }
        String string = Settings.System.getString(context.getContentResolver(), TapjoyConstants.TJC_ANDROID_ID);
        if (string != null && string.length() > 0 && !string.equals("null")) {
            String[] strArr = a;
            int length = strArr.length;
            int i2 = 0;
            while (true) {
                if (i2 >= length) {
                    z = true;
                    break;
                }
                if (string.equals(strArr[i2])) {
                    break;
                }
                i2++;
            }
        }
        if (z) {
            return "AND" + string;
        }
        File fileStreamPath = context.getFileStreamPath(".flurryb.");
        boolean Exists = fileStreamPath.exists();
        try {
            if (!Exists) {
                return null;
            }
            try {
                dataInputStream = new DataInputStream(new FileInputStream(fileStreamPath));
                try {
                    dataInputStream.readInt();
                    utf = dataInputStream.readUTF();
                    c.a(dataInputStream);
                    Exists = dataInputStream;
                } catch (Throwable th) {
                    th = th;
                    i.b("FlurryAgent", "Error when loading b file", th);
                    c.a(dataInputStream);
                    Exists = dataInputStream;
                }
            } catch (Throwable th2) {
                th = th2;
                dataInputStream = null;
            }
            return utf;
        } catch (Throwable th3) {
            th = th3;
        }
        c.a((Closeable) Exists);
        throw th;
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0013, code lost:
    
        r0 = com.facebook.internal.AnalyticsEvents.PARAMETER_DIALOG_OUTCOME_VALUE_UNKNOWN;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    private static java.lang.String d(android.content.Context r3) {
        /*
            android.content.pm.PackageManager r0 = r3.getPackageManager()     // Catch: java.lang.Throwable -> L1f
            java.lang.String r1 = r3.getPackageName()     // Catch: java.lang.Throwable -> L1f
            r2 = 0
            android.content.pm.PackageInfo r0 = r0.getPackageInfo(r1, r2)     // Catch: java.lang.Throwable -> L1f
            java.lang.String r1 = r0.versionName     // Catch: java.lang.Throwable -> L1f
            if (r1 == 0) goto L14
            java.lang.String r0 = r0.versionName     // Catch: java.lang.Throwable -> L1f
        L13:
            return r0
        L14:
            int r1 = r0.versionCode     // Catch: java.lang.Throwable -> L1f
            if (r1 == 0) goto L27
            int r0 = r0.versionCode     // Catch: java.lang.Throwable -> L1f
            java.lang.String r0 = java.lang.Integer.toString(r0)     // Catch: java.lang.Throwable -> L1f
            goto L13
        L1f:
            r0 = move-exception
            java.lang.String r1 = "FlurryAgent"
            java.lang.String r2 = ""
            com.fortumo.android.i.b(r1, r2, r0)
        L27:
            java.lang.String r0 = "Unknown"
            goto L13
        */
        throw new UnsupportedOperationException("Method not decompiled: com.fortumo.android.d.d(android.content.Context):java.lang.String");
    }

    private Location e(Context context) {
        if (context.checkCallingOrSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0 || context.checkCallingOrSelfPermission("android.permission.ACCESS_COARSE_LOCATION") == 0) {
            LocationManager locationManager = (LocationManager) context.getSystemService("location");
            synchronized (this) {
                if (this.y == null) {
                    this.y = locationManager;
                } else {
                    locationManager = this.y;
                }
            }
            String bestProvider = locationManager.getBestProvider(new Criteria(), true);
            if (bestProvider != null) {
                locationManager.requestLocationUpdates(bestProvider, 0L, 0.0f, this, Looper.getMainLooper());
                return locationManager.getLastKnownLocation(bestProvider);
            }
        }
        return null;
    }

    private synchronized void i() {
        if (this.y != null) {
            this.y.removeUpdates(this);
        }
    }

    @Override // android.location.LocationListener
    public final synchronized void onLocationChanged(Location location) {
        try {
            this.M = location;
            i();
        } catch (Throwable th) {
            i.b("FlurryAgent", "", th);
        }
    }

    @Override // android.location.LocationListener
    public final void onProviderDisabled(String str) {
    }

    @Override // android.location.LocationListener
    public final void onProviderEnabled(String str) {
    }

    @Override // android.location.LocationListener
    public final void onStatusChanged(String str, int i2, Bundle bundle) {
    }

    private static HttpClient a(HttpParams httpParams) {
        try {
            KeyStore keyStore = KeyStore.getInstance(KeyStore.getDefaultType());
            keyStore.load(null, null);
            j jVar = new j(keyStore);
            SchemeRegistry schemeRegistry = new SchemeRegistry();
            schemeRegistry.register(new Scheme("http", PlainSocketFactory.getSocketFactory(), 80));
            schemeRegistry.register(new Scheme("https", jVar, 443));
            return new DefaultHttpClient(new ThreadSafeClientConnManager(httpParams, schemeRegistry), httpParams);
        } catch (Exception e2) {
            return new DefaultHttpClient(httpParams);
        }
    }
}
