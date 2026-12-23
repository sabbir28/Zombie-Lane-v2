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

    /* JADX INFO: renamed from: com.dchoc.amagicbox.AMagicBox$3, reason: invalid class name */
    static /* synthetic */ class AnonymousClass3 {
        static final /* synthetic */ int[] $SwitchMap$com$dchoc$amagicbox$FederalJob$Command = new int[FederalJob.Command.values().length];

        static {
            try {
                $SwitchMap$com$dchoc$amagicbox$FederalJob$Command[FederalJob.Command.START_SESSION.ordinal()] = 1;
            } catch (NoSuchFieldError e) {
            }
            try {
                $SwitchMap$com$dchoc$amagicbox$FederalJob$Command[FederalJob.Command.TRACK_PURCHASE.ordinal()] = 2;
            } catch (NoSuchFieldError e2) {
            }
            $SwitchMap$com$dchoc$amagicbox$Constants$Service = new int[Constants.Service.values().length];
            try {
                $SwitchMap$com$dchoc$amagicbox$Constants$Service[Constants.Service.CRM.ordinal()] = 1;
            } catch (NoSuchFieldError e3) {
            }
            try {
                $SwitchMap$com$dchoc$amagicbox$Constants$Service[Constants.Service.FEDERAL.ordinal()] = 2;
            } catch (NoSuchFieldError e4) {
            }
            $SwitchMap$com$dchoc$amagicbox$Constants$Env = new int[Constants.Env.values().length];
            try {
                $SwitchMap$com$dchoc$amagicbox$Constants$Env[Constants.Env.DEV.ordinal()] = 1;
            } catch (NoSuchFieldError e5) {
            }
            try {
                $SwitchMap$com$dchoc$amagicbox$Constants$Env[Constants.Env.STAGE.ordinal()] = 2;
            } catch (NoSuchFieldError e6) {
            }
            try {
                $SwitchMap$com$dchoc$amagicbox$Constants$Env[Constants.Env.PROD.ordinal()] = 3;
            } catch (NoSuchFieldError e7) {
            }
        }
    }

    private class CRMConfigChecker implements Runnable {
        private CRMConfigChecker() {
        }

        @Override // java.lang.Runnable
        public void run() {
            String str = AMagicBox.this.getProtocol() + AMagicBox.getHost(Constants.Service.CRM, AMagicBox.this.env) + Constants.CRM_CONFIG_API;
            HttpResult httpResultHttpGet = new AMBHttpClient().httpGet(str, 5000, "CRM Config check");
            if (httpResultHttpGet.getStatusCode() != 200) {
                return;
            }
            String body = httpResultHttpGet.getBody();
            try {
                JSONObject jSONObject = new JSONObject(body);
                int unused = AMagicBox.maxBatchDelay = jSONObject.getInt("max_batch_delay") * 1000;
                int unused2 = AMagicBox.maxBatchSize = jSONObject.getInt("max_batch_size");
                int unused3 = AMagicBox.minRetryDelay = jSONObject.getInt("min_retry_delay") * 1000;
                int unused4 = AMagicBox.maxTrackAttempts = jSONObject.getInt("max_track_attempts");
                if (AMagicBox.logEnabled) {
                    Log.d(AMagicBox.TAG, "CRM config received from server: max_track_attempts: " + jSONObject.getInt("max_track_attempts") + ", min_retry_delay: " + (jSONObject.getInt("min_retry_delay") * 1000) + ", max_batch_delay: " + (jSONObject.getInt("max_batch_delay") * 1000) + ", max_batch_size: " + jSONObject.getInt("max_batch_size"));
                }
                if (AMagicBox.logEnabled) {
                    Log.d(AMagicBox.TAG, "Completed checking for preferred CRM config.");
                }
            } catch (Throwable th) {
                if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, "Failed to parse response from " + str + ": " + body, th);
                }
            }
        }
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

        private void doSendEvents() {
            if (AMagicBox.logEnabled) {
                Log.i(AMagicBox.TAG, "About to send events.....");
            }
            this.isSending = true;
            List list = null;
            String string = null;
            try {
                try {
                    if (AMagicBox.this.getCrmSignature() == null) {
                        if (AMagicBox.logEnabled) {
                            Log.w(AMagicBox.TAG, "Unable to get CRMSignature, so no events are not sent ATM, retrying after 30 secs");
                        }
                        if (0 != 0 && list.size() > 0) {
                            AMagicBox.this.eventsQueue.deleteBatch();
                        }
                        this.isSending = false;
                        return;
                    }
                    int offsetTime = AMagicBox.this.getOffsetTime();
                    List<Event> listPeekBatch = AMagicBox.this.eventsQueue.peekBatch();
                    JSONArray jSONArray = new JSONArray();
                    for (Event event : listPeekBatch) {
                        JSONObject jSONObject = new JSONObject(event.getParams());
                        jSONObject.put(Constants.EventParameter.TIME_STAMP.getId(), "" + (event.getTimestamp() + offsetTime));
                        jSONObject.put(Constants.EventParameter.CLIENT.getId(), String.format("%s_%s", Build.MANUFACTURER, Build.DEVICE));
                        jSONObject.put(Constants.EventParameter.SIG.getId(), AMBHelper.generateHash(jSONObject, AMagicBox.this.crmSignature.getKey()));
                        jSONArray.put(jSONObject);
                    }
                    if (jSONArray.length() > 0) {
                        JSONObject jSONObject2 = new JSONObject();
                        jSONObject2.put(EVENTS_PARAM, jSONArray);
                        string = jSONObject2.toString();
                    }
                    if (string != null) {
                        for (int i = 1; i <= AMagicBox.maxTrackAttempts; i++) {
                            HttpResult httpResultHttpPost = new AMBHttpClient().httpPost(this.url, string, AMBHttpClient.CONTENT_TYPE_JSON, 5000, "sending batch events");
                            if (httpResultHttpPost.getStatusCode() == 200) {
                                if (!AMagicBox.logEnabled) {
                                    break;
                                }
                                Log.i(AMagicBox.TAG, String.format("Events successfully sent to %s the response is %s", this.url, httpResultHttpPost.getBody()));
                                break;
                            } else if (httpResultHttpPost.getStatusCode() >= 400 && httpResultHttpPost.getStatusCode() < 500) {
                                if (!AMagicBox.logEnabled) {
                                    break;
                                }
                                Log.e(AMagicBox.TAG, String.format("%s sent response code %s, so giving up..", this.url, Integer.valueOf(httpResultHttpPost.getStatusCode())));
                                break;
                            } else {
                                if (AMagicBox.logEnabled) {
                                    Log.e(AMagicBox.TAG, String.format("%s sent response code %s, so retrying after %s seconds..", this.url, Integer.valueOf(httpResultHttpPost.getStatusCode()), Integer.valueOf(AMagicBox.minRetryDelay / 1000)));
                                }
                                Thread.sleep(AMagicBox.minRetryDelay);
                                if (AMagicBox.logEnabled) {
                                    Log.i(AMagicBox.TAG, "About to retry attepmt [" + i + "]");
                                }
                            }
                        }
                    }
                    if (listPeekBatch != null && listPeekBatch.size() > 0) {
                        AMagicBox.this.eventsQueue.deleteBatch();
                    }
                    this.isSending = false;
                } catch (Exception e) {
                    if (AMagicBox.logEnabled) {
                        Log.e(AMagicBox.TAG, "Error occured :" + e, e);
                    }
                    if (0 != 0 && list.size() > 0) {
                        AMagicBox.this.eventsQueue.deleteBatch();
                    }
                    this.isSending = false;
                }
            } catch (Throwable th) {
                if (0 != 0 && list.size() > 0) {
                    AMagicBox.this.eventsQueue.deleteBatch();
                }
                this.isSending = false;
                throw th;
            }
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            while (this.isAlive) {
                try {
                    if (!this.isSending) {
                        long jCurrentTimeMillis = System.currentTimeMillis();
                        int size = AMagicBox.this.eventsQueue.size();
                        if (AMagicBox.logEnabled) {
                            Log.v(AMagicBox.TAG, "timeDiff: " + ((jCurrentTimeMillis - this.lastTimeChecked) / 1000) + "s; eventsQueue.size:" + size);
                        }
                        if (size >= AMagicBox.maxBatchSize || jCurrentTimeMillis - this.lastTimeChecked >= AMagicBox.maxBatchDelay) {
                            this.lastTimeChecked = jCurrentTimeMillis;
                            if (size > 0 && Utils.isConnected(AMagicBox.this.ctx)) {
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
            if (this.isAlive || !AMagicBox.logEnabled) {
                return;
            }
            Log.i(AMagicBox.TAG, getName() + " is quitting....");
        }

        public void stopEventSender() {
            this.isAlive = false;
        }
    }

    private class EnQueueFederalJobTask implements Runnable {
        private FederalJob fedJob;

        public EnQueueFederalJobTask(FederalJob federalJob) {
            this.fedJob = federalJob;
        }

        @Override // java.lang.Runnable
        public void run() {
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

    private class FederalJobsProcessor extends Thread {
        private static final int timeDelay4Polling = 30000;
        private FederalConfig federalConfig;
        private boolean isAlive = true;
        private boolean isSending;

        public FederalJobsProcessor() {
            setName("Federal-Jobs-Processor");
            this.isSending = false;
        }

        private FederalConfig getFederalConfiguration() {
            if (this.federalConfig == null) {
                try {
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put(Constants.FedEventParameter.CRM_PROJ_ID.getId(), Integer.parseInt(AMagicBox.this.appId));
                    HttpResult httpResultHttpPost = new AMBHttpClient().httpPost("http://" + AMagicBox.getHost(Constants.Service.FEDERAL, AMagicBox.this.env) + Constants.FED_TRACK_CONFIG, jSONObject.toString(), AMBHttpClient.CONTENT_TYPE_JSON, 5000, "get_mobile_tracking_config");
                    if (AMagicBox.logEnabled) {
                        Log.i(AMagicBox.TAG, httpResultHttpPost.toString());
                    }
                    JSONObject jSONObject2 = new JSONObject(httpResultHttpPost.getBody());
                    this.federalConfig = new FederalConfig();
                    this.federalConfig.setGameId(jSONObject2.getString(Constants.FedEventParameter.GAME_ID.getId()));
                    this.federalConfig.setCurrencyId(jSONObject2.getString(Constants.FedEventParameter.CURRENCY_ID.getId()));
                    this.federalConfig.setKey(jSONObject2.getString(Constants.FedEventParameter.KEY.getId()));
                } catch (Exception e) {
                    if (AMagicBox.logEnabled) {
                        Log.e(AMagicBox.TAG, "Failed to make startSessionInFederal cause: " + e, e);
                    }
                }
            }
            return this.federalConfig;
        }

        private void sendPurchase(String str) {
            if (AMagicBox.logEnabled) {
                Log.i(AMagicBox.TAG, "About to send federal event.....");
            }
            try {
                JSONObject jSONObject = new JSONObject(str);
                int i = Integer.parseInt(jSONObject.getString(Constants.FedEventParameter.CREATED_AT.getId()));
                jSONObject.put(Constants.FedEventParameter.GAME_ID.getId(), this.federalConfig.getGameId());
                jSONObject.put(Constants.FedEventParameter.CREATED_AT.getId(), AMagicBox.this.getOffsetTime() + i);
                jSONObject.put(Constants.FedEventParameter.HASH.getId(), AMBHelper.generateHash(jSONObject, this.federalConfig.getKey()));
                String str2 = AMagicBox.this.getProtocol() + AMagicBox.getHost(Constants.Service.FEDERAL, AMagicBox.this.env) + Constants.FED_TRACK_PURCHASE;
                HttpResult httpResultHttpPost = new AMBHttpClient().httpPost(str2, jSONObject.toString(), AMBHttpClient.CONTENT_TYPE_JSON, 5000, "sending Federal event");
                String string = "-1";
                try {
                    string = new JSONObject(httpResultHttpPost.getBody()).getString("retc");
                } catch (JSONException e) {
                }
                if (httpResultHttpPost.getStatusCode() != 200) {
                    if (AMagicBox.logEnabled) {
                        Log.e(AMagicBox.TAG, String.format("%s sent response code %s, so giving up..", str2, Integer.valueOf(httpResultHttpPost.getStatusCode())));
                    }
                } else if (string.equals(AppEventsConstants.EVENT_PARAM_VALUE_NO)) {
                    if (AMagicBox.logEnabled) {
                        Log.i(AMagicBox.TAG, String.format("Events successfully sent to %s the response is %s", str2, httpResultHttpPost.getBody()));
                    }
                } else if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, String.format("Server %s failed to process the data, response is : %s", str2, httpResultHttpPost.getBody()));
                }
            } catch (Exception e2) {
                if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, "Error occured :" + e2, e2);
                }
            }
        }

        private void sendSessionStarted(String str) {
            if (AMagicBox.logEnabled) {
                Log.i(AMagicBox.TAG, "About to send federal session started event.....");
            }
            try {
                JSONObject jSONObject = new JSONObject(str);
                int i = Integer.parseInt(jSONObject.getString(Constants.FedEventParameter.STARTED_AT.getId()));
                jSONObject.put(Constants.FedEventParameter.AD_ID.getId(), AMagicBox.this.pUid);
                jSONObject.put(Constants.FedEventParameter.GAME_ID.getId(), this.federalConfig.getGameId());
                jSONObject.put(Constants.FedEventParameter.STARTED_AT.getId(), AMagicBox.this.getOffsetTime() + i);
                jSONObject.put(Constants.FedEventParameter.HASH.getId(), AMBHelper.generateHash(jSONObject, this.federalConfig.getKey()));
                HttpResult httpResultHttpPost = new AMBHttpClient().httpPost(AMagicBox.this.getProtocol() + AMagicBox.getHost(Constants.Service.FEDERAL, AMagicBox.this.env) + Constants.FED_START_SESSION, jSONObject.toString(), AMBHttpClient.CONTENT_TYPE_JSON, 5000, "start federal session");
                if (AMagicBox.logEnabled) {
                    Log.i(AMagicBox.TAG, httpResultHttpPost.toString());
                }
            } catch (Exception e) {
                if (AMagicBox.logEnabled) {
                    Log.e(AMagicBox.TAG, "Error in sendSessionStarted cause: " + e.getMessage(), e);
                }
            }
        }

        /*  JADX ERROR: JadxRuntimeException in pass: BlockProcessor
            jadx.core.utils.exceptions.JadxRuntimeException: Found unreachable blocks
            	at jadx.core.dex.visitors.blocks.DominatorTree.sortBlocks(DominatorTree.java:34)
            	at jadx.core.dex.visitors.blocks.DominatorTree.compute(DominatorTree.java:24)
            	at jadx.core.dex.visitors.blocks.BlockProcessor.computeDominators(BlockProcessor.java:295)
            	at jadx.core.dex.visitors.blocks.BlockProcessor.processBlocksTree(BlockProcessor.java:56)
            	at jadx.core.dex.visitors.blocks.BlockProcessor.visit(BlockProcessor.java:50)
            */
        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            /*
                r5 = this;
                return
            L1:
                boolean r2 = r5.isAlive     // Catch: java.lang.Exception -> L3d
                if (r2 == 0) goto L5e
                boolean r2 = r5.isSending     // Catch: java.lang.Exception -> L3d
                if (r2 != 0) goto L1
                com.dchoc.amagicbox.AMagicBox r2 = com.dchoc.amagicbox.AMagicBox.this     // Catch: java.lang.Exception -> L3d
                android.content.Context r2 = com.dchoc.amagicbox.AMagicBox.access$800(r2)     // Catch: java.lang.Exception -> L3d
                boolean r2 = com.dchoc.amagicbox.Utils.isConnected(r2)     // Catch: java.lang.Exception -> L3d
                if (r2 == 0) goto L98
                r2 = 1
                r5.isSending = r2     // Catch: java.lang.Throwable -> L8b
                com.dchoc.amagicbox.FederalConfig r2 = r5.getFederalConfiguration()     // Catch: java.lang.Throwable -> L8b
                if (r2 == 0) goto L39
                com.dchoc.amagicbox.AMagicBox r2 = com.dchoc.amagicbox.AMagicBox.this     // Catch: java.lang.Throwable -> L8b
                java.util.concurrent.BlockingQueue r2 = com.dchoc.amagicbox.AMagicBox.access$1200(r2)     // Catch: java.lang.Throwable -> L8b
                java.lang.Object r1 = r2.take()     // Catch: java.lang.Throwable -> L8b
                com.dchoc.amagicbox.FederalJob r1 = (com.dchoc.amagicbox.FederalJob) r1     // Catch: java.lang.Throwable -> L8b
                int[] r2 = com.dchoc.amagicbox.AMagicBox.AnonymousClass3.$SwitchMap$com$dchoc$amagicbox$FederalJob$Command     // Catch: java.lang.Throwable -> L8b
                com.dchoc.amagicbox.FederalJob$Command r3 = r1.getCommand()     // Catch: java.lang.Throwable -> L8b
                int r3 = r3.ordinal()     // Catch: java.lang.Throwable -> L8b
                r2 = r2[r3]     // Catch: java.lang.Throwable -> L8b
                switch(r2) {
                    case 1: goto L83;
                    case 2: goto L90;
                    default: goto L39;
                }
            L39:
                r2 = 0
                r5.isSending = r2     // Catch: java.lang.Exception -> L3d
                goto L1
            L3d:
                r0 = move-exception
                boolean r2 = com.dchoc.amagicbox.AMagicBox.logEnabled
                if (r2 == 0) goto L5e
                java.lang.String r2 = "aMagicBox"
                java.lang.StringBuilder r3 = new java.lang.StringBuilder
                r3.<init>()
                java.lang.String r4 = r5.getName()
                java.lang.StringBuilder r3 = r3.append(r4)
                java.lang.String r4 = " might have been shutdown.."
                java.lang.StringBuilder r3 = r3.append(r4)
                java.lang.String r3 = r3.toString()
                android.util.Log.i(r2, r3)
            L5e:
                boolean r2 = r5.isAlive
                if (r2 != 0) goto L82
                boolean r2 = com.dchoc.amagicbox.AMagicBox.logEnabled
                if (r2 == 0) goto L82
                java.lang.String r2 = "aMagicBox"
                java.lang.StringBuilder r3 = new java.lang.StringBuilder
                r3.<init>()
                java.lang.String r4 = r5.getName()
                java.lang.StringBuilder r3 = r3.append(r4)
                java.lang.String r4 = " is quitting...."
                java.lang.StringBuilder r3 = r3.append(r4)
                java.lang.String r3 = r3.toString()
                android.util.Log.i(r2, r3)
            L82:
                return
            L83:
                java.lang.String r2 = r1.getJsonInput()     // Catch: java.lang.Throwable -> L8b
                r5.sendSessionStarted(r2)     // Catch: java.lang.Throwable -> L8b
                goto L39
            L8b:
                r2 = move-exception
                r3 = 0
                r5.isSending = r3     // Catch: java.lang.Exception -> L3d
                throw r2     // Catch: java.lang.Exception -> L3d
            L90:
                java.lang.String r2 = r1.getJsonInput()     // Catch: java.lang.Throwable -> L8b
                r5.sendPurchase(r2)     // Catch: java.lang.Throwable -> L8b
                goto L39
            L98:
                boolean r2 = com.dchoc.amagicbox.AMagicBox.logEnabled     // Catch: java.lang.Exception -> L3d
                if (r2 == 0) goto La3
                java.lang.String r2 = "aMagicBox"
                java.lang.String r3 = "No internet connectivity, so sleeping for 30 seconds "
                android.util.Log.v(r2, r3)     // Catch: java.lang.Exception -> L3d
            La3:
                r2 = 30000(0x7530, double:1.4822E-319)
                java.lang.Thread.sleep(r2)     // Catch: java.lang.Exception -> L3d
                goto L1
            */
            throw new UnsupportedOperationException("Method not decompiled: com.dchoc.amagicbox.AMagicBox.FederalJobsProcessor.run():void");
        }

        public void stopProcessor() {
            this.isAlive = false;
        }
    }

    private class StoreCRMEventTask implements Runnable {
        private Event evt;

        public StoreCRMEventTask(Event event) {
            this.evt = event;
        }

        @Override // java.lang.Runnable
        public void run() {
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

    private AMagicBox(Context context, String str, String str2, Constants.Env env, boolean z, CRMSession cRMSession) {
        if (context == null || Utils.isEmptyOrNull(str) || Utils.isEmptyOrNull(str2) || cRMSession == null) {
            throw new IllegalArgumentException(String.format("Invalid arguments: check pUid:%s, appId:%s, appUid:%s, crmSession:%s ", this.pUid, str, str2, cRMSession));
        }
        this.pUid = AMBHelper.getPUid(context);
        this.appId = str;
        this.appUid = str2;
        this.env = env;
        this.ctx = context;
        this.eventsQueue = new EventsQueue(this.ctx, maxBatchSize);
        this.federalQueue = new ArrayBlockingQueue(100);
        this.isHttps = z;
        startEventSenderThread();
        startFederalJobsProcessor();
        startStoreThread();
        startFedEnqueueThread();
        new Thread(new CRMConfigChecker()).start();
        trackCRMSessionStarted(cRMSession);
        startFederalSession();
    }

    static /* synthetic */ BlockingQueue access$1200(AMagicBox aMagicBox) {
        return aMagicBox.federalQueue;
    }

    static /* synthetic */ Context access$800(AMagicBox aMagicBox) {
        return aMagicBox.ctx;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String getHost(Constants.Service service, Constants.Env env) {
        switch (service) {
            case CRM:
                switch (env) {
                    case DEV:
                        return "crm-dev.digitalchocolate.online";
                    case STAGE:
                        return "crm-stage.digitalchocolate.online";
                    case PROD:
                        return "192.168.1.36:80";
                }
            case FEDERAL:
                switch (env) {
                    case DEV:
                        return "192.168.1.36:80";
                    case STAGE:
                        return "192.168.1.36:80";
                    case PROD:
                        return "192.168.1.36:80";
                }
        }
        if (logEnabled) {
            Log.e(TAG, " Host can't be determined for the given service[" + service + "], env [" + env + "]");
        }
        return null;
    }

    public static synchronized AMagicBox getInstance(Context context, String str, Constants.Env env, boolean z, CRMSession cRMSession) throws IllegalArgumentException {
        if (aMB == null) {
            aMB = new AMagicBox(context, str, AMBHelper.getAppUid(context), env, z, cRMSession);
        }
        return aMB;
    }

    public static synchronized AMagicBox getInstance(Context context, String str, String str2, Constants.Env env, boolean z, CRMSession cRMSession) throws IllegalArgumentException {
        if (aMB == null) {
            aMB = new AMagicBox(context, str, str2, env, z, cRMSession);
        }
        return aMB;
    }

    private void setHasGoodOffsetNOffsetTime() {
        int i = 0;
        HttpResult httpResultHttpGet = new AMBHttpClient().httpGet(getProtocol() + getHost(Constants.Service.FEDERAL, this.env) + Constants.FED_TIME_API, 5000, "Get time from Federal");
        if (httpResultHttpGet.getStatusCode() != 200) {
            this.hasGoodOffset = false;
            return;
        }
        try {
            i = Integer.parseInt(httpResultHttpGet.getBody());
        } catch (NumberFormatException e) {
        }
        if (i == 0) {
            if (logEnabled) {
                Log.d(TAG, "Failed to recieve proper time from federal");
            }
            this.hasGoodOffset = false;
        } else {
            int iCurrentTimeMillis = (int) (System.currentTimeMillis() / 1000);
            this.offsetTime = i - iCurrentTimeMillis;
            this.hasGoodOffset = true;
            if (logEnabled) {
                Log.d(TAG, "Time recieved from federal is " + i + " and current-client time is " + iCurrentTimeMillis + ", hence offsetTime is " + this.offsetTime);
            }
        }
    }

    private void startEventSenderThread() {
        this.eventSender = new CRMEventSender();
        this.eventSender.start();
    }

    private void startFedEnqueueThread() {
        this.enqueuFedEventHandlerThread = new HandlerThread("Federal-Enqueue-Thread");
        this.enqueuFedEventHandlerThread.start();
        this.enqueueFedHandler = new Handler(this.enqueuFedEventHandlerThread.getLooper());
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

    private void stopFedEnqueueThread() {
        this.enqueueFedHandler.post(new Runnable() { // from class: com.dchoc.amagicbox.AMagicBox.2
            @Override // java.lang.Runnable
            public void run() {
                if (AMagicBox.logEnabled) {
                    Log.i(AMagicBox.TAG, AMagicBox.this.enqueuFedEventHandlerThread.getName() + " is quitting..");
                }
                AMagicBox.this.enqueuFedEventHandlerThread.quit();
            }
        });
    }

    private void stopStoreThread() {
        this.storeCRMHandler.post(new Runnable() { // from class: com.dchoc.amagicbox.AMagicBox.1
            @Override // java.lang.Runnable
            public void run() {
                if (AMagicBox.logEnabled) {
                    Log.i(AMagicBox.TAG, AMagicBox.this.storeCRMEventHandlerThread.getName() + " is quitting..");
                }
                AMagicBox.this.storeCRMEventHandlerThread.quit();
            }
        });
    }

    public void destroy() {
        stopStoreThread();
        stopFedEnqueueThread();
        this.eventSender.stopEventSender();
        this.fedJobsProcessor.stopProcessor();
        aMB = null;
    }

    protected CRMSignature getCrmSignature() {
        if (this.crmSignature == null || this.crmSignature.hasExprired()) {
            try {
                HashMap map = new HashMap();
                map.put(Constants.EventParameter.PLATFORM_ID.getId(), "3");
                map.put(Constants.EventParameter.PLATFORM_USER_ID.getId(), this.pUid);
                map.put(Constants.EventParameter.APP_ID.getId(), "" + this.appId);
                map.put(Constants.EventParameter.APP_USER_ID.getId(), this.appUid);
                HttpResult httpResultHttpGet = new AMBHttpClient().httpGet(getProtocol() + getHost(Constants.Service.CRM, this.env) + Constants.CRM_RENEW_SESSION_API + ServletRequest.TARGET_SEPARATOR + AMBHelper.getQueryURLFromParams(map), 5000, "Renewing Session");
                if (httpResultHttpGet.getStatusCode() != 200) {
                    if (!logEnabled) {
                        return null;
                    }
                    Log.e(TAG, "Error occurred getting the CRM Signature: " + httpResultHttpGet.getBody());
                    return null;
                }
                JSONObject jSONObject = new JSONObject(httpResultHttpGet.getBody());
                this.crmSignature = new CRMSignature(jSONObject.getString(GetAccountInformation.ELEMENT_KEY), jSONObject.getInt("ttl"));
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

    protected String getCustomizerData(Constants.ContentType contentType, boolean z) {
        String body = "";
        if (getCrmSignature() != null) {
            HashMap map = new HashMap();
            map.put(Constants.EventParameter.PLATFORM_ID.getId(), "3");
            map.put(Constants.EventParameter.PLATFORM_USER_ID.getId(), this.pUid);
            map.put(Constants.EventParameter.APP_ID.getId(), "" + this.appId);
            map.put(Constants.EventParameter.APP_USER_ID.getId(), this.appUid);
            map.put(Constants.EventParameter.LOCALE.getId(), Utils.getUserLocale());
            map.put(Constants.EventParameter.TYPE.getId(), contentType.toString());
            if (z) {
                map.put(Constants.EventParameter.NOT_SHOWN.getId(), "true");
            }
            HttpResult httpResultHttpGet = new AMBHttpClient().httpGet(getHost(Constants.Service.CRM, this.env) + Constants.CRM_CUSTOMIZER_API + AMBHelper.getSignedQueryURL(map, getCrmSignature().getKey()), 5000, "Calling Customizer");
            if (httpResultHttpGet.getStatusCode() != 200) {
                if (logEnabled) {
                    Log.e(TAG, "Error occurred calling the customizer API: " + httpResultHttpGet.getBody());
                }
                return "";
            }
            body = httpResultHttpGet.getBody();
        } else if (logEnabled) {
            Log.e(TAG, "No custom content since unable to get CRM Signature");
        }
        return body;
    }

    protected synchronized int getOffsetTime() {
        if (!this.hasGoodOffset && Utils.isConnected(this.ctx)) {
            setHasGoodOffsetNOffsetTime();
        }
        return this.offsetTime;
    }

    public String getProtocol() {
        return this.isHttps ? "http://" : "http://";
    }

    protected void startFederalSession() {
        int iCurrentTimeMillis = ((int) System.currentTimeMillis()) / 1000;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(Constants.FedEventParameter.STARTED_AT.getId(), iCurrentTimeMillis);
            FederalJob federalJob = new FederalJob();
            federalJob.setCommand(FederalJob.Command.START_SESSION);
            federalJob.setJsonInput(jSONObject.toString());
            this.enqueueFedHandler.post(new EnQueueFederalJobTask(federalJob));
        } catch (Exception e) {
            if (logEnabled) {
                Log.e(TAG, "ERROR in startFederalSession() cause: " + e, e);
            }
        }
    }

    public void trackAppInstalled(Map<Constants.EventParameter, String> map) {
        Map<Constants.EventParameter, String> mapSanitizeOrCreateParameterMap = AMBHelper.sanitizeOrCreateParameterMap(map);
        mapSanitizeOrCreateParameterMap.put(Constants.EventParameter.USER_ACTION, Constants.UserAction.APP_INSTALL_INSTALLED.toString());
        trackEvent(Constants.EventGroup.LEVEL.getId(), Constants.EventType.APP_INSTALLED.getId(), mapSanitizeOrCreateParameterMap);
    }

    protected boolean trackCRMSessionStarted(CRMSession cRMSession) {
        Map<Constants.EventParameter, String> mapSanitizeOrCreateParameterMap = AMBHelper.sanitizeOrCreateParameterMap(cRMSession.getParams());
        mapSanitizeOrCreateParameterMap.put(Constants.EventParameter.USER_ACTION, Constants.UserAction.ON_CLIENT.toString());
        mapSanitizeOrCreateParameterMap.put(Constants.EventParameter.FRIENDS, "" + (cRMSession.getFriends() < 0 ? 0 : cRMSession.getFriends()));
        mapSanitizeOrCreateParameterMap.put(Constants.EventParameter.APP_FRIENDS, "" + (cRMSession.getAppFriends() >= 0 ? cRMSession.getFriends() : 0));
        mapSanitizeOrCreateParameterMap.put(Constants.EventParameter.APP_NEIGHBORS, "" + cRMSession.getAppNeighbors());
        return trackEvent(Constants.EventGroup.LEVEL.getId(), Constants.EventType.SESSION_STARTED.getId(), mapSanitizeOrCreateParameterMap);
    }

    public boolean trackEvent(String str, String str2, Map<Constants.EventParameter, String> map) {
        if (Utils.isEmptyOrNull(str) || Utils.isEmptyOrNull(str2)) {
            if (logEnabled) {
                Log.e(TAG, String.format("Invalid arguments: check group:%s, type:%s", str, str2));
            }
            return false;
        }
        int iCurrentTimeMillis = (int) (System.currentTimeMillis() / 1000);
        Map<Constants.EventParameter, String> mapSanitizeOrCreateParameterMap = AMBHelper.sanitizeOrCreateParameterMap(map);
        if (logEnabled) {
            Log.i(TAG, "timestamp " + iCurrentTimeMillis);
        }
        Map<String, String> mapConvertMap = AMBHelper.convertMap(mapSanitizeOrCreateParameterMap);
        mapConvertMap.put(Constants.EventParameter.ENV.getId(), "" + this.env.getId());
        mapConvertMap.put(Constants.EventParameter.PLATFORM_ID.getId(), "3");
        mapConvertMap.put(Constants.EventParameter.PLATFORM_USER_ID.getId(), this.pUid);
        mapConvertMap.put(Constants.EventParameter.APP_ID.getId(), "" + this.appId);
        if (this.appUid != null) {
            mapConvertMap.put(Constants.EventParameter.APP_USER_ID.getId(), this.appUid);
        }
        mapConvertMap.put(Constants.EventParameter.GROUP.getId(), str);
        mapConvertMap.put(Constants.EventParameter.TYPE.getId(), str2);
        JSONObject jSONObject = new JSONObject(mapConvertMap);
        Event event = new Event();
        event.setParams(jSONObject.toString());
        event.setTimestamp(iCurrentTimeMillis);
        this.storeCRMHandler.post(new StoreCRMEventTask(event));
        return true;
    }

    public boolean trackPurchase(FederalPayment federalPayment) {
        if (federalPayment != null && !federalPayment.validate()) {
            if (logEnabled) {
                Log.e(TAG, "Invalid arguments check the input :" + federalPayment);
            }
            return false;
        }
        try {
            DecimalFormat decimalFormat = new DecimalFormat("#.##");
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(Constants.FedEventParameter.AD_ID.getId(), this.pUid);
            jSONObject.put(Constants.FedEventParameter.PAYMENT_TYPE.getId(), "" + federalPayment.getPaymentType().getValue());
            jSONObject.put(Constants.FedEventParameter.TRANSACTION_ID.getId(), federalPayment.getTransactionId());
            jSONObject.put(Constants.FedEventParameter.AMOUNT.getId(), federalPayment.getAmount());
            jSONObject.put(Constants.FedEventParameter.PRICE.getId(), decimalFormat.format(federalPayment.getRealPrice()));
            jSONObject.put(Constants.FedEventParameter.PRICE_CURRENCY.getId(), federalPayment.getCurrencyCode());
            jSONObject.put(Constants.FedEventParameter.CURRENCY_ID.getId(), federalPayment.getGameCurrencyId());
            jSONObject.put(Constants.FedEventParameter.CREATED_AT.getId(), "" + (federalPayment.getCreatedAt() / 1000));
            FederalJob federalJob = new FederalJob();
            federalJob.setCommand(FederalJob.Command.TRACK_PURCHASE);
            federalJob.setJsonInput(jSONObject.toString());
            this.enqueueFedHandler.post(new EnQueueFederalJobTask(federalJob));
        } catch (Exception e) {
            if (logEnabled) {
                Log.e(TAG, "Error in trackPurchase() cause: " + e, e);
            }
        }
        return true;
    }
}
