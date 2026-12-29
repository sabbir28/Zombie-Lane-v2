package com.dchoc;

import android.app.PendingIntent;
import android.app.Service;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import android.util.Log;
import com.android.vending.billing.IMarketBillingService;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public class BillingService extends Service implements ServiceConnection {
    private static final String TAG = "AJ_BillingService";
    private static LinkedList<BillingRequest> mPendingRequests = new LinkedList<>();
    private static HashMap<Long, BillingRequest> mSentRequests = new HashMap<>();
    private static IMarketBillingService mService;

    abstract class BillingRequest {
        protected long mRequestId;
        private final int mStartId;

        public BillingRequest(int i) {
            this.mStartId = i;
        }

        public int getStartId() {
            return this.mStartId;
        }

        protected void logResponseCode(String str, Bundle bundle) {
            Consts.ResponseCode.valueOf(bundle.getInt("RESPONSE_CODE"));
        }

        protected Bundle makeRequestBundle(String str) {
            Bundle bundle = new Bundle();
            bundle.putString(Consts.BILLING_REQUEST_METHOD, str);
            bundle.putInt(Consts.BILLING_REQUEST_API_VERSION, 1);
            bundle.putString(Consts.BILLING_REQUEST_PACKAGE_NAME, BillingService.this.getPackageName());
            return bundle;
        }

        protected void onRemoteException(RemoteException remoteException) {
            Log.w(BillingService.TAG, "remote billing service crashed");
            IMarketBillingService unused = BillingService.mService = null;
        }

        protected void responseCodeReceived(Consts.ResponseCode responseCode) {
        }

        protected abstract long run() throws RemoteException;

        public boolean runIfConnected() {
            if (BillingService.mService != null) {
                try {
                    this.mRequestId = run();
                    if (this.mRequestId >= 0) {
                        BillingService.mSentRequests.put(Long.valueOf(this.mRequestId), this);
                    }
                    return true;
                } catch (RemoteException e) {
                    onRemoteException(e);
                }
            }
            return false;
        }

        public boolean runRequest() {
            if (runIfConnected()) {
                return true;
            }
            if (!BillingService.this.bindToMarketBillingService()) {
                return false;
            }
            BillingService.mPendingRequests.add(this);
            return true;
        }
    }

    class CheckBillingSupported extends BillingRequest {
        public CheckBillingSupported() {
            super(-1);
        }

        @Override // com.dchoc.BillingService.BillingRequest
        protected long run() throws RemoteException {
            ResponseHandler.checkBillingSupportedResponse(BillingService.mService.sendBillingRequest(makeRequestBundle("CHECK_BILLING_SUPPORTED")).getInt("RESPONSE_CODE") == Consts.ResponseCode.RESULT_OK.ordinal());
            return Consts.BILLING_RESPONSE_INVALID_REQUEST_ID;
        }
    }

    class ConfirmNotifications extends BillingRequest {
        final String[] mNotifyIds;

        public ConfirmNotifications(int i, String[] strArr) {
            super(i);
            this.mNotifyIds = strArr;
        }

        @Override // com.dchoc.BillingService.BillingRequest
        protected long run() throws RemoteException {
            Log.d(BillingService.TAG, "confirmNotifications");
            Bundle bundleMakeRequestBundle = makeRequestBundle("CONFIRM_NOTIFICATIONS");
            bundleMakeRequestBundle.putStringArray(Consts.BILLING_REQUEST_NOTIFY_IDS, this.mNotifyIds);
            Bundle bundleSendBillingRequest = BillingService.mService.sendBillingRequest(bundleMakeRequestBundle);
            logResponseCode("confirmNotifications", bundleSendBillingRequest);
            return bundleSendBillingRequest.getLong(Consts.BILLING_RESPONSE_REQUEST_ID, Consts.BILLING_RESPONSE_INVALID_REQUEST_ID);
        }
    }

    class GetPurchaseInformation extends BillingRequest {
        long mNonce;
        final String[] mNotifyIds;

        public GetPurchaseInformation(int i, String[] strArr) {
            super(i);
            this.mNotifyIds = strArr;
        }

        @Override // com.dchoc.BillingService.BillingRequest
        protected void onRemoteException(RemoteException remoteException) {
            super.onRemoteException(remoteException);
            Security.removeNonce(this.mNonce);
        }

        @Override // com.dchoc.BillingService.BillingRequest
        protected long run() throws RemoteException {
            this.mNonce = Security.generateNonce();
            Log.d("AJ", "GetPurchaseInformation.mNonce " + this.mNonce);
            Bundle bundleMakeRequestBundle = makeRequestBundle("GET_PURCHASE_INFORMATION");
            bundleMakeRequestBundle.putLong(Consts.BILLING_REQUEST_NONCE, this.mNonce);
            bundleMakeRequestBundle.putStringArray(Consts.BILLING_REQUEST_NOTIFY_IDS, this.mNotifyIds);
            Bundle bundleSendBillingRequest = BillingService.mService.sendBillingRequest(bundleMakeRequestBundle);
            logResponseCode("getPurchaseInformation", bundleSendBillingRequest);
            return bundleSendBillingRequest.getLong(Consts.BILLING_RESPONSE_REQUEST_ID, Consts.BILLING_RESPONSE_INVALID_REQUEST_ID);
        }
    }

    class RequestPurchase extends BillingRequest {
        public final String mDeveloperPayload;
        public final String mProductId;

        public RequestPurchase(BillingService billingService, String str) {
            this(str, null);
        }

        public RequestPurchase(String str, String str2) {
            super(-1);
            this.mProductId = str;
            this.mDeveloperPayload = str2;
        }

        @Override // com.dchoc.BillingService.BillingRequest
        protected void responseCodeReceived(Consts.ResponseCode responseCode) {
            ResponseHandler.responseCodeReceived(BillingService.this, this, responseCode);
        }

        @Override // com.dchoc.BillingService.BillingRequest
        protected long run() throws RemoteException {
            Bundle bundleMakeRequestBundle = makeRequestBundle("REQUEST_PURCHASE");
            bundleMakeRequestBundle.putString(Consts.BILLING_REQUEST_ITEM_ID, this.mProductId);
            if (this.mDeveloperPayload != null) {
                bundleMakeRequestBundle.putString(Consts.BILLING_REQUEST_DEVELOPER_PAYLOAD, this.mDeveloperPayload);
            }
            Bundle bundleSendBillingRequest = BillingService.mService.sendBillingRequest(bundleMakeRequestBundle);
            bundleSendBillingRequest.getInt("RESPONSE_CODE");
            PendingIntent pendingIntent = (PendingIntent) bundleSendBillingRequest.getParcelable(Consts.BILLING_RESPONSE_PURCHASE_INTENT);
            if (pendingIntent == null) {
                Log.e(BillingService.TAG, "Error with requestPurchase");
                return Consts.BILLING_RESPONSE_INVALID_REQUEST_ID;
            }
            ResponseHandler.buyPageIntentResponse(pendingIntent, new Intent());
            return bundleSendBillingRequest.getLong(Consts.BILLING_RESPONSE_REQUEST_ID, Consts.BILLING_RESPONSE_INVALID_REQUEST_ID);
        }
    }

    class RestoreTransactions extends BillingRequest {
        long mNonce;

        public RestoreTransactions() {
            super(-1);
        }

        @Override // com.dchoc.BillingService.BillingRequest
        protected void onRemoteException(RemoteException remoteException) {
            super.onRemoteException(remoteException);
            Security.removeNonce(this.mNonce);
        }

        @Override // com.dchoc.BillingService.BillingRequest
        protected void responseCodeReceived(Consts.ResponseCode responseCode) {
            ResponseHandler.responseCodeReceived(BillingService.this, this, responseCode);
        }

        @Override // com.dchoc.BillingService.BillingRequest
        protected long run() throws RemoteException {
            this.mNonce = Security.generateNonce();
            Bundle bundleMakeRequestBundle = makeRequestBundle("RESTORE_TRANSACTIONS");
            bundleMakeRequestBundle.putLong(Consts.BILLING_REQUEST_NONCE, this.mNonce);
            Bundle bundleSendBillingRequest = BillingService.mService.sendBillingRequest(bundleMakeRequestBundle);
            logResponseCode("restoreTransactions", bundleSendBillingRequest);
            return bundleSendBillingRequest.getLong(Consts.BILLING_RESPONSE_REQUEST_ID, Consts.BILLING_RESPONSE_INVALID_REQUEST_ID);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /**
     * Legacy 2011 Billing v1/v2 AIDL deprecation fix for Android 14 (targetSdk 34):
     * MarketBillingService AIDL (com.android.vending.billing.MarketBillingService.BIND) is deprecated.
     * Attempting to bind service causes crashes, ServiceConnection leaks, or SecurityExceptions on Android 14.
     * Safely return false to prevent binding dead background billing services.
     */
    public boolean bindToMarketBillingService() {
        Log.w(TAG, "MarketBillingService is deprecated on Android 14 (targetSdk 34). Service binding disabled.");
        return false;
    }

    private void checkResponseCode(long j, Consts.ResponseCode responseCode) {
        Log.i(TAG, "checkResponseCode");
        Log.i(TAG, "requestId " + j);
        Log.i(TAG, "responseCode " + responseCode.toString());
        BillingRequest billingRequest = mSentRequests.get(Long.valueOf(j));
        if (billingRequest != null) {
            billingRequest.responseCodeReceived(responseCode);
        }
        mSentRequests.remove(Long.valueOf(j));
    }

    private boolean confirmNotifications(int i, String[] strArr) {
        return new ConfirmNotifications(i, strArr).runRequest();
    }

    private boolean getPurchaseInformation(int i, String[] strArr) {
        return new GetPurchaseInformation(i, strArr).runRequest();
    }

    private void purchaseStateChanged(int i, String str, String str2) {
        Log.i(TAG, "purchaseStateChanged");
        ArrayList<Security.VerifiedPurchase> arrayListVerifyPurchase = Security.verifyPurchase(str, str2);
        if (arrayListVerifyPurchase == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (Security.VerifiedPurchase verifiedPurchase : arrayListVerifyPurchase) {
            if (verifiedPurchase.notificationId != null) {
                arrayList.add(verifiedPurchase.notificationId);
            }
            ResponseHandler.purchaseResponse(this, verifiedPurchase.purchaseState, verifiedPurchase.productId, verifiedPurchase.orderId, verifiedPurchase.purchaseTime, verifiedPurchase.developerPayload);
        }
        if (arrayList.isEmpty()) {
            return;
        }
        confirmNotifications(i, (String[]) arrayList.toArray(new String[arrayList.size()]));
    }

    private void runPendingRequests() {
        int startId = -1;
        while (true) {
            BillingRequest billingRequestPeek = mPendingRequests.peek();
            if (billingRequestPeek == null) {
                if (startId >= 0) {
                    stopSelf(startId);
                    return;
                }
                return;
            } else if (!billingRequestPeek.runIfConnected()) {
                bindToMarketBillingService();
                return;
            } else {
                mPendingRequests.remove();
                if (startId < billingRequestPeek.getStartId()) {
                    startId = billingRequestPeek.getStartId();
                }
            }
        }
    }

    public boolean checkBillingSupported() {
        return new CheckBillingSupported().runRequest();
    }

    public void handleCommand(Intent intent, int i) {
        String action = intent.getAction();
        if (Consts.ACTION_CONFIRM_NOTIFICATION.equals(action)) {
            confirmNotifications(i, intent.getStringArrayExtra(Consts.NOTIFICATION_ID));
            return;
        }
        if (Consts.ACTION_GET_PURCHASE_INFORMATION.equals(action)) {
            getPurchaseInformation(i, new String[]{intent.getStringExtra(Consts.NOTIFICATION_ID)});
            return;
        }
        if (Consts.ACTION_PURCHASE_STATE_CHANGED.equals(action)) {
            purchaseStateChanged(i, intent.getStringExtra(Consts.INAPP_SIGNED_DATA), intent.getStringExtra(Consts.INAPP_SIGNATURE));
            return;
        }
        if (Consts.ACTION_RESPONSE_CODE.equals(action)) {
            long longExtra = intent.getLongExtra(Consts.INAPP_REQUEST_ID, -1L);
            int intExtra = intent.getIntExtra("response_code", Consts.ResponseCode.RESULT_ERROR.ordinal());
            Consts.ResponseCode responseCodeValueOf = Consts.ResponseCode.valueOf(intExtra);
            Log.i(TAG, "handleCommand.responseCode " + Consts.ResponseCode.valueOf(intExtra));
            checkResponseCode(longExtra, responseCodeValueOf);
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.content.ServiceConnection
    public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        mService = IMarketBillingService.Stub.asInterface(iBinder);
        runPendingRequests();
    }

    @Override // android.content.ServiceConnection
    public void onServiceDisconnected(ComponentName componentName) {
        Log.w(TAG, "Billing service disconnected");
        mService = null;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        handleCommand(intent, i2);
        return 0;
    }

    public boolean requestPurchase(String str, String str2) {
        return new RequestPurchase(str, str2).runRequest();
    }

    public boolean restoreTransactions() {
        return new RestoreTransactions().runRequest();
    }

    public void setContext(Context context) {
        attachBaseContext(context);
    }

    public void unbind() {
        try {
            unbindService(this);
        } catch (IllegalArgumentException e) {
        }
    }
}
