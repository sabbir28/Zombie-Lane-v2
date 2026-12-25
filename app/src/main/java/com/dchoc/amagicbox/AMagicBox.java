package com.dchoc.amagicbox;

import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Log;
import com.dchoc.idead.servlets.GetAccountInformation;
import com.dchoc.idead.servlets.ServletRequest;
import com.facebook.AppEventsConstants;
import java.text.DecimalFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.BlockingQueue;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class AMagicBox {
    private static final int DEFAULT_TIMEOUT = 5000;
    public static final String TAG = "aMagicBox";
    private static AMagicBox aMB = null;
    private static final int pId = 3;
    private String appId;
    private String appUid;
    private CRMSignature crmSignature;
    private final Context ctx;
    private HandlerThread enqueuFedEventHandlerThread;
    private Handler enqueueFedHandler;
    private Constants.Env env;
    private CRMEventSender eventSender;
    private EventsQueue eventsQueue;
    private boolean noOp = false;

    private AMagicBox() {
        this.ctx = null;
        this.noOp = true;
    }

    public static AMagicBox createNoOpInstance() {
        return new AMagicBox();
    }
    private FederalJobsProcessor fedJobsProcessor;
    private BlockingQueue<FederalJob> federalQueue;
    private boolean hasGoodOffset;
    private boolean isHttps;
    private int offsetTime;
    private String pUid;
    private HandlerThread storeCRMEventHandlerThread;
    private Handler storeCRMHandler;
    public static boolean logEnabled = true;
    private static int maxTrackAttempts = 4;
    private static int maxBatchSize = 100;
    private static int maxBatchDelay = 600000;
    private static int minRetryDelay = 300000;

    private AMagicBox(Context ctx, String appId, String appUid, Constants.Env env, boolean isHttps, CRMSession crmSession) {
        if (ctx == null || Utils.isEmptyOrNull(appId) || Utils.isEmptyOrNull(appUid) || crmSession == null) {
            throw new IllegalArgumentException(String.format("Invalid arguments: check pUid:%s, appId:%s, appUid:%s, crmSession:%s ", this.pUid, appId, appUid, crmSession));
        }
        this.pUid = AMBHelper.getPUid(ctx);
        this.appId = appId;
        this.appUid = appUid;
        this.env = env;
        this.ctx = ctx;
        this.eventsQueue = new EventsQueue(this.ctx, maxBatchSize);
        this.federalQueue = new ArrayBlockingQueue(100);
        this.isHttps = isHttps;
        startEventSenderThread();
        startFederalJobsProcessor();
        startStoreThread();
        startFedEnqueueThread();
        new Thread(new CRMConfigChecker()).start();
        trackCRMSessionStarted(crmSession);
        startFederalSession();
    }

    public static synchronized AMagicBox getInstance(Context ctx, String appId, Constants.Env env, boolean isHttps, CRMSession crmSession) throws IllegalArgumentException {
        if (aMB == null) {
            aMB = new AMagicBox(ctx, appId, AMBHelper.getAppUid(ctx), env, isHttps, crmSession);
        }
        return aMB;
    }

    public static synchronized AMagicBox getInstance(Context ctx, String appId, String appUid, Constants.Env env, boolean isHttps, CRMSession crmSession) throws IllegalArgumentException {
        if (aMB == null) {
            aMB = new AMagicBox(ctx, appId, appUid, env, isHttps, crmSession);
        }
        return aMB;
    }

    protected boolean trackCRMSessionStarted(CRMSession crmSession) {
        Map<Constants.EventParameter, String> params = AMBHelper.sanitizeOrCreateParameterMap(crmSession.getParams());
        params.put(Constants.EventParameter.USER_ACTION, Constants.UserAction.ON_CLIENT.toString());
        params.put(Constants.EventParameter.FRIENDS, "" + (crmSession.getFriends() < 0 ? 0 : crmSession.getFriends()));
        params.put(Constants.EventParameter.APP_FRIENDS, "" + (crmSession.getAppFriends() >= 0 ? crmSession.getFriends() : 0));
        params.put(Constants.EventParameter.APP_NEIGHBORS, "" + crmSession.getAppNeighbors());
        return trackEvent(Constants.EventGroup.LEVEL.getId(), Constants.EventType.SESSION_STARTED.getId(), params);
    }

    public void trackAppInstalled(Map<Constants.EventParameter, String> params) {
        Map<Constants.EventParameter, String> params2 = AMBHelper.sanitizeOrCreateParameterMap(params);
        params2.put(Constants.EventParameter.USER_ACTION, Constants.UserAction.APP_INSTALL_INSTALLED.toString());
        trackEvent(Constants.EventGroup.LEVEL.getId(), Constants.EventType.APP_INSTALLED.getId(), params2);
    }

    public boolean trackEvent(String group, String type, Map<Constants.EventParameter, String> params) {
        if (this.noOp) {
            return true;
        }
        if (Utils.isEmptyOrNull(group) || Utils.isEmptyOrNull(type)) {
            if (logEnabled) {
                Log.e(TAG, String.format("Invalid arguments: check group:%s, type:%s", group, type));
            }
            return false;
        }
        int timestamp = (int) (System.currentTimeMillis() / 1000);
        Map<Constants.EventParameter, String> params2 = AMBHelper.sanitizeOrCreateParameterMap(params);
        if (logEnabled) {
            Log.i(TAG, "timestamp " + timestamp);
        }
        Map<String, String> strParams = AMBHelper.convertMap(params2);
        strParams.put(Constants.EventParameter.ENV.getId(), "" + this.env.getId());
        strParams.put(Constants.EventParameter.PLATFORM_ID.getId(), "3");
        strParams.put(Constants.EventParameter.PLATFORM_USER_ID.getId(), this.pUid);
        strParams.put(Constants.EventParameter.APP_ID.getId(), "" + this.appId);
        if (this.appUid != null) {
            strParams.put(Constants.EventParameter.APP_USER_ID.getId(), this.appUid);
        }
        strParams.put(Constants.EventParameter.GROUP.getId(), group);
        strParams.put(Constants.EventParameter.TYPE.getId(), type);
        JSONObject paramsJ = new JSONObject(strParams);
        Event event = new Event();
        event.setParams(paramsJ.toString());
        event.setTimestamp(timestamp);
        this.storeCRMHandler.post(new StoreCRMEventTask(event));
        return true;
    }

    protected void startFederalSession() {
        int startedAt = ((int) System.currentTimeMillis()) / 1000;
        try {
            JSONObject jsonObject = new JSONObject();
            jsonObject.put(Constants.FedEventParameter.STARTED_AT.getId(), startedAt);
            FederalJob federalJob = new FederalJob();
            federalJob.setCommand(FederalJob.Command.START_SESSION);
            federalJob.setJsonInput(jsonObject.toString());
            this.enqueueFedHandler.post(new EnQueueFederalJobTask(federalJob));
        } catch (Exception e) {
            if (logEnabled) {
                Log.e(TAG, "ERROR in startFederalSession() cause: " + e, e);
            }
        }
    }

    public boolean trackPurchase(FederalPayment federalPayment) {
        if (federalPayment != null && !federalPayment.validate()) {
            if (logEnabled) {
                Log.e(TAG, "Invalid arguments check the input :" + federalPayment);
            }
            return false;
        }
        try {
            DecimalFormat decFmt = new DecimalFormat("#.##");
            JSONObject jsonParams = new JSONObject();
            jsonParams.put(Constants.FedEventParameter.AD_ID.getId(), this.pUid);
            jsonParams.put(Constants.FedEventParameter.PAYMENT_TYPE.getId(), "" + federalPayment.getPaymentType().getValue());
            jsonParams.put(Constants.FedEventParameter.TRANSACTION_ID.getId(), federalPayment.getTransactionId());
            jsonParams.put(Constants.FedEventParameter.AMOUNT.getId(), federalPayment.getAmount());
            jsonParams.put(Constants.FedEventParameter.PRICE.getId(), decFmt.format(federalPayment.getRealPrice()));
            jsonParams.put(Constants.FedEventParameter.PRICE_CURRENCY.getId(), federalPayment.getCurrencyCode());
            jsonParams.put(Constants.FedEventParameter.CURRENCY_ID.getId(), federalPayment.getGameCurrencyId());
            jsonParams.put(Constants.FedEventParameter.CREATED_AT.getId(), "" + (federalPayment.getCreatedAt() / 1000));
            FederalJob federalJob = new FederalJob();
            federalJob.setCommand(FederalJob.Command.TRACK_PURCHASE);
            federalJob.setJsonInput(jsonParams.toString());
            this.enqueueFedHandler.post(new EnQueueFederalJobTask(federalJob));
        } catch (Exception e) {
            if (logEnabled) {
                Log.e(TAG, "Error in trackPurchase() cause: " + e, e);
            }
        }
        return true;
    }

    protected String getCustomizerData(Constants.ContentType type, boolean not_shown) {
        String data = "";
        if (getCrmSignature() != null) {
            Map<String, String> params = new HashMap<>();
            params.put(Constants.EventParameter.PLATFORM_ID.getId(), "3");
            params.put(Constants.EventParameter.PLATFORM_USER_ID.getId(), this.pUid);
            params.put(Constants.EventParameter.APP_ID.getId(), "" + this.appId);
            params.put(Constants.EventParameter.APP_USER_ID.getId(), this.appUid);
            params.put(Constants.EventParameter.LOCALE.getId(), Utils.getUserLocale());
            params.put(Constants.EventParameter.TYPE.getId(), type.toString());
            if (not_shown) {
                params.put(Constants.EventParameter.NOT_SHOWN.getId(), "true");
            }
            String url = getHost(Constants.Service.CRM, this.env) + Constants.CRM_CUSTOMIZER_API + AMBHelper.getSignedQueryURL(params, getCrmSignature().getKey());
            HttpResult r = new AMBHttpClient().httpGet(url, 5000, "Calling Customizer");
            if (r.getStatusCode() != 200) {
                if (logEnabled) {
                    Log.e(TAG, "Error occurred calling the customizer API: " + r.getBody());
                }
                return "";
            }
            data = r.getBody();
        } else if (logEnabled) {
            Log.e(TAG, "No custom content since unable to get CRM Signature");
        }
        return data;
    }

    protected CRMSignature getCrmSignature() {
        if (this.crmSignature == null || this.crmSignature.hasExprired()) {
            try {
                Map<String, String> params = new HashMap<>();
                params.put(Constants.EventParameter.PLATFORM_ID.getId(), "3");
                params.put(Constants.EventParameter.PLATFORM_USER_ID.getId(), this.pUid);
                params.put(Constants.EventParameter.APP_ID.getId(), "" + this.appId);
                params.put(Constants.EventParameter.APP_USER_ID.getId(), this.appUid);
                String url = getProtocol() + getHost(Constants.Service.CRM, this.env) + Constants.CRM_RENEW_SESSION_API + ServletRequest.TARGET_SEPARATOR + AMBHelper.getQueryURLFromParams(params);
                HttpResult r = new AMBHttpClient().httpGet(url, 5000, "Renewing Session");
                if (r.getStatusCode() != 200) {
                    if (!logEnabled) {
                        return null;
                    }
                    Log.e(TAG, "Error occurred getting the CRM Signature: " + r.getBody());
                    return null;
                }
                JSONObject renewResp = new JSONObject(r.getBody());
                this.crmSignature = new CRMSignature(renewResp.getString(GetAccountInformation.ELEMENT_KEY), renewResp.getInt("ttl"));
            } catch (Exception e) {
                if (!logEnabled) {
                    return null;
                }
                Log.e(TAG, "Error occured while getting the CRM Signature, Cause:" + e.getMessage(), e);
                return null;
            }
        }
        return this.crmSignature;
    }

    public void destroy() {
        stopStoreThread();
        stopFedEnqueueThread();
        this.eventSender.stopEventSender();
        this.fedJobsProcessor.stopProcessor();
        aMB = null;
    }

    public String getProtocol() {
        return this.isHttps ? Constants.HTTPS : Constants.HTTP;
    }

    private void startEventSenderThread() {
        this.eventSender = new CRMEventSender();
        this.eventSender.start();
    }

    private void startFederalJobsProcessor() {
        this.fedJobsProcessor = new FederalJobsProcessor();
        this.fedJobsProcessor.start();
    }

    private void startStoreThread() {
        this.storeCRMEventHandlerThread = new HandlerThread("Store-Thread");
        this.storeCRMEventHandlerThread.start();
        this.storeCRMHandler = new Handler(this.storeCRMEventHandlerThread.getLooper());
    }

    private void startFedEnqueueThread() {
        this.enqueuFedEventHandlerThread = new HandlerThread("Federal-Enqueue-Thread");
        this.enqueuFedEventHandlerThread.start();
        this.enqueueFedHandler = new Handler(this.enqueuFedEventHandlerThread.getLooper());
    }

    private void stopStoreThread() {
        this.storeCRMHandler.post(new Runnable() { // from class: com.dchoc.amagicbox.AMagicBox.1
            @Override // java.lang.Runnable
            public void run() {
            return;
        }

        private void runUnused() {
                if (AMagicBox.logEnabled) {
                    Log.i(AMagicBox.TAG, AMagicBox.this.storeCRMEventHandlerThread.getName() + " is quitting..");
                }
                AMagicBox.this.storeCRMEventHandlerThread.quit();
            }
        });
    }

    private void stopFedEnqueueThread() {
        this.enqueueFedHandler.post(new Runnable() { // from class: com.dchoc.amagicbox.AMagicBox.2
            @Override // java.lang.Runnable
            public void run() {
            return;
        }

        private void runUnused() {
                if (AMagicBox.logEnabled) {
                    Log.i(AMagicBox.TAG, AMagicBox.this.enqueuFedEventHandlerThread.getName() + " is quitting..");
                }
                AMagicBox.this.enqueuFedEventHandlerThread.quit();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String getHost(Constants.Service service, Constants.Env env) {
        switch (service) {
            case CRM:
                switch (env) {
                    case DEV:
                        return "crm-dev.digitalchocolate.com";
                    case STAGE:
                        return "crm-stage.digitalchocolate.com";
                    case PROD:
                        return "crm.digitalchocolate.com";
                }
            case FEDERAL:
                switch (env) {
                    case DEV:
                        return "federaldev.digitalchocolate.com";
                    case STAGE:
                        return "federalstage.digitalchocolate.com";
                    case PROD:
                        return "federal.digitalchocolate.com";
                }
        }
        if (logEnabled) {
            Log.e(TAG, " Host can't be determined for the given service[" + service + "], env [" + env + "]");
        }
        return null;
    }

    private class CRMEventSender extends Thread {
        private static final String EVENTS_PARAM = "events";
        private static final int timeDelay4Polling = 30000;
        private boolean isAlive = true;
        private boolean isSending;
        private long lastTimeChecked;
        private String url;

        public CRMEventSender() {
            this.lastTimeChecked = -1L;
            setName("Event-Sender");
            this.lastTimeChecked = System.currentTimeMillis();
            this.url = AMagicBox.this.getProtocol() + AMagicBox.getHost(Constants.Service.CRM, AMagicBox.this.env) + Constants.CRM_TRACK_API;
            this.isSending = false;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            return;
        }

        private void runUnused() {
            while (this.isAlive) {
                try {
                    if (!this.isSending) {
                        long now = System.currentTimeMillis();
                        int queueSize = AMagicBox.this.eventsQueue.size();
                        if (AMagicBox.logEnabled) {
                            Log.v(AMagicBox.TAG, "timeDiff: " + ((now - this.lastTimeChecked) / 1000) + "s; eventsQueue.size:" + queueSize);
                        }
                        if (queueSize >= AMagicBox.maxBatchSize || now - this.lastTimeChecked >= AMagicBox.maxBatchDelay) {
                            this.lastTimeChecked = now;
                            if (queueSize > 0 && Utils.isConnected(AMagicBox.this.ctx)) {
                                doSendEvents();
                            }
                        }
                    }
                    Thread.sleep(30000L);
                } catch (Exception e) {
                    if (AMagicBox.logEnabled) {
                        Log.i(AMagicBox.TAG, getName() + " might have been shutdown..");
                    }
                }
            }
            if (!this.isAlive && AMagicBox.logEnabled) {
                Log.i(AMagicBox.TAG, getName() + " is quitting....");
            }
        }

        private void doSendEvents() {
            if (AMagicBox.logEnabled) {
                Log.i(AMagicBox.TAG, "About to send events.....");
            }
            this.isSending = true;
            List<Event> eventBatch = null;
            String eventsStr = null;
            try {
                try {
                    if (AMagicBox.this.getCrmSignature() == null) {
                        if (AMagicBox.logEnabled) {
                            Log.w(AMagicBox.TAG, "Unable to get CRMSignature, so no events are not sent ATM, retrying after 30 secs");
                        }
                        if (0 != 0 && eventBatch.size() > 0) {
                            AMagicBox.this.eventsQueue.deleteBatch();
                        }
                        this.isSending = false;
                        return;
                    }
                    int offset = AMagicBox.this.getOffsetTime();
                    List<Event> eventBatch2 = AMagicBox.this.eventsQueue.peekBatch();
                    JSONArray jsonEvents = new JSONArray();
                    for (Event event : eventBatch2) {
                        JSONObject jsonParams = new JSONObject(event.getParams());
                        int ts = event.getTimestamp() + offset;
                        jsonParams.put(Constants.EventParameter.TIME_STAMP.getId(), "" + ts);
                        jsonParams.put(Constants.EventParameter.CLIENT.getId(), String.format("%s_%s", Build.MANUFACTURER, Build.DEVICE));
                        jsonParams.put(Constants.EventParameter.SIG.getId(), AMBHelper.generateHash(jsonParams, AMagicBox.this.crmSignature.getKey()));
                        jsonEvents.put(jsonParams);
                    }
                    if (jsonEvents.length() > 0) {
                        JSONObject jsonEventsArray = new JSONObject();
                        jsonEventsArray.put(EVENTS_PARAM, jsonEvents);
                        eventsStr = jsonEventsArray.toString();
                    }
                    if (eventsStr != null) {
                        for (int retry = 1; retry <= AMagicBox.maxTrackAttempts; retry++) {
                            HttpResult result = new AMBHttpClient().httpPost(this.url, eventsStr, AMBHttpClient.CONTENT_TYPE_JSON, 5000, "sending batch events");
                            if (result.getStatusCode() == 200) {
                                if (!AMagicBox.logEnabled) {
                                    break;
                                }
                                Log.i(AMagicBox.TAG, String.format("Events successfully sent to %s the response is %s", this.url, result.getBody()));
                                break;
                            } else if (result.getStatusCode() >= 400 && result.getStatusCode() < 500) {
                                if (!AMagicBox.logEnabled) {
                                    break;
                                }
                                Log.e(AMagicBox.TAG, String.format("%s sent response code %s, so giving up..", this.url, Integer.valueOf(result.getStatusCode())));
                                break;
                            } else {
                                if (AMagicBox.logEnabled) {
                                    Log.e(AMagicBox.TAG, String.format("%s sent response code %s, so retrying after %s seconds..", this.url, Integer.valueOf(result.getStatusCode()), Integer.valueOf(AMagicBox.minRetryDelay / 1000)));
                                }
                                Thread.sleep(AMagicBox.minRetryDelay);
                                if (AMagicBox.logEnabled) {
                                    Log.i(AMagicBox.TAG, "About to retry attepmt [" + retry + "]");
                                }
                            }
                        }
                    }
                    if (eventBatch2 != null && eventBatch2.size() > 0) {
                        AMagicBox.this.eventsQueue.deleteBatch();
                    }
                    this.isSending = false;
                } catch (Exception e) {
                    if (AMagicBox.logEnabled) {
                        Log.e(AMagicBox.TAG, "Error occured :" + e, e);
                    }
                    if (0 != 0 && eventBatch.size() > 0) {
                        AMagicBox.this.eventsQueue.deleteBatch();
                    }
                    this.isSending = false;
                }
            } catch (Throwable th) {
                if (0 != 0 && eventBatch.size() > 0) {
                    AMagicBox.this.eventsQueue.deleteBatch();
                }
                this.isSending = false;
                throw th;
            }
        }

        public void stopEventSender() {
            this.isAlive = false;
        }
    }

    private class FederalJobsProcessor extends Thread {
        private static final int timeDelay4Polling = 30000;
        private FederalConfig federalConfig;
        private boolean isAlive = true;
        private boolean isSending;

        public FederalJobsProcessor() {
            setName("Federal-Jobs-Processor");
            this.isSending = false;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            return;
        }

        private void runUnused() {
            while (this.isAlive) {
                try {
                    if (!this.isSending) {
                        if (Utils.isConnected(AMagicBox.this.ctx)) {
                            try {
                                this.isSending = true;
                                if (getFederalConfiguration() != null) {
                                    FederalJob fedJob = (FederalJob) AMagicBox.this.federalQueue.take();
                                    switch (fedJob.getCommand()) {
                                        case START_SESSION:
                                            sendSessionStarted(fedJob.getJsonInput());
                                            break;
                                        case TRACK_PURCHASE:
                                            sendPurchase(fedJob.getJsonInput());
                                            break;
                                    }
                                }
                                this.isSending = false;
                            } catch (Throwable th) {
                                this.isSending = false;
                                throw th;
                            }
                        } else {
                            if (AMagicBox.logEnabled) {
                                Log.v(AMagicBox.TAG, "No internet connectivity, so sleeping for 30 seconds ");
                            }
                            Thread.sleep(30000L);
                        }
                    }
                } catch (Exception e) {
                    if (AMagicBox.logEnabled) {
                        Log.i(AMagicBox.TAG, getName() + " might have been shutdown..");
                    }
                }
            }
            if (!this.isAlive && AMagicBox.logEnabled) {
                Log.i(AMagicBox.TAG, getName() + " is quitting....");
            }
        }

        private void sendSessionStarted(String sessionStartJson) {
            if (AMagicBox.logEnabled) {
                Log.i(AMagicBox.TAG, "About to send federal session started event.....");
            }
            try {
                JSONObject sessionStartEvent = new JSONObject(sessionStartJson);
                int ts = Integer.parseInt(sessionStartEvent.getString(Constants.FedEventParameter.STARTED_AT.getId()));
                sessionStartEvent.put(Constants.FedEventParameter.AD_ID.getId(), AMagicBox.this.pUid);
                sessionStartEvent.put(Constants.FedEventParameter.GAME_ID.getId(), this.federalConfig.getGameId());
                sessionStartEvent.put(Constants.FedEventParameter.STARTED_AT.getId(), AMagicBox.this.getOffsetTime() + ts);
                sessionStartEvent.put(Constants.FedEventParameter.HASH.getId(), AMBHelper.generateHash(sessionStartEvent, this.federalConfig.getKey()));
                String url = AMagicBox.this.getProtocol() + AMagicBox.getHost(Constants.Service.FEDERAL, AMagicBox.this.env) + Constants.FED_START_SESSION;
                HttpResult result = new AMBHttpClient().httpPost(url, sessionStartEvent.toString(), AMBHttpClient.CONTENT_TYPE_JSON, 5000, "start federal session");
                if (AMagicBox.logEnabled) {
                    Log.i(AMagicBox.TAG, result.toString());
                }
            } catch (Exception e) {
                if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, "Error in sendSessionStarted cause: " + e.getMessage(), e);
                }
            }
        }

        private void sendPurchase(String purchaseEventJson) {
            if (AMagicBox.logEnabled) {
                Log.i(AMagicBox.TAG, "About to send federal event.....");
            }
            try {
                JSONObject purchaseEvent = new JSONObject(purchaseEventJson);
                int ts = Integer.parseInt(purchaseEvent.getString(Constants.FedEventParameter.CREATED_AT.getId()));
                purchaseEvent.put(Constants.FedEventParameter.GAME_ID.getId(), this.federalConfig.getGameId());
                purchaseEvent.put(Constants.FedEventParameter.CREATED_AT.getId(), AMagicBox.this.getOffsetTime() + ts);
                purchaseEvent.put(Constants.FedEventParameter.HASH.getId(), AMBHelper.generateHash(purchaseEvent, this.federalConfig.getKey()));
                String url = AMagicBox.this.getProtocol() + AMagicBox.getHost(Constants.Service.FEDERAL, AMagicBox.this.env) + Constants.FED_TRACK_PURCHASE;
                HttpResult result = new AMBHttpClient().httpPost(url, purchaseEvent.toString(), AMBHttpClient.CONTENT_TYPE_JSON, 5000, "sending Federal event");
                String status = "-1";
                try {
                    JSONObject jsObject = new JSONObject(result.getBody());
                    status = jsObject.getString("retc");
                } catch (JSONException e) {
                }
                if (result.getStatusCode() == 200) {
                    if (status.equals(AppEventsConstants.EVENT_PARAM_VALUE_NO)) {
                        if (AMagicBox.logEnabled) {
                            Log.i(AMagicBox.TAG, String.format("Events successfully sent to %s the response is %s", url, result.getBody()));
                            return;
                        }
                        return;
                    } else {
                        if (AMagicBox.logEnabled) {
                            Log.e(AMagicBox.TAG, String.format("Server %s failed to process the data, response is : %s", url, result.getBody()));
                            return;
                        }
                        return;
                    }
                }
                if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, String.format("%s sent response code %s, so giving up..", url, Integer.valueOf(result.getStatusCode())));
                }
            } catch (Exception e2) {
                if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, "Error occured :" + e2, e2);
                }
            }
        }

        private FederalConfig getFederalConfiguration() {
            if (this.federalConfig == null) {
                try {
                    JSONObject getConfigEvent = new JSONObject();
                    getConfigEvent.put(Constants.FedEventParameter.CRM_PROJ_ID.getId(), Integer.parseInt(AMagicBox.this.appId));
                    String url = Constants.HTTPS + AMagicBox.getHost(Constants.Service.FEDERAL, AMagicBox.this.env) + Constants.FED_TRACK_CONFIG;
                    HttpResult result = new AMBHttpClient().httpPost(url, getConfigEvent.toString(), AMBHttpClient.CONTENT_TYPE_JSON, 5000, "get_mobile_tracking_config");
                    if (AMagicBox.logEnabled) {
                        Log.i(AMagicBox.TAG, result.toString());
                    }
                    JSONObject jsonResp = new JSONObject(result.getBody());
                    this.federalConfig = new FederalConfig();
                    this.federalConfig.setGameId(jsonResp.getString(Constants.FedEventParameter.GAME_ID.getId()));
                    this.federalConfig.setCurrencyId(jsonResp.getString(Constants.FedEventParameter.CURRENCY_ID.getId()));
                    this.federalConfig.setKey(jsonResp.getString(Constants.FedEventParameter.KEY.getId()));
                } catch (Exception e) {
                    if (AMagicBox.logEnabled) {
                        Log.e(AMagicBox.TAG, "Failed to make startSessionInFederal cause: " + e, e);
                    }
                }
            }
            return this.federalConfig;
        }

        public void stopProcessor() {
            this.isAlive = false;
        }
    }

    private class CRMConfigChecker implements Runnable {
        private CRMConfigChecker() {
        }

        @Override // java.lang.Runnable
        public void run() {
            return;
        }

        private void runUnused() {
            String url = AMagicBox.this.getProtocol() + AMagicBox.getHost(Constants.Service.CRM, AMagicBox.this.env) + Constants.CRM_CONFIG_API;
            HttpResult resp = new AMBHttpClient().httpGet(url, 5000, "CRM Config check");
            if (resp.getStatusCode() == 200) {
                String r = resp.getBody();
                try {
                    JSONObject cfg = new JSONObject(r);
                    int unused = AMagicBox.maxBatchDelay = cfg.getInt("max_batch_delay") * 1000;
                    int unused2 = AMagicBox.maxBatchSize = cfg.getInt("max_batch_size");
                    int unused3 = AMagicBox.minRetryDelay = cfg.getInt("min_retry_delay") * 1000;
                    int unused4 = AMagicBox.maxTrackAttempts = cfg.getInt("max_track_attempts");
                    if (AMagicBox.logEnabled) {
                        Log.d(AMagicBox.TAG, "CRM config received from server: max_track_attempts: " + cfg.getInt("max_track_attempts") + ", min_retry_delay: " + (cfg.getInt("min_retry_delay") * 1000) + ", max_batch_delay: " + (cfg.getInt("max_batch_delay") * 1000) + ", max_batch_size: " + cfg.getInt("max_batch_size"));
                    }
                    if (AMagicBox.logEnabled) {
                        Log.d(AMagicBox.TAG, "Completed checking for preferred CRM config.");
                    }
                } catch (Throwable ex) {
                    if (AMagicBox.logEnabled) {
                        Log.e(AMagicBox.TAG, "Failed to parse response from " + url + ": " + r, ex);
                    }
                }
            }
        }
    }

    private void setHasGoodOffsetNOffsetTime() {
        int sts = 0;
        String url = getProtocol() + getHost(Constants.Service.FEDERAL, this.env) + Constants.FED_TIME_API;
        HttpResult resp = new AMBHttpClient().httpGet(url, 5000, "Get time from Federal");
        if (resp.getStatusCode() != 200) {
            this.hasGoodOffset = false;
            return;
        }
        try {
            sts = Integer.parseInt(resp.getBody());
        } catch (NumberFormatException e) {
        }
        if (sts == 0) {
            if (logEnabled) {
                Log.d(TAG, "Failed to recieve proper time from federal");
            }
            this.hasGoodOffset = false;
        } else {
            int ccts = (int) (System.currentTimeMillis() / 1000);
            this.offsetTime = sts - ccts;
            this.hasGoodOffset = true;
            if (logEnabled) {
                Log.d(TAG, "Time recieved from federal is " + sts + " and current-client time is " + ccts + ", hence offsetTime is " + this.offsetTime);
            }
        }
    }

    protected synchronized int getOffsetTime() {
        if (!this.hasGoodOffset && Utils.isConnected(this.ctx)) {
            setHasGoodOffsetNOffsetTime();
        }
        return this.offsetTime;
    }

    private class StoreCRMEventTask implements Runnable {
        private Event evt;

        public StoreCRMEventTask(Event evt) {
            this.evt = evt;
        }

        @Override // java.lang.Runnable
        public void run() {
            return;
        }

        private void runUnused() {
            try {
                AMagicBox.this.eventsQueue.enqueue(this.evt);
                if (AMagicBox.logEnabled) {
                    Log.v(AMagicBox.TAG, "Stored CRM event -> " + this.evt);
                }
            } catch (Exception e) {
                Log.e(AMagicBox.TAG, e.getMessage(), e);
            }
        }
    }

    private class EnQueueFederalJobTask implements Runnable {
        private FederalJob fedJob;

        public EnQueueFederalJobTask(FederalJob fedJob) {
            this.fedJob = fedJob;
        }

        @Override // java.lang.Runnable
        public void run() {
            return;
        }

        private void runUnused() {
            try {
                AMagicBox.this.federalQueue.offer(this.fedJob);
                if (AMagicBox.logEnabled) {
                    Log.v(AMagicBox.TAG, "Queued Federal job -> " + this.fedJob);
                }
            } catch (Exception e) {
                Log.e(AMagicBox.TAG, e.getMessage(), e);
            }
        }
    }
}
