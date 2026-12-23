package com.dchoc;

import android.text.TextUtils;
import android.util.Log;
import com.dchoc.Utils.Base64;
import com.dchoc.Utils.Base64DecoderException;
import java.security.InvalidKeyException;
import java.security.KeyFactory;
import java.security.NoSuchAlgorithmException;
import java.security.PublicKey;
import java.security.SecureRandom;
import java.security.Signature;
import java.security.SignatureException;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.X509EncodedKeySpec;
import java.util.ArrayList;
import java.util.HashSet;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class Security {
    private static final String KEY_FACTORY_ALGORITHM = "RSA";
    private static final String SIGNATURE_ALGORITHM = "SHA1withRSA";
    private static final String TAG = "AJ_Security";
    private static final SecureRandom RANDOM = new SecureRandom();
    private static HashSet<Long> sKnownNonces = new HashSet<>();

    public static class VerifiedPurchase {
        public String developerPayload;
        public String notificationId;
        public String orderId;
        public String productId;
        public Consts.PurchaseState purchaseState;
        public long purchaseTime;

        public VerifiedPurchase(Consts.PurchaseState purchaseState, String str, String str2, String str3, long j, String str4) {
            this.purchaseState = purchaseState;
            this.notificationId = str;
            this.productId = str2;
            this.orderId = str3;
            this.purchaseTime = j;
            this.developerPayload = str4;
        }
    }

    public static long generateNonce() {
        long jNextLong = RANDOM.nextLong();
        sKnownNonces.add(Long.valueOf(jNextLong));
        return jNextLong;
    }

    public static PublicKey generatePublicKey(String str) {
        try {
            return KeyFactory.getInstance(KEY_FACTORY_ALGORITHM).generatePublic(new X509EncodedKeySpec(Base64.decode(str)));
        } catch (Base64DecoderException e) {
            Log.e(TAG, "Base64 decoding failed.");
            throw new IllegalArgumentException(e);
        } catch (NoSuchAlgorithmException e2) {
            throw new RuntimeException(e2);
        } catch (InvalidKeySpecException e3) {
            Log.e(TAG, "Invalid key specification.");
            throw new IllegalArgumentException(e3);
        }
    }

    public static boolean isNonceKnown(long j) {
        return sKnownNonces.contains(Long.valueOf(j));
    }

    public static void removeNonce(long j) {
        sKnownNonces.remove(Long.valueOf(j));
    }

    public static boolean verify(PublicKey publicKey, String str, String str2) {
        try {
            Signature signature = Signature.getInstance(SIGNATURE_ALGORITHM);
            signature.initVerify(publicKey);
            signature.update(str.getBytes());
            if (signature.verify(Base64.decode(str2))) {
                return true;
            }
            Log.e(TAG, "Signature verification failed.");
            return false;
        } catch (Base64DecoderException e) {
            Log.e(TAG, "Base64 decoding failed.");
            return false;
        } catch (InvalidKeyException e2) {
            Log.e(TAG, "Invalid key specification.");
            return false;
        } catch (NoSuchAlgorithmException e3) {
            Log.e(TAG, "NoSuchAlgorithmException.");
            return false;
        } catch (SignatureException e4) {
            Log.e(TAG, "Signature exception.");
            return false;
        }
    }

    public static ArrayList<VerifiedPurchase> verifyPurchase(String str, String str2) {
        boolean z;
        if (str == null) {
            Log.e(TAG, "data is null");
            return null;
        }
        if (TextUtils.isEmpty(str2)) {
            z = false;
        } else {
            boolean zVerify = verify(generatePublicKey("MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAmZaYYCJ64mnG+jcDQq11fEJ5sTLwaAPHBLBBDoBBEIIpW3Jbg60xHI9ILWlQvBLyKxwJeFwzH/n0cP+FcGqcArjphDWBvAB2U303ph0maWXJDZPtSo9GS7+TDGkAqoXyO+/38FEm3xhWulWkBOjWCYQEXVN/HxhiRMLYETUqUsdslafwPEPAHnh1XAlDSPig8MSaxAFvC85qgTbLVpdYYIXTbp5FhcHUkxMLamc3JTtJU4NeV/MHpHuJViZMEyNUlGUKvf5giDsQcdLEjB2gxdRH1L9U36tyocvf8/X8xRjarKCA8CZYSCxcDxdRikPgTlgt9JAArBQyYvxghK9IkQIDAQAB"), str, str2);
            if (!zVerify) {
                Log.w(TAG, "signature does not match data.");
                return null;
            }
            z = zVerify;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            long jOptLong = jSONObject.optLong("nonce");
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("orders");
            int length = jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.length() : 0;
            if (!isNonceKnown(jOptLong)) {
                Log.w(TAG, "Nonce not found: " + jOptLong);
                return null;
            }
            ArrayList<VerifiedPurchase> arrayList = new ArrayList<>();
            for (int i = 0; i < length; i++) {
                try {
                    JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i);
                    Consts.PurchaseState purchaseStateValueOf = Consts.PurchaseState.valueOf(jSONObject2.getInt("purchaseState"));
                    String string = jSONObject2.getString("productId");
                    jSONObject2.getString("packageName");
                    long j = jSONObject2.getLong("purchaseTime");
                    String strOptString = jSONObject2.optString("orderId", "");
                    String string2 = jSONObject2.has("notificationId") ? jSONObject2.getString("notificationId") : null;
                    String strOptString2 = jSONObject2.optString("developerPayload", null);
                    if (purchaseStateValueOf != Consts.PurchaseState.PURCHASED || z) {
                        arrayList.add(new VerifiedPurchase(purchaseStateValueOf, string2, string, strOptString, j, strOptString2));
                    }
                } catch (JSONException e) {
                    Log.e(TAG, "JSON exception: ", e);
                    return null;
                }
            }
            removeNonce(jOptLong);
            Log.i("AJ_AJ_Security", "returning purchases " + arrayList);
            return arrayList;
        } catch (JSONException e2) {
            return null;
        }
    }
}
