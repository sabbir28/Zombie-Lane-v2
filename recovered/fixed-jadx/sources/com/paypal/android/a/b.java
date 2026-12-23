package com.paypal.android.a;

import android.content.Intent;
import android.net.wifi.WifiManager;
import android.telephony.TelephonyManager;
import com.dchoc.DCiDead;
import com.dchoc.compat.Compat;
import com.dchoc.hud.HUDObject;
import com.dchoc.idead.servlets.ServletRequest;
import com.dchoc.idead.servlets.Servlets;
import com.dchoc.idead.tracking.CRMEvents;
import com.facebook.AppEventsConstants;
import com.paypal.android.MEP.MEPAddress;
import com.paypal.android.MEP.MEPAmounts;
import com.paypal.android.MEP.MEPReceiverAmounts;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.MEP.PayPalActivity;
import com.paypal.android.MEP.PayPalAdvancedPayment;
import com.paypal.android.MEP.PayPalReceiverDetails;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.math.BigDecimal;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.SocketException;
import java.nio.charset.Charset;
import java.security.InvalidKeyException;
import java.security.KeyManagementException;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.UnrecoverableKeyException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateExpiredException;
import java.security.cert.CertificateFactory;
import java.security.cert.CertificateNotYetValidException;
import java.security.cert.X509Certificate;
import java.security.interfaces.RSAPublicKey;
import java.util.ArrayList;
import java.util.Date;
import java.util.Enumeration;
import java.util.Hashtable;
import java.util.List;
import java.util.Locale;
import java.util.Vector;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import org.apache.http.Header;
import org.apache.http.HttpEntity;
import org.apache.http.HttpResponse;
import org.apache.http.HttpVersion;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.conn.params.ConnPerRouteBean;
import org.apache.http.conn.scheme.PlainSocketFactory;
import org.apache.http.conn.scheme.Scheme;
import org.apache.http.conn.scheme.SchemeRegistry;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.DefaultHttpClient;
import org.apache.http.impl.conn.tsccm.ThreadSafeClientConnManager;
import org.apache.http.params.BasicHttpParams;
import org.apache.http.params.HttpProtocolParams;
import org.bouncycastle.crypto.signers.PSSSigner;
import org.w3c.dom.Document;
import org.w3c.dom.NodeList;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
public final class b implements com.paypal.android.MEP.a.b {
    protected static com.paypal.android.c.a a = new i();
    protected static com.paypal.android.c.a b = new j();
    private static List<String> k = new ArrayList();
    private static a l = null;
    private static byte[] m = {48, -126, 3, 115, 48, -126, 2, 91, 2, 4, 77, 122, -66, 90, 48, 13, 6, 9, 42, -122, 72, -122, -9, 13, 1, 1, 5, 5, 0, 48, 126, 49, 11, 48, 9, 6, 3, 85, 4, 6, 19, 2, 85, 83, 49, 11, 48, 9, 6, 3, 85, 4, 8, 19, 2, 67, 65, 49, 17, 48, 15, 6, 3, 85, 4, 7, 19, 8, 83, 97, 110, 32, 74, 111, 115, 101, 49, 21, 48, 19, 6, 3, 85, 4, 10, 19, 12, 80, 97, 121, 80, 97, 108, 44, 32, 73, 110, 99, 46, 49, 20, 48, 18, 6, 3, 85, 4, 11, 12, 11, 115, 116, 97, 103, 101, 95, 99, 101, 114, 116, 115, 49, 34, 48, 32, 6, 3, 85, 4, 3, 12, 25, 115, 116, 97, 103, 101, 95, 109, 112, 108, 95, 101, 110, 99, 114, 121, 112, 116, 105, 111, 110, 95, 99, 101, 114, 116, 48, 30, 23, 13, 49, 49, 48, 51, 49, 50, 48, 48, 50, 57, 49, 52, 90, 23, 13, 51, 54, 48, 51, 48, 53, 48, 48, 50, 57, 49, 52, 90, 48, 126, 49, 11, 48, 9, 6, 3, 85, 4, 6, 19, 2, 85, 83, 49, 11, 48, 9, 6, 3, 85, 4, 8, 19, 2, 67, 65, 49, 17, 48, 15, 6, 3, 85, 4, 7, 19, 8, 83, 97, 110, 32, 74, 111, 115, 101, 49, 21, 48, 19, 6, 3, 85, 4, 10, 19, 12, 80, 97, 121, 80, 97, 108, 44, 32, 73, 110, 99, 46, 49, 20, 48, 18, 6, 3, 85, 4, 11, 12, 11, 115, 116, 97, 103, 101, 95, 99, 101, 114, 116, 115, 49, 34, 48, 32, 6, 3, 85, 4, 3, 12, 25, 115, 116, 97, 103, 101, 95, 109, 112, 108, 95, 101, 110, 99, 114, 121, 112, 116, 105, 111, 110, 95, 99, 101, 114, 116, 48, -126, 1, 34, 48, 13, 6, 9, 42, -122, 72, -122, -9, 13, 1, 1, 1, 5, 0, 3, -126, 1, 15, 0, 48, -126, 1, 10, 2, -126, 1, 1, 0, -103, -59, -112, -109, 34, 95, -44, 88, -8, 47, -24, 97, -96, 24, -27, -16, 96, 78, -96, 101, 96, -55, 117, -103, HUDObject.TYPE_COLLECTIBLE_HELPER, 116, 85, 25, -52, 5, 71, -21, 1, -114, -57, -50, 36, -31, 103, 39, -58, 32, 21, -82, -3, 118, 42, 1, -93, -111, 114, -11, 73, 63, 99, 97, -26, 103, 97, 49, 39, 33, -12, 31, -40, 14, -100, -99, -80, -53, -105, -48, HUDObject.TYPE_RED_COUNTER, 72, 53, 0, 89, -44, -97, -45, 39, -96, -9, 1, 73, -23, 58, 3, 126, -61, -86, 5, -64, -10, -107, -64, 50, 79, 64, 42, 114, 33, 121, 59, 121, -122, -105, 6, -70, 19, 83, -91, 48, -9, 78, 112, 91, 71, -30, -61, 3, 113, 84, -47, -9, 103, -4, 40, 20, -29, -95, -124, -125, -128, 42, -24, -37, 40, 74, -121, -45, -87, -10, -42, -63, 45, 111, -30, -3, 68, 8, -60, -22, -8, -25, -99, 12, -89, -117, 1, -95, -110, -1, -58, 12, -7, 59, -22, -61, 9, 122, -27, -52, -114, -92, 17, 59, -16, 95, -111, -124, -110, -31, -5, 116, -112, -121, -123, -11, -69, -24, 46, 117, -8, 120, -40, 101, -124, 70, 113, -79, -25, 120, -14, -49, -32, -53, -17, -4, -85, -102, 85, -85, 44, 95, 69, 92, -49, 3, -13, 14, 86, -74, 72, 93, -45, -114, 32, 43, -4, -95, -26, 118, -78, 122, -73, 25, 118, -82, -108, -66, 107, 98, -102, 91, 46, 123, 81, -113, 30, -54, 120, -44, -26, -84, -97, 2, 3, 1, 0, 1, 48, 13, 6, 9, 42, -122, 72, -122, -9, 13, 1, 1, 5, 5, 0, 3, -126, 1, 1, 0, 123, -27, -3, -116, -46, -77, 0, -88, -121, -22, -28, -105, -75, 59, -109, -128, 87, 99, 8, 92, -122, 44, -88, -116, 0, -92, 69, 89, 32, 2, -41, 9, -90, -20, 73, 5, -40, 123, 73, 33, 40, -45, -124, -45, -88, 50, 66, -102, -103, -38, 18, 5, -17, HUDObject.TYPE_RED_COUNTER, 47, 82, -28, 87, 7, -50, 108, 88, 120, 119, 105, 32, -128, -48, -30, -50, -2, -58, -69, -126, -80, 104, -101, -11, HUDObject.TYPE_INPUT_FIELD, 13, -36, 112, -36, 77, 16, 78, -76, -91, -119, -56, -32, 98, 68, -44, 86, 91, 57, 85, HUDObject.TYPE_COLLECTIBLE_HELPER, 60, 34, 7, -96, 42, 60, -101, -40, -62, -41, -109, 17, -50, -86, 58, 82, 64, -72, 73, -95, -91, -13, -57, -33, -76, 9, -15, 85, 125, -17, 83, -61, -52, 92, -30, -76, -118, 0, -101, 12, -109, 20, 74, -114, -21, -32, -15, 68, -58, -126, -102, 86, -87, 68, -34, -101, -108, 43, 70, -75, -88, 84, 101, -30, -57, -59, 90, -102, 49, 121, 34, -24, 30, -65, -59, -12, 21, 8, -115, 102, -104, -81, 7, 126, -8, -8, -124, 12, 123, 42, 54, 9, 63, 22, 11, -15, 124, 51, -76, 68, -87, -113, -127, -93, -32, 58, 30, 2, -90, -15, -83, -81, 117, -61, 24, -25, -120, 1, -109, 69, 92, 92, -8, 103, 7, -63, -107, 54, 55, 89, 50, -13, 44, 34, 87, -88, -98, 60, 103, 4, 93, -89, 0, 37, 118, -113, 59, -114, -9, 106, -92, -110, 81, 105, 109, -87, 6};
    private static byte[] n = {48, -126, 2, 106, 48, -126, 1, -45, 2, 4, 77, -90, -88, -61, 48, 13, 6, 9, 42, -122, 72, -122, -9, 13, 1, 1, 5, 5, 0, 48, 124, 49, 11, 48, 9, 6, 3, 85, 4, 6, 19, 2, 85, 83, 49, 11, 48, 9, 6, 3, 85, 4, 8, 19, 2, 67, 65, 49, 17, 48, 15, 6, 3, 85, 4, 7, 19, 8, 83, 97, 110, 32, 74, 111, 115, 101, 49, 21, 48, 19, 6, 3, 85, 4, 10, 19, 12, 80, 97, 121, 80, 97, 108, 44, 32, 73, 110, 99, 46, 49, 19, 48, 17, 6, 3, 85, 4, 11, 12, 10, 108, 105, 118, 101, 95, 99, 101, 114, 116, 115, 49, 33, 48, 31, 6, 3, 85, 4, 3, 12, 24, 108, 105, 118, 101, 95, 109, 112, 108, 95, 101, 110, 99, 114, 121, 112, 116, 105, 111, 110, 95, 99, 101, 114, 116, 48, 30, 23, 13, 49, 49, 48, 52, 49, 52, 48, 55, 53, 54, 53, 49, 90, 23, 13, 49, 51, 48, 54, 50, 50, 48, 55, 53, 54, 53, 49, 90, 48, 124, 49, 11, 48, 9, 6, 3, 85, 4, 6, 19, 2, 85, 83, 49, 11, 48, 9, 6, 3, 85, 4, 8, 19, 2, 67, 65, 49, 17, 48, 15, 6, 3, 85, 4, 7, 19, 8, 83, 97, 110, 32, 74, 111, 115, 101, 49, 21, 48, 19, 6, 3, 85, 4, 10, 19, 12, 80, 97, 121, 80, 97, 108, 44, 32, 73, 110, 99, 46, 49, 19, 48, 17, 6, 3, 85, 4, 11, 12, 10, 108, 105, 118, 101, 95, 99, 101, 114, 116, 115, 49, 33, 48, 31, 6, 3, 85, 4, 3, 12, 24, 108, 105, 118, 101, 95, 109, 112, 108, 95, 101, 110, 99, 114, 121, 112, 116, 105, 111, 110, 95, 99, 101, 114, 116, 48, -127, -97, 48, 13, 6, 9, 42, -122, 72, -122, -9, 13, 1, 1, 1, 5, 0, 3, -127, -115, 0, 48, -127, -119, 2, -127, -127, 0, -82, -128, -69, 76, -124, -63, 108, -113, -33, 17, 7, -86, -95, -7, 114, -125, -63, -125, 14, -67, 18, 68, -95, -61, 17, -55, -17, -28, -18, -28, -117, -37, -9, 59, -39, 46, 54, 1, -64, 14, -78, 6, -29, -41, 90, -20, 108, 58, -60, 22, PSSSigner.TRAILER_IMPLICIT, -125, 74, -14, 18, -123, -36, -41, 77, -106, -25, -74, -5, 112, 126, 108, 86, 44, 0, -61, 121, -21, -43, -3, 74, -125, -122, 114, 42, 109, -48, 61, 77, -52, 121, -59, 51, -108, -52, -44, 64, 41, 84, -92, -43, 97, -77, 81, -88, -111, 124, 16, -110, -85, -11, 2, -76, 103, 50, -56, -93, 1, -115, 82, 43, 74, 79, 110, -16, PSSSigner.TRAILER_IMPLICIT, 12, 23, -56, 31, -108, -113, 82, 47, 2, 3, 1, 0, 1, 48, 13, 6, 9, 42, -122, 72, -122, -9, 13, 1, 1, 5, 5, 0, 3, -127, -127, 0, 118, -105, -7, 69, -119, -75, 31, 110, 91, 10, 124, -36, -41, -111, 100, -55, -103, -71, 118, -18, -31, 55, -84, -22, 10, -15, 114, 39, -118, -4, 33, -72, -112, 5, 106, 100, -127, 58, 71, 26, -2, 86, -111, 31, -15, 89, 23, 91, 66, 65, 52, 89, 115, -103, -4, -94, HUDObject.TYPE_COLLECTIBLE_HELPER, 90, -15, 8, 41, 61, HUDObject.TYPE_COLLECTIBLE_HELPER, 42, -111, 25, -94, HUDObject.TYPE_COLLECTIBLE_HELPER, 23, 70, -48, 59, -37, -32, 102, 111, 33, 33, -34, -106, -60, 121, -127, -115, -79, -29, -9, 82, -97, -11, -51, 15, -125, -20, 30, -11, 75, -20, -19, 97, 105, 56, -9, -118, 34, 4, 67, -49, -42, 83, 96, -14, -59, 39, -9, -100, PSSSigner.TRAILER_IMPLICIT, -13, -76, 41, 11, -59, -34, -79, 8, -40, -94, -75};
    private static byte[] o = {48, -126, 2, 120, 48, -126, 1, -31, 2, 4, 77, -90, -94, 69, 48, 13, 6, 9, 42, -122, 72, -122, -9, 13, 1, 1, 5, 5, 0, 48, -127, -126, 49, 11, 48, 9, 6, 3, 85, 4, 6, 19, 2, 85, 83, 49, 11, 48, 9, 6, 3, 85, 4, 8, 19, 2, 67, 65, 49, 17, 48, 15, 6, 3, 85, 4, 7, 19, 8, 83, 97, 110, 32, 74, 111, 115, 101, 49, 21, 48, 19, 6, 3, 85, 4, 10, 19, 12, 80, 97, 121, 80, 97, 108, 44, 32, 73, 110, 99, 46, 49, 22, 48, 20, 6, 3, 85, 4, 11, 12, 13, 115, 97, 110, 100, 98, 111, 120, 95, 99, 101, 114, 116, 115, 49, 36, 48, 34, 6, 3, 85, 4, 3, 12, HUDObject.TYPE_INPUT_FIELD, 115, 97, 110, 100, 98, 111, 120, 95, 109, 112, 108, 95, 101, 110, 99, 114, 121, 112, 116, 105, 111, 110, 95, 99, 101, 114, 116, 48, 30, 23, 13, 49, 49, 48, 52, 49, 52, 48, 55, 50, 57, 48, 57, 90, 23, 13, 51, 54, 48, 52, 48, 55, 48, 55, 50, 57, 48, 57, 90, 48, -127, -126, 49, 11, 48, 9, 6, 3, 85, 4, 6, 19, 2, 85, 83, 49, 11, 48, 9, 6, 3, 85, 4, 8, 19, 2, 67, 65, 49, 17, 48, 15, 6, 3, 85, 4, 7, 19, 8, 83, 97, 110, 32, 74, 111, 115, 101, 49, 21, 48, 19, 6, 3, 85, 4, 10, 19, 12, 80, 97, 121, 80, 97, 108, 44, 32, 73, 110, 99, 46, 49, 22, 48, 20, 6, 3, 85, 4, 11, 12, 13, 115, 97, 110, 100, 98, 111, 120, 95, 99, 101, 114, 116, 115, 49, 36, 48, 34, 6, 3, 85, 4, 3, 12, HUDObject.TYPE_INPUT_FIELD, 115, 97, 110, 100, 98, 111, 120, 95, 109, 112, 108, 95, 101, 110, 99, 114, 121, 112, 116, 105, 111, 110, 95, 99, 101, 114, 116, 48, -127, -97, 48, 13, 6, 9, 42, -122, 72, -122, -9, 13, 1, 1, 1, 5, 0, 3, -127, -115, 0, 48, -127, -119, 2, -127, -127, 0, -122, 60, -17, -98, 126, 97, -124, -43, 10, -104, 124, 117, -41, -15, -106, 43, -52, -80, -89, -13, -9, 71, -122, HUDObject.TYPE_RED_COUNTER, 97, 30, -128, 25, 33, 59, -66, 11, 75, -79, 91, -67, 124, -16, -54, 22, 71, 83, -89, 5, -104, 96, -82, 124, -55, -64, 118, 120, -122, 116, -99, 106, -29, -85, -54, 16, 34, -22, -82, -30, -11, 62, 39, 123, 18, -40, 6, -106, HUDObject.TYPE_COLLECTIBLE_HELPER, -25, 47, 55, HUDObject.TYPE_RED_COUNTER, HUDObject.TYPE_RED_COUNTER, 52, 13, 63, -2, 76, 94, 74, 55, -97, -19, HUDObject.TYPE_INPUT_FIELD, -83, 93, 57, 64, -63, -57, -56, -57, -88, 19, 52, -124, -52, 37, -28, -82, -58, 100, 121, 79, 22, 15, 78, -33, -1, -30, 50, -5, -32, 122, -6, -116, -116, 84, -105, 42, 86, -30, 99, 2, 3, 1, 0, 1, 48, 13, 6, 9, 42, -122, 72, -122, -9, 13, 1, 1, 5, 5, 0, 3, -127, -127, 0, 46, HUDObject.TYPE_COLLECTIBLE_HELPER, 11, -21, -95, -37, -60, 16, 5, 46, 112, -28, -72, 2, 44, -41, 38, 93, -73, 15, 112, -42, -15, -15, -80, -120, 55, -35, -36, 7, 111, -74, -52, -81, 60, -125, 69, 117, -103, 79, 113, 25, 36, 44, HUDObject.TYPE_COLLECTIBLE_HELPER, 97, 97, -66, -8, 94, -85, HUDObject.TYPE_RED_COUNTER, 96, -106, 24, 64, -1, -55, -112, -52, -57, 35, -36, 122, -21, 122, 37, 54, PSSSigner.TRAILER_IMPLICIT, -48, 36, 11, 11, 91, 58, -100, 126, HUDObject.TYPE_RED_COUNTER, -109, 19, 95, 49, -46, 25, 77, -110, 80, 122, -22, -41, -98, 60, -118, 30, -111, 62, -89, 9, -20, -104, -100, -120, 69, -110, -4, 18, 110, -50, 83, -17, 115, -76, 111, 95, -106, -5, 8, -93, -31, 13, 54, -122, -97, -41, 9, -63, 96, 32};
    private static String[] p = {"1", "27", "30", "31", "32", "33", "34", "36", "39", "41", "43", "44", "45", "46", "47", "48", "49", "52", "54", "55", "56", "58", "60", "61", "64", "65", "66", "81", "82", "86", DCiDead.APPID, "91", "351", "352", "353", "354", "356", "357", "358", "370", "371", "372", "377", "386", "420", "421", "506", "593", "598", "852", "886", "972"};
    private static String q = "";
    private HttpPost c;
    private Hashtable<String, Object> h;
    private DefaultHttpClient d = null;
    private int e = -1;
    private int f = -1;
    private int g = -1;
    private boolean i = false;
    private final Thread j = new k(this);

    private static class a extends Thread {
        private boolean a = false;

        public a() {
            start();
        }

        /* JADX WARN: Bottom block not found for handler: all -> 0x0069 */
        @Override // java.lang.Thread, java.lang.Runnable
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final void run() {
            /*
                r4 = this;
            L0:
                r0 = 0
                java.util.List r1 = com.paypal.android.a.b.o()
                monitor-enter(r1)
                java.util.List r2 = com.paypal.android.a.b.o()     // Catch: java.lang.Throwable -> L69
                int r2 = r2.size()     // Catch: java.lang.Throwable -> L69
                if (r2 != 0) goto L5d
                java.util.List r2 = com.paypal.android.a.b.o()     // Catch: java.lang.Throwable -> L69 java.lang.InterruptedException -> L8b
                r2.wait()     // Catch: java.lang.Throwable -> L69 java.lang.InterruptedException -> L8b
            L17:
                monitor-exit(r1)     // Catch: java.lang.Throwable -> L69
                if (r0 == 0) goto L0
                org.apache.http.client.methods.HttpGet r1 = new org.apache.http.client.methods.HttpGet
                r1.<init>(r0)
                org.apache.http.impl.client.DefaultHttpClient r2 = com.paypal.android.a.b.h()
                r2.execute(r1)     // Catch: org.apache.http.client.ClientProtocolException -> L3f java.io.IOException -> L6c
                java.lang.String r1 = "NetworkHandler"
                java.lang.StringBuilder r2 = new java.lang.StringBuilder     // Catch: org.apache.http.client.ClientProtocolException -> L3f java.io.IOException -> L6c
                r2.<init>()     // Catch: org.apache.http.client.ClientProtocolException -> L3f java.io.IOException -> L6c
                java.lang.String r3 = "TrackingPostThread (), posted tracking "
                java.lang.StringBuilder r2 = r2.append(r3)     // Catch: org.apache.http.client.ClientProtocolException -> L3f java.io.IOException -> L6c
                java.lang.StringBuilder r0 = r2.append(r0)     // Catch: org.apache.http.client.ClientProtocolException -> L3f java.io.IOException -> L6c
                java.lang.String r0 = r0.toString()     // Catch: org.apache.http.client.ClientProtocolException -> L3f java.io.IOException -> L6c
                com.paypal.android.MEP.PayPal.logd(r1, r0)     // Catch: org.apache.http.client.ClientProtocolException -> L3f java.io.IOException -> L6c
                goto L0
            L3f:
                r0 = move-exception
                java.lang.String r1 = "NetworkHandler"
                java.lang.StringBuilder r2 = new java.lang.StringBuilder
                r2.<init>()
                java.lang.String r3 = "TrackingPostThread (), exception "
                java.lang.StringBuilder r2 = r2.append(r3)
                java.lang.String r0 = r0.getMessage()
                java.lang.StringBuilder r0 = r2.append(r0)
                java.lang.String r0 = r0.toString()
                com.paypal.android.MEP.PayPal.loge(r1, r0)
                goto L0
            L5d:
                java.util.List r0 = com.paypal.android.a.b.o()     // Catch: java.lang.Throwable -> L69
                r2 = 0
                java.lang.Object r0 = r0.remove(r2)     // Catch: java.lang.Throwable -> L69
                java.lang.String r0 = (java.lang.String) r0     // Catch: java.lang.Throwable -> L69
                goto L17
            L69:
                r0 = move-exception
                monitor-exit(r1)     // Catch: java.lang.Throwable -> L69
                throw r0
            L6c:
                r0 = move-exception
                java.lang.String r1 = "NetworkHandler"
                java.lang.StringBuilder r2 = new java.lang.StringBuilder
                r2.<init>()
                java.lang.String r3 = "TrackingPostThread (), exception "
                java.lang.StringBuilder r2 = r2.append(r3)
                java.lang.String r0 = r0.getMessage()
                java.lang.StringBuilder r0 = r2.append(r0)
                java.lang.String r0 = r0.toString()
                com.paypal.android.MEP.PayPal.loge(r1, r0)
                goto L0
            L8b:
                r2 = move-exception
                goto L17
            */
            throw new UnsupportedOperationException("Method not decompiled: com.paypal.android.a.b.a.run():void");
        }
    }

    private static String A() {
        try {
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            while (networkInterfaces.hasMoreElements()) {
                Enumeration<InetAddress> inetAddresses = networkInterfaces.nextElement().getInetAddresses();
                while (inetAddresses.hasMoreElements()) {
                    InetAddress inetAddressNextElement = inetAddresses.nextElement();
                    if (!inetAddressNextElement.isLoopbackAddress()) {
                        return inetAddressNextElement.getHostAddress().toString();
                    }
                }
            }
        } catch (SocketException e) {
            PayPal.loge(CRMEvents.EXCEPTION, e.toString());
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean B() throws Throwable {
        String strA = m.a();
        String str = b() + q() + "/DeviceInterrogation";
        PayPal.logd("MPL", "start makeDeviceInterrogationRequest Post");
        String strA2 = a(strA, str, true);
        PayPal.logd("MPL", "end makeDeviceInterrogationRequest Post");
        PayPal payPal = PayPal.getInstance();
        try {
            Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(strA2.getBytes("UTF-8")));
            if (a(document, strA2)) {
                a("makeDeviceInterrogationRequest", str, strA, strA2);
                try {
                    m.a(document, this.h);
                } catch (Throwable th) {
                    PayPal.loge("NetworkHandler", "makeDeviceInterrogationRequest caught exception " + th.getMessage());
                }
                payPal.resetAccount();
                return false;
            }
            if (m.a(document, this.h)) {
                return true;
            }
            payPal.resetAccount();
            this.f = -1;
            PayPal.loge("NetworkHandler", "makeDeviceInterrogationRequest something failed");
            return false;
        } catch (UnsupportedEncodingException e) {
            a("makeDeviceInterrogationRequest", str, strA, "exception " + e.getMessage());
            payPal.resetAccount();
            return false;
        } catch (IOException e2) {
            a("makeDeviceInterrogationRequest", str, strA, "exception " + e2.getMessage());
            payPal.resetAccount();
            return false;
        } catch (NullPointerException e3) {
            a("makeDeviceInterrogationRequest", str, strA, "exception " + e3.getMessage());
            payPal.resetAccount();
            return false;
        } catch (ParserConfigurationException e4) {
            a("makeDeviceInterrogationRequest", str, strA, "exception " + e4.getMessage());
            payPal.resetAccount();
            return false;
        } catch (SAXException e5) {
            a("makeDeviceInterrogationRequest", str, strA, "exception " + e5.getMessage());
            payPal.resetAccount();
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean C() throws Throwable {
        try {
            String strA = m.a(this.h, j((String) this.h.get("NewPin")));
            String str = b() + q() + "/DeviceCreatePin";
            String strA2 = a(strA, str, true);
            Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(strA2.getBytes("UTF-8")));
            if (!a(document, strA2)) {
                m.b(document);
                return true;
            }
            a("createPIN", str, strA, strA2);
            this.f = -1;
            return false;
        } catch (f e) {
            PayPal.loge("NetworkHandler", "createPIN caught BadXMLException " + e.getMessage());
        } catch (n e2) {
            PayPal.loge("NetworkHandler", "createPIN caught BadPhoneNumberException " + e2.getMessage());
        } catch (UnsupportedEncodingException e3) {
            PayPal.loge("NetworkHandler", "Exception " + e3.getMessage());
        } catch (IOException e4) {
            PayPal.loge("NetworkHandler", "Exception " + e4.getMessage());
        } catch (CertificateExpiredException e5) {
            PayPal.loge("NetworkHandler", "Exception " + e5.getMessage());
        } catch (CertificateNotYetValidException e6) {
            PayPal.loge("NetworkHandler", "Exception " + e6.getMessage());
        } catch (ParserConfigurationException e7) {
            PayPal.loge("NetworkHandler", "Exception " + e7.getMessage());
        } catch (SAXException e8) {
            PayPal.loge("NetworkHandler", "Exception " + e8.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean D() throws Throwable {
        String strA = a(m.c(), b() + q() + "/RemoveDeviceAuthorization", true);
        if (!k(strA)) {
            if (m.f(strA, this.h)) {
                return true;
            }
            this.f = -1;
            return false;
        }
        try {
            m.f(strA, this.h);
            return false;
        } catch (Throwable th) {
            PayPal.loge("NetworkHandler", "readRemoveDeviceAuthorization caught exception " + th.getMessage());
            return false;
        }
    }

    static /* synthetic */ int a(b bVar, int i) {
        bVar.g = -1;
        return -1;
    }

    private String a(String str, String str2, boolean z) throws Throwable {
        InputStream content;
        DataInputStream dataInputStream;
        int iAvailable;
        String str3;
        boolean z2 = false;
        try {
            try {
                if (this.d == null) {
                    this.d = h();
                }
                this.c = new HttpPost(str2);
                StringEntity stringEntity = new StringEntity(str, Charset.forName("UTF-8").name());
                if (z) {
                    this.c.setHeader("CLIENT-AUTH", "No cert");
                    this.c.setHeader("X-PAYPAL-MESSAGE-PROTOCOL", "SOAP11");
                    this.c.setHeader("X-PAYPAL-APPLICATION-ID", PayPalActivity._paypal.getAppID());
                    this.c.setHeader("X-PAYPAL-REQUEST-SOURCE", PayPal.getVersionWithoutBuild());
                    this.c.setHeader("X-PAYPAL-REQUEST-DATA-FORMAT", "XML");
                    this.c.setHeader("X-PAYPAL-RESPONSE-DATA-FORMAT", "XML");
                    this.c.setHeader("X-PAYPAL-RESPONSE-DATA-FORMAT", "XML");
                    this.c.setHeader("X-PAYPAL-RESPONSE-DATA-FORMAT", "XML");
                    this.c.setHeader("X-PAYPAL-RESPONSE-DATA-FORMAT", "XML");
                    this.c.setHeader("x-paypal-service-version", "1.0.0");
                    this.c.setHeader("x-paypal-element-ordering-preserve", Servlets.PARAMETER_FALSE);
                    this.c.setEntity(stringEntity);
                } else {
                    if (!str2.contains(p())) {
                        this.c = null;
                        this.d = null;
                        return "ErrorId=-1";
                    }
                    if (PayPal.getInstance().getServer() == 3) {
                        this.c.setHeader("CLIENT-AUTH", "No cert");
                    } else {
                        this.c.setHeader("X-PAYPAL-SECURITY-PASSWORD", "MPL");
                        this.c.setHeader("X-PAYPAL-SECURITY-USERID", "MPL");
                        this.c.setHeader("X-PAYPAL-SECURITY-SIGNATURE", "MPL");
                    }
                    this.c.setHeader("X-PAYPAL-MESSAGE-PROTOCOL", "SOAP11");
                    this.c.setHeader("X-PAYPAL-DEVICE-IPADDRESS", A());
                    this.c.setHeader("X-PAYPAL-APPLICATION-ID", PayPalActivity._paypal.getAppID());
                    this.c.setHeader("X-PAYPAL-DEVICE-AUTH-TOKEN", q);
                    this.c.setHeader("X-PAYPAL-REQUEST-SOURCE", PayPal.getVersionWithoutBuild());
                    this.c.setHeader("X-PAYPAL-REQUEST-DATA-FORMAT", "XML");
                    this.c.setHeader("X-PAYPAL-RESPONSE-DATA-FORMAT", "XML");
                    this.c.setHeader("x-paypal-service-version", "1.0.0");
                    this.c.setHeader("x-paypal-element-ordering-preserve", Servlets.PARAMETER_FALSE);
                    this.c.setEntity(stringEntity);
                }
                PayPal.logd("NetworkHandler", "postXML do execute");
                HttpResponse httpResponseExecute = this.d.execute(this.c);
                HttpEntity entity = httpResponseExecute.getEntity();
                Header[] allHeaders = httpResponseExecute.getAllHeaders();
                if (allHeaders != null) {
                    iAvailable = 0;
                    for (Header header : allHeaders) {
                        if (header.getName().compareTo("Content-Length") == 0) {
                            iAvailable = Integer.parseInt(header.getValue());
                        }
                    }
                } else {
                    iAvailable = 0;
                }
                PayPal.logd("NetworkHandler", "postXML setup to read reponse");
                content = entity.getContent();
                try {
                    dataInputStream = new DataInputStream(content);
                    try {
                        if (content.available() > iAvailable) {
                            iAvailable = content.available();
                        }
                        if (dataInputStream.available() > iAvailable) {
                            iAvailable = dataInputStream.available();
                        }
                        PayPal.logd("NetworkHandler", "postXML do read response");
                        if (iAvailable != 0) {
                            byte[] bArr = new byte[iAvailable];
                            dataInputStream.readFully(bArr);
                            str3 = new String(bArr, "UTF-8");
                        } else {
                            str3 = new String(a(dataInputStream), "UTF-8");
                        }
                        if (entity != null) {
                            entity.consumeContent();
                        }
                        dataInputStream.close();
                        content.close();
                        this.c = null;
                        this.d = null;
                        try {
                            dataInputStream.close();
                        } catch (Exception e) {
                        }
                        if (content != null) {
                            try {
                                content.close();
                            } catch (Exception e2) {
                                PayPal.loge("NetworkHandler", "postXML caught exception closing streams" + e2.getMessage());
                            }
                        }
                        this.c = null;
                        this.d = null;
                        return str3;
                    } catch (Throwable th) {
                        th = th;
                        PayPal.loge("NetworkHandler", "postXML caught exception doing I/O, " + th.getMessage());
                        if (dataInputStream != null) {
                            try {
                                dataInputStream.close();
                            } catch (Exception e3) {
                            }
                        }
                        if (content != null) {
                            try {
                                content.close();
                            } catch (Exception e4) {
                                PayPal.loge("NetworkHandler", "postXML caught exception closing streams" + e4.getMessage());
                            }
                        }
                        this.c = null;
                        this.d = null;
                        this.f = 0;
                        return null;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    if (z2 != 0) {
                        try {
                            z2.close();
                        } catch (Exception e5) {
                        }
                    }
                    if (content != null) {
                        try {
                            content.close();
                        } catch (Exception e6) {
                            PayPal.loge("NetworkHandler", "postXML caught exception closing streams" + e6.getMessage());
                        }
                    }
                    this.c = null;
                    this.d = null;
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Throwable th4) {
            th = th4;
            content = null;
        }
    }

    static /* synthetic */ void a(b bVar, int i, com.paypal.android.c.a aVar) {
        String strF = bVar.f();
        aVar.b(i, strF);
        PayPal.logd("MPL", "end " + i + " fail, " + strF);
    }

    static /* synthetic */ void a(b bVar, String str, com.paypal.android.MEP.a.b bVar2) {
        String strF = bVar.f();
        bVar2.d(strF);
        PayPal.logd("MPL", "end " + str + " fail, " + strF);
    }

    private static void a(String str, String str2, String str3, String str4) {
        PayPal.logd("NetworkHandler", str + " error endpoint - " + str2);
        PayPal.logd("NetworkHandler", str + " error request - " + str3);
        if (str4 != null) {
            PayPal.logd("NetworkHandler", str + " error reply - " + str4);
        }
    }

    public static final boolean a() {
        try {
            return ((String) PayPalActivity._networkHandler.h.get("payButtonEnable")).compareToIgnoreCase("true") == 0;
        } catch (Exception e) {
        }
    }

    static /* synthetic */ boolean a(b bVar, String str, String str2) throws f, CertificateNotYetValidException, CertificateExpiredException, n {
        if (!x()) {
            return false;
        }
        q = "";
        PayPal payPal = PayPal.getInstance();
        StringBuilder sb = new StringBuilder();
        if (str.indexOf("@") > 0) {
            m.a(sb, "authorizationType", "Email");
            m.a(sb, "email", b(str));
            m.a(sb, "password", j(str2));
        } else {
            m.a(sb, "authorizationType", "Phone");
            sb.append("<phone>");
            m.a(sb, "countryCode", payPal.getAccountCountryDialingCode());
            m.a(sb, "phoneNumber", e(str));
            sb.append("</phone>");
            m.a(sb, "password", j(str2));
        }
        m.a(sb, "authorizeDevice", payPal.getIsRememberMe());
        String str3 = b() + r() + "/DeviceAuthenticateUser";
        String strC = m.c(sb.toString());
        return bVar.a(str3, strC, bVar.a(strC, str3, true));
    }

    private boolean a(String str, String str2, String str3) throws f {
        PayPal.getInstance();
        try {
            Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str3.getBytes("UTF-8")));
            if (a(document, str3)) {
                a("createQuickPayment", str, str2, str3);
                return false;
            }
            NodeList elementsByTagName = document.getElementsByTagName("pinEstablished");
            if (elementsByTagName.getLength() != 1) {
                throw new f("Not exactly one pinEstablished tag");
            }
            PayPal.getInstance().setPINCreated(Boolean.parseBoolean(elementsByTagName.item(0).getChildNodes().item(0).getNodeValue()));
            NodeList elementsByTagName2 = document.getElementsByTagName("sessionToken");
            if (elementsByTagName2.getLength() != 1) {
                throw new f("Not exactly one sessionToken tag");
            }
            q = elementsByTagName2.item(0).getChildNodes().item(0).getNodeValue();
            NodeList elementsByTagName3 = document.getElementsByTagName("deviceAuthorized");
            if (elementsByTagName3.getLength() != 1) {
                throw new f("Not exactly one deviceAuthorized tag");
            }
            this.h.put("AuthorizedDevice", elementsByTagName3.item(0).getChildNodes().item(0).getNodeValue());
            m.a(document);
            return q.length() > 0;
        } catch (UnsupportedEncodingException e) {
            a("parseDeviceAuthenticateUser", str, str2, "Exception " + e.getMessage());
            return false;
        } catch (IOException e2) {
            a("parseDeviceAuthenticateUser", str, str2, "Exception " + e2.getMessage());
            return false;
        } catch (NullPointerException e3) {
            if (str3 == null) {
                a("parseDeviceAuthenticateUser", str, str2, "null response from server");
                return false;
            }
            a("parseDeviceAuthenticateUser", str, str2, "Exception " + e3.getMessage());
            return false;
        } catch (ParserConfigurationException e4) {
            a("parseDeviceAuthenticateUser", str, str2, "Exception " + e4.getMessage());
            return false;
        } catch (SAXException e5) {
            a("parseDeviceAuthenticateUser", str, str2, "Exception " + e5.getMessage());
            return false;
        }
    }

    private boolean a(Document document, String str) {
        Intent intentPutExtra;
        String strA;
        String[] strArrA;
        this.f = -1;
        if (str == null || str.length() <= 0) {
            this.f = 408;
            return true;
        }
        int iC = m.c(document);
        if (str == null) {
            this.f = 408;
            return true;
        }
        if (str.contains("ErrorId=")) {
            this.f = Integer.parseInt(str.substring(str.indexOf("ErrorId=") + "ErrorId=".length()));
        } else if (iC != 200) {
            this.f = iC;
        } else if (str.contains("<SOAP-ENV:Body") && !str.contains("</SOAP-ENV:Body")) {
            this.f = 0;
            return true;
        }
        if (this.f == -1) {
            return false;
        }
        String str2 = "" + this.f;
        String strA2 = h.a("ANDROID_" + this.f);
        if (g("" + this.f) && (strArrA = m.a(str)) != null) {
            String str3 = strA2;
            for (int i = 0; i < strArrA.length; i++) {
                str3 = str3 + " " + strArrA[i] + (i + 1 == strArrA.length ? "." : Servlets.VALUE_SEPARATOR);
            }
            strA2 = str3;
        }
        if (i(str2)) {
            Intent intentPutExtra2 = new Intent(PayPalActivity.FATAL_ERROR).putExtra("FATAL_ERROR_ID", str2);
            if (str2.equals("569060")) {
                strA = h.a("ANDROID_no_personal_payments");
            } else if (str2.equals("500000")) {
                strA = h.a("ANDROID_10001");
            } else if (str2.equals("580001")) {
                try {
                    if (document.getElementsByTagName("parameter").item(0).getChildNodes().item(0).getNodeValue().length() == 3) {
                        strA2 = h.a("ANDROID_580001_4");
                    }
                    strA = strA2;
                } catch (Throwable th) {
                    strA = strA2;
                }
            } else if (str2.equals("520009")) {
                try {
                    if (document.getElementsByTagName("parameter").item(0).getChildNodes().item(0).getNodeValue().length() > 0) {
                        strA2 = h.a("ANDROID_520009_2");
                    }
                    strA = strA2;
                } catch (Throwable th2) {
                    strA = strA2;
                }
            } else {
                strA = strA2;
            }
            if (this.e != 11 && PayPalActivity.getInstance() != null) {
                PayPalActivity.getInstance().paymentFailed((String) PayPalActivity._networkHandler.c("CorrelationId"), (String) PayPalActivity._networkHandler.c("PayKey"), str2, strA, false, true);
            }
            intentPutExtra = intentPutExtra2.putExtra("FATAL_ERROR_MESSAGE", strA);
        } else if (!h(str2) || this.e == 11) {
            intentPutExtra = (h(str2) && this.e == 11) ? new Intent(PayPalActivity.FATAL_ERROR).putExtra("FATAL_ERROR_ID", str2).putExtra("FATAL_ERROR_MESSAGE", h.a("ANDROID_pin_creation_timeout")).putExtra("ERROR_TIMEOUT", strA2) : new Intent(PayPalActivity.CREATE_PAYMENT_FAIL);
        } else {
            intentPutExtra = new Intent(PayPalActivity.LOGIN_FAIL).putExtra("FATAL_ERROR_ID", str2).putExtra("ERROR_TIMEOUT", strA2);
        }
        try {
            PayPalActivity.getInstance().sendBroadcast(intentPutExtra);
            return true;
        } catch (Exception e) {
            return true;
        }
    }

    private static byte[] a(InputStream inputStream) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        int i = 0;
        byte[] byteArray = null;
        while (true) {
            try {
                int i2 = inputStream.read();
                if (i2 == -1) {
                    break;
                }
                if (byteArray == null) {
                    byteArray = new byte[1024];
                }
                if (i == 1024) {
                    byteArrayOutputStream.write(byteArray);
                    try {
                        byteArray = new byte[1024];
                        i = 0;
                    } catch (IOException e) {
                        return null;
                    }
                }
                byteArray[i] = (byte) i2;
                i++;
                return null;
            } catch (IOException e2) {
                return byteArray;
            }
        }
        if (i != 0) {
            for (int i3 = 0; i3 < i; i3++) {
                byteArrayOutputStream.write(byteArray[i3]);
            }
        }
        byte[] bArr = new byte[byteArrayOutputStream.size()];
        byteArray = byteArrayOutputStream.toByteArray();
        byteArrayOutputStream.close();
        return byteArray;
    }

    static /* synthetic */ int b(b bVar, int i) {
        bVar.e = -1;
        return -1;
    }

    public static String b() {
        switch (PayPal.getInstance().getServer()) {
            case 0:
                return "https://mobileclient.sandbox.paypal.com/";
            case 1:
            default:
                return "https://mobileclient.paypal.com/";
            case 2:
                return "";
            case 3:
                return "https://www.stage2mb101.paypal.com:10521/";
        }
    }

    public static String b(String str) {
        return str != null ? str.replace(ServletRequest.PARAMS_SEPARATOR, "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'", "&apos;") : str;
    }

    public static void c() {
        if (l == null) {
            l = new a();
        }
        if (PayPalActivity._networkHandler == null) {
            PayPalActivity._networkHandler = new b();
        }
        if (PayPalActivity._networkHandler.h == null) {
            PayPalActivity._networkHandler.h = new Hashtable<>();
        }
        if (PayPal.getInstance().getServer() == 2) {
            PayPalActivity._networkHandler.h.put("payButtonEnable", "true");
            PayPal.getInstance().setLibraryInitialized(true);
        } else {
            if (!PayPalActivity._networkHandler.j.isAlive()) {
                PayPalActivity._networkHandler.j.start();
            }
            PayPalActivity._networkHandler.a(8);
        }
    }

    public static void d() {
        if (PayPalActivity._networkHandler == null) {
            return;
        }
        b bVar = PayPalActivity._networkHandler;
        bVar.i = true;
        while (bVar.j.isAlive()) {
            PayPal.logd("NetworkHandler", "waiting for thread to stop");
            try {
                Thread.sleep(100L);
            } catch (InterruptedException e) {
                PayPal.logd("NetworkHandler", "waiting for thread to stop");
            }
        }
        PayPal.logd("NetworkHandler", "thread has stopped");
        PayPalActivity._networkHandler = null;
    }

    public static b e() {
        return PayPalActivity._networkHandler;
    }

    public static String e(String str) {
        if (str == null || str.length() == 0) {
            return "";
        }
        if (!str.startsWith("+")) {
            return str;
        }
        String strSubstring = str.substring(1);
        for (String str2 : p) {
            if (strSubstring.startsWith(str2)) {
                return strSubstring.substring(str2.length());
            }
        }
        return strSubstring;
    }

    static /* synthetic */ boolean e(b bVar) throws f {
        if (!x()) {
            return false;
        }
        q = "";
        StringBuilder sb = new StringBuilder();
        m.a(sb, "authorizationType", "Device");
        m.a(sb, "authorizeDevice", "true");
        String str = b() + r() + "/DeviceAuthenticateUser";
        String strC = m.c(sb.toString());
        return bVar.a(str, strC, bVar.a(strC, str, true));
    }

    public static String f(String str) {
        if (str != null && str.length() > 0 && str.charAt(0) == '+') {
            String strSubstring = str.substring(1);
            for (String str2 : p) {
                if (strSubstring.startsWith(str2)) {
                    return str2;
                }
            }
        }
        return m();
    }

    private static boolean g(String str) {
        for (String str2 : new String[]{"560027", "580022", "580023"}) {
            if (str2.equals(str)) {
                return true;
            }
        }
        return false;
    }

    static /* synthetic */ String h(b bVar) throws Throwable {
        String strA = m.a(bVar.h);
        String str = p() + "ExecutePayment/";
        String strA2 = bVar.a(strA, str, false);
        if (bVar.k(strA2)) {
            a("sendPayment", str, strA, strA2);
            return null;
        }
        String strB = m.b(strA2);
        return strB == null ? "-1" : strB;
    }

    public static final DefaultHttpClient h() {
        if (PayPal.getInstance().getServer() != 3) {
            return new DefaultHttpClient();
        }
        SchemeRegistry schemeRegistry = new SchemeRegistry();
        schemeRegistry.register(new Scheme("http", PlainSocketFactory.getSocketFactory(), 80));
        try {
            schemeRegistry.register(new Scheme("https", new c(), 443));
        } catch (KeyManagementException e) {
            e.printStackTrace();
        } catch (KeyStoreException e2) {
            e2.printStackTrace();
        } catch (NoSuchAlgorithmException e3) {
            e3.printStackTrace();
        } catch (UnrecoverableKeyException e4) {
            e4.printStackTrace();
        }
        BasicHttpParams basicHttpParams = new BasicHttpParams();
        basicHttpParams.setParameter("http.conn-manager.max-total", 30);
        basicHttpParams.setParameter("http.conn-manager.max-per-route", new ConnPerRouteBean(30));
        basicHttpParams.setParameter("http.protocol.expect-continue", false);
        HttpProtocolParams.setVersion(basicHttpParams, HttpVersion.HTTP_1_1);
        return new DefaultHttpClient(new ThreadSafeClientConnManager(basicHttpParams, schemeRegistry), basicHttpParams);
    }

    private static boolean h(String str) {
        for (String str2 : new String[]{"10818", "10897", "10898", "10899", "520003"}) {
            if (str2.equals(str)) {
                return true;
            }
        }
        return false;
    }

    private static boolean i(String str) {
        for (String str2 : new String[]{"10001", "10004", "10800", "10801", "10802", "10804", "10805", "10806", "10808", "10809", "10810", "10811", "10812", "10813", "10815", "10819", "10820", "10821", "10822", "10823", "10824", "10825", "10849", "10850", "10858", "10859", "10860", "10861", "10862", "10863", "10864", "10867", "99999", "520002", "520009", "539041", "540031", "550001", "550006", "559044", "560027", "569000", "569042", "569056", "569060", "579007", "579017", "579033", "579040", "579045", "579047", "579048", "580001", "580022", "580023", "580028", "580030", "580031", "580032", "580033", "580034", "589009", "589019", "500000"}) {
            if (str2.equals(str)) {
                return true;
            }
        }
        return false;
    }

    private static String j(String str) throws CertificateNotYetValidException, CertificateExpiredException {
        ByteArrayInputStream byteArrayInputStream;
        try {
            switch (PayPal.getInstance().getServer()) {
                case 0:
                    byteArrayInputStream = new ByteArrayInputStream(o);
                    break;
                case 1:
                case 2:
                default:
                    byteArrayInputStream = new ByteArrayInputStream(n);
                    break;
                case 3:
                    byteArrayInputStream = new ByteArrayInputStream(m);
                    break;
            }
            X509Certificate x509Certificate = (X509Certificate) CertificateFactory.getInstance("X.509").generateCertificate(byteArrayInputStream);
            byteArrayInputStream.close();
            x509Certificate.checkValidity(new Date());
            RSAPublicKey rSAPublicKey = (RSAPublicKey) x509Certificate.getPublicKey();
            Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");
            cipher.init(1, rSAPublicKey);
            return b(com.paypal.android.a.a.a(cipher.doFinal(str.getBytes()), 8));
        } catch (FileNotFoundException e) {
            PayPal.loge("NetworkHandler", "encryptPassword faulted " + e.getMessage());
            return "";
        } catch (IOException e2) {
            PayPal.loge("NetworkHandler", "encryptPassword faulted " + e2.getMessage());
            return "";
        } catch (InvalidKeyException e3) {
            PayPal.loge("NetworkHandler", "encryptPassword faulted " + e3.getMessage());
            return "";
        } catch (NoSuchAlgorithmException e4) {
            PayPal.loge("NetworkHandler", "encryptPassword faulted " + e4.getMessage());
            return "";
        } catch (CertificateException e5) {
            PayPal.loge("NetworkHandler", "encryptPassword faulted " + e5.getMessage());
            return "";
        } catch (BadPaddingException e6) {
            PayPal.loge("NetworkHandler", "encryptPassword faulted " + e6.getMessage());
            return "";
        } catch (IllegalBlockSizeException e7) {
            PayPal.loge("NetworkHandler", "encryptPassword faulted " + e7.getMessage());
            return "";
        } catch (NoSuchPaddingException e8) {
            PayPal.loge("NetworkHandler", "encryptPassword faulted " + e8.getMessage());
            return "";
        }
    }

    private boolean k(String str) {
        Throwable e = null;
        try {
            if (!a(DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(new ByteArrayInputStream(str.getBytes("UTF-8"))), str)) {
                return false;
            }
        } catch (IOException e2) {
            e = e2;
        } catch (ParserConfigurationException e3) {
            e = e3;
        } catch (SAXException e4) {
            e = e4;
        }
        if (e == null) {
            PayPal.loge("NetworkHandler", "Response contains an error, " + str);
        } else {
            PayPal.loge("NetworkHandler", "Exception checking for error in response, " + str);
        }
        return true;
    }

    public static String m() {
        String upperCase = Locale.getDefault().getCountry().toUpperCase();
        if (upperCase.compareTo("US") == 0 || upperCase.compareTo("CA") == 0) {
            return "1";
        }
        if (upperCase.compareTo("GB") == 0) {
            return "44";
        }
        if (upperCase.compareTo("AU") == 0) {
            return "61";
        }
        if (upperCase.compareTo("FR") == 0) {
            return "33";
        }
        if (upperCase.compareTo("ES") == 0) {
            return "34";
        }
        return upperCase.compareTo("IT") == 0 ? "39" : "1";
    }

    public static String n() {
        return q;
    }

    private static String p() {
        switch (PayPal.getInstance().getServer()) {
            case 0:
                return "https://svcs.sandbox.paypal.com/AdaptivePayments/";
            case 1:
            default:
                return "https://svcs.paypal.com/AdaptivePayments/";
            case 2:
                return "";
            case 3:
                return "https://www.stage2mb101.paypal.com:10279/AdaptivePayments/";
        }
    }

    private static String q() {
        switch (PayPal.getInstance().getServer()) {
            case 0:
            case 3:
                return "GMAdapter";
            case 1:
            default:
                return "GMAdapter";
            case 2:
                return "";
        }
    }

    private static String r() {
        switch (PayPal.getInstance().getServer()) {
            case 0:
            case 3:
                return "GMAdapter";
            case 1:
            default:
                return "GMAdapter";
            case 2:
                return "";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean s() throws Throwable {
        try {
            String strG = m.g(this.h);
            String str = p() + "SetPaymentOptions/";
            String strA = a(strG, str, false);
            if (!k(strA)) {
                m.a(strA, this.h);
                return true;
            }
            a("setPaymentOptions", str, strG, strA);
            try {
                m.a(strA, this.h);
                return false;
            } catch (Throwable th) {
                return false;
            }
        } catch (n e) {
            PayPal.loge("NetworkHandler", "Exception " + e.getMessage());
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean t() throws Throwable {
        String strH = m.h(this.h);
        String str = p() + "GetAvailableShippingAddresses/";
        String strA = a(strH, str, false);
        if (!k(strA)) {
            m.g(strA, this.h);
            return true;
        }
        a("getAddresses", str, strH, strA);
        try {
            m.g(strA, this.h);
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean u() throws Throwable {
        String strB = m.b(this.h);
        String str = p() + "Preapproval/";
        String strA = a(strB, str, false);
        if (!k(strA)) {
            m.b(strA, this.h);
            return true;
        }
        a("createPreapprovalRequest", str, strB, strA);
        try {
            m.b(strA, this.h);
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean v() throws Throwable {
        String strA = a(m.d(this.h), p() + "PreapprovalDetails/", false);
        if (k(strA)) {
            try {
                m.c(strA, this.h);
                return false;
            } catch (Throwable th) {
                return false;
            }
        }
        m.c(strA, this.h);
        if (!this.h.get("Approved").equals("true")) {
            return true;
        }
        Intent intentPutExtra = new Intent(PayPalActivity.FATAL_ERROR).putExtra("FATAL_ERROR_ID", "-1").putExtra("FATAL_ERROR_MESSAGE", h.a("ANDROID_preapproval_already_approved"));
        PayPalActivity.getInstance().paymentFailed((String) PayPalActivity._networkHandler.c("CorrelationId"), (String) PayPalActivity._networkHandler.c("PayKey"), "-1", h.a("ANDROID_preapproval_already_approved"), false, true);
        PayPalActivity.getInstance().sendBroadcast(intentPutExtra);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean w() throws Throwable {
        String strC = m.c(this.h);
        String str = p() + "ConfirmPreapproval/";
        String strA = a(strC, str, false);
        if (!k(strA)) {
            m.d(strA, this.h);
            return true;
        }
        a("confirmPreapprovalRequest", str, strC, strA);
        try {
            m.d(strA, this.h);
            return false;
        } catch (Throwable th) {
            return false;
        }
    }

    private static boolean x() {
        String deviceId = Compat.getDeviceId((TelephonyManager) PayPal.getInstance().getParentContext().getSystemService("phone"));
        if (deviceId == null) {
            deviceId = ((WifiManager) PayPal.getInstance().getParentContext().getSystemService("wifi")).getConnectionInfo().getMacAddress();
        }
        if (PayPal.getInstance().getServer() != 1 || !deviceId.equals("000000000000000")) {
            return true;
        }
        Intent intentPutExtra = new Intent(PayPalActivity.FATAL_ERROR).putExtra("FATAL_ERROR_ID", "-1").putExtra("FATAL_ERROR_MESSAGE", h.a("ANDROID_simulator_payment_block"));
        PayPalActivity.getInstance().paymentFailed((String) PayPalActivity._networkHandler.c("CorrelationId"), (String) PayPalActivity._networkHandler.c("PayKey"), "-1", h.a("ANDROID_simulator_payment_block"), false, true);
        PayPalActivity.getInstance().sendBroadcast(intentPutExtra);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Hashtable<String, Object> y() throws Throwable {
        try {
            String strF = m.f(this.h);
            if (strF == null) {
                return null;
            }
            String str = p() + "Pay/";
            String strA = a(strF, str, false);
            if (k(strA)) {
                a("createPayment", str, strF, strA);
                if (!strA.contains("<errorId>580022</errorId>")) {
                    return null;
                }
                String strA2 = h.a("ANDROID_580022");
                Intent intentPutExtra = new Intent(PayPalActivity.FATAL_ERROR).putExtra("FATAL_ERROR_ID", "580022").putExtra("FATAL_ERROR_MESSAGE", strA2);
                PayPalActivity.getInstance().paymentFailed((String) PayPalActivity._networkHandler.c("CorrelationId"), (String) PayPalActivity._networkHandler.c("PayKey"), "580022", strA2, false, true);
                try {
                    PayPalActivity.getInstance().sendBroadcast(intentPutExtra);
                } catch (Exception e) {
                }
                return null;
            }
            if (!m.a(strA, this.h)) {
                this.f = -1;
                return null;
            }
            if (strA.contains("defaultFundingPlan") || !((String) this.h.get("ActionType")).equals("CREATE")) {
                return this.h;
            }
            Intent intentPutExtra2 = new Intent(PayPalActivity.FATAL_ERROR).putExtra("FATAL_ERROR_ID", "589009").putExtra("FATAL_ERROR_MESSAGE", h.a("ANDROID_589009"));
            PayPalActivity.getInstance().paymentFailed((String) PayPalActivity._networkHandler.c("CorrelationId"), (String) PayPalActivity._networkHandler.c("PayKey"), "589009", h.a("ANDROID_589009"), false, true);
            try {
                PayPalActivity.getInstance().sendBroadcast(intentPutExtra2);
            } catch (Exception e2) {
            }
            return null;
        } catch (n e3) {
            PayPal.loge("NetworkHandler", "Exception " + e3.getMessage());
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Hashtable<String, Object> z() throws Throwable {
        String strE = m.e(this.h);
        String str = p() + "GetFundingPlans/";
        String strA = a(strE, str, false);
        if (k(strA)) {
            a("createFundingRequest", str, strE, strA);
            try {
                m.e(strA, this.h);
            } catch (Throwable th) {
            }
            return null;
        }
        if (!m.e(strA, this.h)) {
            this.f = -1;
            return null;
        }
        if (((Vector) this.h.get("FundingPlans")).size() != 0) {
            return this.h;
        }
        try {
            PayPalActivity.getInstance().sendBroadcast(new Intent(PayPalActivity.FATAL_ERROR).putExtra("FATAL_ERROR_ID", "589009").putExtra("FATAL_ERROR_MESSAGE", h.a("ANDROID_589009")));
        } catch (Exception e) {
        }
        return null;
    }

    public final void a(int i) {
        this.g = i;
        this.e = i;
    }

    /* JADX WARN: Code duplicated, block: B:40:0x011f  */
    @Override // com.paypal.android.MEP.a.b
    public final void a(int i, Object obj) {
        Hashtable<String, Object> hashtable;
        int iK;
        PayPal payPal = PayPal.getInstance();
        PayPalActivity payPalActivity = PayPalActivity.getInstance();
        b bVar = PayPalActivity._networkHandler;
        switch (i) {
            case 3:
                if (((String) this.h.get("quickPay")).equals("true")) {
                    a(4);
                } else if (!payPal.getShippingEnabled()) {
                    payPalActivity.sendBroadcast(new Intent(PayPalActivity.CREATE_PAYMENT_SUCCESS));
                } else {
                    a(7);
                }
                break;
            case 4:
                String str = (String) bVar.c("PayKey");
                String str2 = (String) bVar.c("PaymentExecStatus");
                if (payPal.isHeavyCountry() && !payPal.hasCreatedPIN()) {
                    payPalActivity.setTransactionSuccessful(true);
                    payPalActivity.paymentSucceeded(str, str2, false);
                    com.paypal.android.MEP.a.e.a = (String) obj;
                    com.paypal.android.MEP.a.d.AnonymousClass1.b(7);
                } else {
                    payPalActivity.paymentSucceeded(str, str2, true);
                }
                break;
            case 5:
                a("FundingPlanId", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                if (!payPal.getShippingEnabled()) {
                    payPalActivity.sendBroadcast(new Intent(PayPalActivity.CREATE_PAYMENT_SUCCESS));
                } else {
                    a(7);
                }
                break;
            case 7:
                if (payPal.getServer() == 2) {
                    hashtable = com.paypal.android.MEP.a.a.a;
                } else {
                    com.paypal.android.MEP.a.a.a = (Hashtable) obj;
                    hashtable = bVar.h;
                }
                Vector vector = (Vector) hashtable.get("AvailableAddresses");
                if (vector == null || vector.size() <= 0) {
                    iK = 0;
                } else {
                    com.paypal.android.a.a.h hVar = (com.paypal.android.a.a.h) vector.get(0);
                    if (((String) c("ShippingAddressId")) == null) {
                        a("ShippingAddressId", hVar.h());
                        iK = k();
                    } else {
                        iK = 0;
                    }
                }
                if (iK == 0) {
                    payPalActivity.sendBroadcast(new Intent(PayPalActivity.CREATE_PAYMENT_SUCCESS));
                }
                if (iK == -1) {
                    Intent intentPutExtra = new Intent(PayPalActivity.FATAL_ERROR).putExtra("FATAL_ERROR_ID", "-1").putExtra("FATAL_ERROR_MESSAGE", payPal.getAdjustPaymentError());
                    payPalActivity.paymentFailed((String) bVar.c("CorrelationId"), (String) bVar.c("PayKey"), "-1", payPal.getAdjustPaymentError(), false, true);
                    payPalActivity.sendBroadcast(intentPutExtra);
                }
                break;
            case 9:
                com.paypal.android.MEP.a.h.a = (String) obj;
                com.paypal.android.MEP.a.d.AnonymousClass1.a(4);
                break;
            case 13:
                payPalActivity.sendBroadcast(new Intent(PayPalActivity.CREATE_PAYMENT_SUCCESS));
                break;
        }
    }

    public final void a(String str) {
        PayPal payPal = PayPal.getInstance();
        if (payPal.getServer() != 1) {
            return;
        }
        PayPal.logd("MPL Tracking", "Post: " + str);
        String str2 = "Device";
        if (payPal.getAuthMethod() == 0 || payPal.getAuthMethod() == 3) {
            str2 = "Password";
        } else if (payPal.getAuthMethod() == 1) {
            str2 = "PIN";
        }
        String str3 = "Simple";
        if (payPal.getPayType() == 3) {
            str3 = "Preapproval";
        } else if (payPal.getPayType() == 2) {
            str3 = "Chained";
        } else if (payPal.getPayType() == 1) {
            str3 = "Parallel";
        }
        StringBuilder sb = new StringBuilder("https://sstats.paypal-metrics.com/b/ss/paypalwireless/5/H.5--WAP/12345?pageName=android/");
        sb.append("mpl-").append(str);
        sb.append("&c1=").append(Locale.getDefault().getCountry().toUpperCase());
        sb.append("&c4=ver").append(PayPal.getVersion());
        sb.append("&c5=").append("Android");
        sb.append("&c6=").append(payPal.getParentContext().getPackageName());
        sb.append("&c7=").append(str2);
        sb.append("&c9=").append(str3);
        sb.append("&c10=").append(payPal.getShippingEnabled() ? "Enabled" : "Disabled");
        String string = sb.toString();
        PayPal.logd("NetworkHandler", "queueTrackingPost (), queue tracking " + string);
        synchronized (k) {
            k.add(string);
            k.notifyAll();
        }
    }

    @Override // com.paypal.android.MEP.a.b
    public final void a(String str, Object obj) {
        if (obj != null) {
            this.h.put(str, obj);
        } else {
            this.h.remove(str);
        }
    }

    public final Object c(String str) {
        return this.h.get(str);
    }

    @Override // com.paypal.android.MEP.a.b
    public final void d(String str) {
        Intent intentPutExtra = new Intent(PayPalActivity.FATAL_ERROR).putExtra("FATAL_ERROR_ID", "-1").putExtra("FATAL_ERROR_MESSAGE", str);
        PayPalActivity.getInstance().paymentFailed((String) PayPalActivity._networkHandler.c("CorrelationId"), (String) PayPalActivity._networkHandler.c("PayKey"), "-1", str, false, true);
        PayPalActivity.getInstance().sendBroadcast(intentPutExtra);
    }

    public final String f() {
        if (this.f == 0) {
            this.f = 408;
        }
        return h.a("ANDROID_" + this.f);
    }

    public final Hashtable<String, Object> g() {
        return this.h;
    }

    public final void i() {
        String str;
        PayPal payPal = PayPal.getInstance();
        PayPalAdvancedPayment payment = payPal.getPayment();
        this.h.remove("ShippingAddressId");
        a("PaymentCurrencyID", payment.getCurrencyType());
        a("CancelUrl", payPal.getCancelUrl());
        a("ReturnUrl", payPal.getReturnUrl());
        switch (payPal.getFeesPayer()) {
            case 1:
                str = "SENDER";
                break;
            case 2:
                str = "PRIMARYRECEIVER";
                break;
            case 3:
                str = "SECONDARYONLY";
                break;
            default:
                str = "EACHRECEIVER";
                break;
        }
        a("FeesPayer", str);
        a("ActionType", "CREATE");
        a("Receivers", payment.getReceivers());
        if (payment.getIpnUrl() != null && !payment.getIpnUrl().equals("")) {
            a("IpnNotificationUrl", payment.getIpnUrl());
        }
        if (payment.getMemo() != null && !payment.getMemo().equals("")) {
            a("Memo", payment.getMemo());
        }
        a("delegate", this);
        PayPalActivity._networkHandler.a(3);
    }

    public final void j() {
        a("PreapprovalKey", PayPal.getInstance().getPreapprovalKey());
        a("delegate", this);
        PayPalActivity._networkHandler.a(13);
    }

    public final int k() {
        com.paypal.android.a.a.h hVar;
        PayPal payPal = PayPal.getInstance();
        if (payPal.getDynamicAmountCalculationEnabled() && payPal.getShippingEnabled()) {
            String str = (String) this.h.get("ShippingAddressId");
            Vector vector = (Vector) (PayPal.getInstance().getServer() == 2 ? com.paypal.android.MEP.a.a.a : this.h).get("AvailableAddresses");
            int i = 0;
            while (true) {
                if (i >= vector.size()) {
                    hVar = null;
                    break;
                }
                hVar = (com.paypal.android.a.a.h) vector.elementAt(i);
                if (hVar.h().equals(str)) {
                    break;
                }
                i++;
            }
            MEPAddress mEPAddress = new MEPAddress();
            String strD = hVar.d();
            String strE = hVar.e();
            String strB = hVar.b();
            String strG = hVar.g();
            String strF = hVar.f();
            String strC = hVar.c();
            mEPAddress.setStreet1(strD);
            mEPAddress.setStreet2(strE);
            mEPAddress.setCity(strB);
            mEPAddress.setState(strG);
            mEPAddress.setPostalcode(strF);
            mEPAddress.setCountrycode(strC);
            PayPalAdvancedPayment payment = PayPal.getInstance().getPayment();
            ArrayList<PayPalReceiverDetails> receivers = payment.getReceivers();
            Vector<MEPReceiverAmounts> vector2 = new Vector<>();
            for (int i2 = 0; i2 < payment.getReceivers().size(); i2++) {
                PayPalReceiverDetails payPalReceiverDetails = payment.getReceivers().get(i2);
                MEPReceiverAmounts mEPReceiverAmounts = new MEPReceiverAmounts();
                mEPReceiverAmounts.amounts = new MEPAmounts();
                mEPReceiverAmounts.receiver = payPalReceiverDetails.getRecipient();
                if (payPalReceiverDetails.getInvoiceData().getTax() != null) {
                    mEPReceiverAmounts.amounts.setTax(payPalReceiverDetails.getInvoiceData().getTax());
                }
                if (payPalReceiverDetails.getInvoiceData().getShipping() != null) {
                    mEPReceiverAmounts.amounts.setShipping(payPalReceiverDetails.getInvoiceData().getShipping());
                }
                if (payment.getCurrencyType() != null) {
                    mEPReceiverAmounts.amounts.setCurrency(payment.getCurrencyType());
                }
                if (payPalReceiverDetails.getSubtotal() != null) {
                    mEPReceiverAmounts.amounts.setPaymentAmount(payPalReceiverDetails.getSubtotal());
                }
                vector2.add(mEPReceiverAmounts);
            }
            Vector<MEPReceiverAmounts> vectorAdjustAmountsAdvanced = PayPalActivity.getInstance().adjustAmountsAdvanced(mEPAddress, payment.getCurrencyType(), vector2);
            if (vectorAdjustAmountsAdvanced == null) {
                return -1;
            }
            if (vectorAdjustAmountsAdvanced.size() != receivers.size()) {
                throw new IllegalArgumentException();
            }
            int i3 = 0;
            boolean z = false;
            while (i3 < vectorAdjustAmountsAdvanced.size()) {
                PayPalReceiverDetails payPalReceiverDetails2 = receivers.get(i3);
                MEPReceiverAmounts mEPReceiverAmountsElementAt = vectorAdjustAmountsAdvanced.elementAt(i3);
                BigDecimal tax = payPalReceiverDetails2.getInvoiceData().getTax() != null ? payPalReceiverDetails2.getInvoiceData().getTax() : new BigDecimal("0.0");
                BigDecimal shipping = payPalReceiverDetails2.getInvoiceData().getShipping() != null ? payPalReceiverDetails2.getInvoiceData().getShipping() : new BigDecimal("0.0");
                BigDecimal subtotal = payPalReceiverDetails2.getSubtotal() != null ? payPalReceiverDetails2.getSubtotal() : new BigDecimal("0.0");
                String recipient = payPalReceiverDetails2.getRecipient();
                BigDecimal tax2 = mEPReceiverAmountsElementAt.amounts.getTax();
                BigDecimal shipping2 = mEPReceiverAmountsElementAt.amounts.getShipping();
                BigDecimal paymentAmount = mEPReceiverAmountsElementAt.amounts.getPaymentAmount();
                String str2 = mEPReceiverAmountsElementAt.receiver;
                if (paymentAmount != subtotal || !recipient.equals(str2)) {
                    throw new IllegalArgumentException();
                }
                i3++;
                z = (tax2 == tax && shipping2 == shipping) ? z : true;
            }
            if (z) {
                for (int i4 = 0; i4 < vectorAdjustAmountsAdvanced.size(); i4++) {
                    PayPalReceiverDetails payPalReceiverDetails3 = receivers.get(i4);
                    MEPReceiverAmounts mEPReceiverAmountsElementAt2 = vectorAdjustAmountsAdvanced.elementAt(i4);
                    payPalReceiverDetails3.getInvoiceData().setShipping(mEPReceiverAmountsElementAt2.amounts.getShipping());
                    payPalReceiverDetails3.getInvoiceData().setTax(mEPReceiverAmountsElementAt2.amounts.getTax());
                }
                a("PaymentCurrencyID", payment.getCurrencyType());
                a("Receivers", payment.getReceivers());
                if (payment.getIpnUrl() != null && !payment.getIpnUrl().equals("")) {
                    a("IpnNotificationUrl", payment.getIpnUrl());
                }
                if (payment.getMemo() != null && !payment.getMemo().equals("")) {
                    a("Memo", payment.getMemo());
                }
                a("ActionType", "CREATE");
                a("delegate", this);
                a(3);
                return 1;
            }
        }
        return 0;
    }

    @Override // com.paypal.android.MEP.a.b
    public final void l() {
    }
}
