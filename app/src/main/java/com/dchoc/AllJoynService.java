package com.dchoc;

import android.app.Service;
import android.content.Intent;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import javax.microedition.midlet.MIDlet;
import org.alljoyn.bus.BusAttachment;
import org.alljoyn.bus.BusException;
import org.alljoyn.bus.BusListener;
import org.alljoyn.bus.BusObject;
import org.alljoyn.bus.MessageContext;
import org.alljoyn.bus.Mutable;
import org.alljoyn.bus.SessionListener;
import org.alljoyn.bus.SessionOpts;
import org.alljoyn.bus.SessionPortListener;
import org.alljoyn.bus.SignalEmitter;
import org.alljoyn.bus.Status;
import org.alljoyn.bus.alljoyn.DaemonInit;
import org.alljoyn.bus.annotation.BusSignalHandler;

/* JADX INFO: loaded from: classes.dex */
public class AllJoynService extends Service {
    static final /* synthetic */ boolean $assertionsDisabled;
    public static final int ADVERTISE = 10;
    private static final int BIND_SESSION = 8;
    private static final int CANCEL_ADVERTISE = 11;
    private static final int CANCEL_DISCOVERY = 5;
    private static final int CONNECT = 2;
    private static final short CONTACT_PORT = 27;
    private static final int DISCONNECT = 3;
    private static final int EXIT = 1;
    private static final int HANDLE_APPLICATION_QUIT_EVENT = 0;
    private static final int HANDLE_HOST_ADVERTISE_CHANNEL_EVENT = 7;
    private static final int HANDLE_HOST_INIT_CHANNEL_EVENT = 3;
    private static final int HANDLE_HOST_START_CHANNEL_EVENT = 4;
    private static final int HANDLE_HOST_STOP_CHANNEL_EVENT = 5;
    private static final int HANDLE_OUTBOUND_CHANGED_EVENT = 6;
    private static final int HANDLE_USE_JOIN_CHANNEL_EVENT = 1;
    private static final int HANDLE_USE_LEAVE_CHANNEL_EVENT = 2;
    private static final int JOIN_SESSION = 12;
    private static final int LEAVE_SESSION = 13;
    public static final String NAME_PREFIX = "com.dchoc.adead";
    private static final String OBJECT_PATH = "/adead";
    private static final int RELEASE_NAME = 7;
    private static final int REQUEST_NAME = 6;
    private static final int SEND_MESSAGES = 14;
    private static final int START_DISCOVERY = 4;
    public static final String TAG = "DEMO.AllJoynService";
    private static final int UNBIND_SESSION = 9;
    private Handler mHandler = new Handler() { // from class: com.dchoc.AllJoynService.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            switch (message.what) {
                case 0:
                    Log.i(AllJoynService.TAG, "mHandler.handleMessage(): APPLICATION_QUIT_EVENT");
                    AllJoynService.this.mBackgroundHandler.leaveSession();
                    AllJoynService.this.mBackgroundHandler.cancelAdvertise();
                    AllJoynService.this.mBackgroundHandler.unbindSession();
                    AllJoynService.this.mBackgroundHandler.releaseName();
                    AllJoynService.this.mBackgroundHandler.exit();
                    AllJoynService.this.stopSelf();
                    return;
                case 1:
                    Log.i(AllJoynService.TAG, "mHandler.handleMessage(): USE_JOIN_CHANNEL_EVENT");
                    AllJoynService.this.mBackgroundHandler.joinSession();
                    return;
                case 2:
                    Log.i(AllJoynService.TAG, "mHandler.handleMessage(): USE_LEAVE_CHANNEL_EVENT");
                    AllJoynService.this.mBackgroundHandler.leaveSession();
                    AllJoynService.this.mBackgroundHandler.cancelAdvertise();
                    return;
                case 3:
                    Log.i(AllJoynService.TAG, "mHandler.handleMessage(): HOST_INIT_CHANNEL_EVENT");
                    return;
                case 4:
                    Log.i(AllJoynService.TAG, "mHandler.handleMessage(): HOST_START_CHANNEL_EVENT");
                    AllJoynService.this.mBackgroundHandler.requestName();
                    AllJoynService.this.mBackgroundHandler.bindSession();
                    break;
                case 5:
                    Log.i(AllJoynService.TAG, "mHandler.handleMessage(): HOST_STOP_CHANNEL_EVENT");
                    if (AllJoynService.this.mHostChannelState == HostChannelState.ADVERTISED) {
                        AllJoynService.this.mBackgroundHandler.cancelAdvertise();
                    }
                    AllJoynService.this.mBackgroundHandler.unbindSession();
                    AllJoynService.this.mBackgroundHandler.releaseName();
                    return;
                case 6:
                    Log.i(AllJoynService.TAG, "mHandler.handleMessage(): OUTBOUND_CHANGED_EVENT");
                    AllJoynService.this.mBackgroundHandler.sendMessages();
                    return;
                case 7:
                    break;
                default:
                    return;
            }
            AllJoynService.this.mBackgroundHandler.advertise();
        }
    };
    public static boolean sAllJoynLoaded;
    private BusAttachmentState mBusAttachmentState = BusAttachmentState.DISCONNECTED;
    private HostChannelState mHostChannelState = HostChannelState.IDLE;
    private UseChannelState mUseChannelState = UseChannelState.IDLE;
    private BackgroundHandler mBackgroundHandler = null;
    private BusAttachment mBus = createBusAttachment();

    private static BusAttachment createBusAttachment() {
        if (!sAllJoynLoaded) {
            return null;
        }
        try {
            return new BusAttachment(AlljoynBridge.getInstance().getPackageName(), BusAttachment.RemoteMessage.Receive);
        } catch (Throwable ignored) {
            return null;
        }
    }
    private SyncBusListener mBusListener = createBusListener();

    private SyncBusListener createBusListener() {
        if (!sAllJoynLoaded) {
            return null;
        }
        try {
            return new SyncBusListener();
        } catch (Throwable ignored) {
            return null;
        }
    }
    int mHostSessionId = -1;
    boolean mJoinedToSelf = false;
    AlljoynSyncInterface mHostSyncInterface = null;
    AlljoynSyncInterface mSyncInterface = null;
    int mUseSessionId = -1;
    private SyncService mSyncService = new SyncService();

    public final class BackgroundHandler extends Handler {
        public BackgroundHandler(Looper looper) {
            super(looper);
        }

        public void advertise() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.advertise()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(10));
        }

        public void bindSession() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.bindSession()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(8));
        }

        public void cancelAdvertise() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.cancelAdvertise()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(11));
        }

        public void cancelDiscovery() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.stopDiscovery()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(5));
        }

        public void connect() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.connect()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(2));
        }

        public void disconnect() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.disconnect()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(3));
        }

        public void exit() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.exit()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(1));
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            switch (message.what) {
                case 1:
                    getLooper().quit();
                    break;
                case 2:
                    AllJoynService.this.doConnect();
                    break;
                case 3:
                    AllJoynService.this.doDisconnect();
                    break;
                case 4:
                    AllJoynService.this.doStartDiscovery();
                    break;
                case 5:
                    AllJoynService.this.doStopDiscovery();
                    break;
                case 6:
                    AllJoynService.this.doRequestName();
                    break;
                case 7:
                    AllJoynService.this.doReleaseName();
                    break;
                case 8:
                    AllJoynService.this.doBindSession();
                    break;
                case 9:
                    AllJoynService.this.doUnbindSession();
                    break;
                case 10:
                    AllJoynService.this.doAdvertise();
                    break;
                case 11:
                    AllJoynService.this.doCancelAdvertise();
                    break;
                case 12:
                    AllJoynService.this.doJoinSession();
                    break;
                case 13:
                    AllJoynService.this.doLeaveSession();
                    break;
                case 14:
                    AllJoynService.this.doSendMessages();
                    break;
            }
        }

        public void joinSession() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.joinSession()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(12));
        }

        public void leaveSession() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.leaveSession()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(13));
        }

        public void releaseName() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.releaseName()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(7));
        }

        public void requestName() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.requestName()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(6));
        }

        public void sendMessages() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.sendMessages()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(14));
        }

        public void startDiscovery() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.startDiscovery()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(4));
        }

        public void unbindSession() {
            Log.i(AllJoynService.TAG, "mBackgroundHandler.unbindSession()");
            AllJoynService.this.mBackgroundHandler.sendMessage(AllJoynService.this.mBackgroundHandler.obtainMessage(9));
        }
    }

    public enum BusAttachmentState {
        DISCONNECTED,
        CONNECTED,
        DISCOVERING
    }

    public enum HostChannelState {
        IDLE,
        NAMED,
        BOUND,
        ADVERTISED,
        CONNECTED
    }

    private class SyncBusListener extends BusListener {
        private SyncBusListener() {
        }

        @Override // org.alljoyn.bus.BusListener
        public void foundAdvertisedName(String str, short s, String str2) {
            Log.i(AllJoynService.TAG, "mBusListener.foundAdvertisedName(" + str + ")");
            AlljoynBridge.getInstance().addFoundChannel(str);
        }

        @Override // org.alljoyn.bus.BusListener
        public void lostAdvertisedName(String str, short s, String str2) {
            Log.i(AllJoynService.TAG, "mBusListener.lostAdvertisedName(" + str + ")");
            AlljoynBridge.getInstance().removeFoundChannel(str);
        }
    }

    class SyncService implements AlljoynSyncInterface, BusObject {
        SyncService() {
        }

        @Override // com.dchoc.AlljoynSyncInterface
        public void sync(byte[] bArr) throws BusException {
            Log.i(AllJoynService.TAG, "Sync empty imlpementation");
        }
    }

    public enum UseChannelState {
        IDLE,
        JOINED
    }

    static {
        $assertionsDisabled = !AllJoynService.class.desiredAssertionStatus();
        Log.i(TAG, "System.loadLibrary(\"alljoyn_java\") is started");
        try {
            System.loadLibrary("alljoyn_java");
            sAllJoynLoaded = true;
        } catch (Throwable t) {
            Log.w(TAG, "alljoyn_java native library not loaded: " + t.getMessage());
            sAllJoynLoaded = false;
        }
        Log.i(TAG, "System.loadLibrary(\"alljoyn_java\") is completed");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doAdvertise() {
        Log.i(TAG, "doAdvertise()");
        String str = "com.dchoc.adead." + AlljoynBridge.getInstance().hostGetChannelName();
        Log.i(TAG, "doAdvertise wellKnownName " + str + " mBus.getUniqueName() " + this.mBus.getUniqueName());
        Status statusAdvertiseName = this.mBus.advertiseName(str, (short) -1);
        Log.i(TAG, "doAdvertise status " + statusAdvertiseName);
        if (statusAdvertiseName != Status.OK) {
            AlljoynBridge.getInstance().alljoynError(105);
        } else {
            this.mHostChannelState = HostChannelState.ADVERTISED;
            AlljoynBridge.getInstance().hostSetChannelState(this.mHostChannelState);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doBindSession() {
        Log.i(TAG, "doBindSession()");
        if (this.mBus.bindSessionPort(new Mutable.ShortValue(CONTACT_PORT), new SessionOpts((byte) 1, true, (byte) -1, (short) -1), new SessionPortListener() { // from class: com.dchoc.AllJoynService.2
            @Override // org.alljoyn.bus.SessionPortListener
            public boolean acceptSessionJoiner(short s, String str, SessionOpts sessionOpts) {
                Log.i(AllJoynService.TAG, "SessionPortListener.acceptSessionJoiner(" + ((int) s) + ", " + str + ", " + sessionOpts.toString() + ")");
                if (s == 27) {
                    return true;
                }
                Log.i(AllJoynService.TAG, "acceptSessionJoiner FALSE sessionJoined WON'T be called");
                return false;
            }

            @Override // org.alljoyn.bus.SessionPortListener
            public void sessionJoined(short s, int i, String str) {
                Log.i(AllJoynService.TAG, "SessionPortListener.sessionJoined(" + ((int) s) + ", " + i + ", " + str + ")");
                Log.i(AllJoynService.TAG, "SessionPortListener.sessionJoined(" + ((int) s) + ", " + i + ", " + str + ")");
                AllJoynService.this.mHostChannelState = HostChannelState.CONNECTED;
                AlljoynBridge.getInstance().hostSetChannelState(AllJoynService.this.mHostChannelState);
                AllJoynService.this.mHostSessionId = i;
                AllJoynService.this.mHostSyncInterface = (AlljoynSyncInterface) new SignalEmitter(AllJoynService.this.mSyncService, i, SignalEmitter.GlobalBroadcast.Off).getInterface(AlljoynSyncInterface.class);
                AllJoynService.this.mBus.setSessionListener(i, new SessionListener() { // from class: com.dchoc.AllJoynService.2.1
                    @Override // org.alljoyn.bus.SessionListener
                    public void sessionLost(int i2) {
                        Log.i(AllJoynService.TAG, "BusListener.sessionLost(" + i2 + ")");
                        AlljoynBridge.getInstance().alljoynError(107);
                        AllJoynService.this.mHostChannelState = HostChannelState.BOUND;
                        AlljoynBridge.getInstance().hostSetChannelState(AllJoynService.this.mHostChannelState);
                    }
                });
            }
        }) != Status.OK) {
            AlljoynBridge.getInstance().alljoynError(104);
        } else {
            this.mHostChannelState = HostChannelState.BOUND;
            AlljoynBridge.getInstance().hostSetChannelState(this.mHostChannelState);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doCancelAdvertise() {
        Log.i(TAG, "doCancelAdvertise()");
        String str = "com.dchoc.adead." + AlljoynBridge.getInstance().hostGetChannelName();
        Status statusCancelAdvertiseName = this.mBus.cancelAdvertiseName(str, (short) -1);
        Log.i(TAG, "Cancelling wellKnownName " + str);
        if (statusCancelAdvertiseName != Status.OK) {
            AlljoynBridge.getInstance().alljoynError(106);
        } else {
            this.mHostChannelState = HostChannelState.BOUND;
            AlljoynBridge.getInstance().hostSetChannelState(this.mHostChannelState);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doConnect() {
        Log.i(TAG, "doConnect()");
        if (!DaemonInit.PrepareDaemon(MIDlet.getMIDletInstance())) {
            Log.e(TAG, "doConnect error");
            return;
        }
        if (!$assertionsDisabled && this.mBusAttachmentState != BusAttachmentState.DISCONNECTED) {
            throw new AssertionError();
        }
        this.mBus.useOSLogging(true);
        this.mBus.setDebugLevel("ALLJOYN_JAVA", 7);
        this.mBus.registerBusListener(this.mBusListener);
        if (Status.OK != this.mBus.registerBusObject(this.mSyncService, OBJECT_PATH)) {
            AlljoynBridge.getInstance().alljoynError(101);
            return;
        }
        if (this.mBus.connect() != Status.OK) {
            AlljoynBridge.getInstance().alljoynError(101);
        } else if (this.mBus.registerSignalHandlers(this) != Status.OK) {
            AlljoynBridge.getInstance().alljoynError(101);
        } else {
            this.mBusAttachmentState = BusAttachmentState.CONNECTED;
            Log.i(TAG, "doConnect works fine");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean doDisconnect() {
        Log.i(TAG, "doDisonnect()");
        if (!$assertionsDisabled && this.mBusAttachmentState != BusAttachmentState.CONNECTED) {
            throw new AssertionError();
        }
        this.mBus.unregisterBusListener(this.mBusListener);
        this.mBus.disconnect();
        this.mBusAttachmentState = BusAttachmentState.DISCONNECTED;
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doJoinSession() {
        Log.i(TAG, "doJoinSession()");
        if (this.mHostChannelState != HostChannelState.IDLE) {
            if (AlljoynBridge.getInstance().useGetChannelName().equals("com.dchoc.adead." + AlljoynBridge.getInstance().hostGetChannelName())) {
                this.mUseChannelState = UseChannelState.JOINED;
                AlljoynBridge.getInstance().useSetChannelState(this.mUseChannelState);
                this.mJoinedToSelf = true;
                return;
            }
        }
        String str = "com.dchoc.adead." + AlljoynBridge.getInstance().useGetChannelName();
        SessionOpts sessionOpts = new SessionOpts((byte) 1, false, (byte) -1, (short) -1);
        Mutable.IntegerValue integerValue = new Mutable.IntegerValue();
        Log.i(TAG, "doJoinSession ,Bus.joinSession params");
        Log.i(TAG, "wellKnownName :: " + str);
        Log.i(TAG, "contactPort   :: 27");
        Log.i(TAG, "sessionId     :: " + integerValue);
        Log.i(TAG, "sessionOpts   :: " + sessionOpts);
        if (this.mBus.joinSession(str, CONTACT_PORT, integerValue, sessionOpts, new SessionListener() { // from class: com.dchoc.AllJoynService.3
            @Override // org.alljoyn.bus.SessionListener
            public void sessionLost(int i) {
                Log.i(AllJoynService.TAG, "BusListener.sessionLost(" + i + ")");
                AlljoynBridge.getInstance().alljoynError(107);
                AllJoynService.this.mUseChannelState = UseChannelState.IDLE;
                AlljoynBridge.getInstance().useSetChannelState(AllJoynService.this.mUseChannelState);
            }
        }) != Status.OK) {
            Log.i(TAG, "ERROR :: ERROR_CODE_JOIN_SESSION doJoinSession");
            AlljoynBridge.getInstance().alljoynError(108);
            return;
        }
        Log.i(TAG, "AlljoynService$doJoinSession 5 doJoinSession(): use sessionId is " + this.mUseSessionId);
        Log.i(TAG, "doJoinSession(): use sessionId is " + this.mUseSessionId);
        this.mUseSessionId = integerValue.value;
        this.mSyncInterface = (AlljoynSyncInterface) new SignalEmitter(this.mSyncService, this.mUseSessionId, SignalEmitter.GlobalBroadcast.Off).getInterface(AlljoynSyncInterface.class);
        Log.i(TAG, "AS$doJoinSession#mSyncInterface != NULL");
        this.mUseChannelState = UseChannelState.JOINED;
        AlljoynBridge.getInstance().useSetChannelState(this.mUseChannelState);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doLeaveSession() {
        Log.i(TAG, "doLeaveSession()");
        if (!this.mJoinedToSelf) {
            this.mBus.leaveSession(this.mUseSessionId);
        }
        this.mUseSessionId = -1;
        this.mJoinedToSelf = false;
        this.mUseChannelState = UseChannelState.IDLE;
        AlljoynBridge.getInstance().useSetChannelState(this.mUseChannelState);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doReleaseName() {
        Log.i(TAG, "doReleaseName()");
        int iCompareTo = this.mBusAttachmentState.compareTo(BusAttachmentState.DISCONNECTED);
        if (!$assertionsDisabled && iCompareTo < 0) {
            throw new AssertionError();
        }
        if (!$assertionsDisabled && this.mBusAttachmentState != BusAttachmentState.CONNECTED && this.mBusAttachmentState != BusAttachmentState.DISCOVERING) {
            throw new AssertionError();
        }
        if (!$assertionsDisabled && this.mHostChannelState != HostChannelState.NAMED) {
            throw new AssertionError();
        }
        this.mBus.releaseName("com.dchoc.adead." + AlljoynBridge.getInstance().hostGetChannelName());
        this.mHostChannelState = HostChannelState.IDLE;
        AlljoynBridge.getInstance().hostSetChannelState(this.mHostChannelState);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doRequestName() {
        Log.i(TAG, "doRequestName()");
        int iCompareTo = this.mBusAttachmentState.compareTo(BusAttachmentState.DISCONNECTED);
        if (!$assertionsDisabled && iCompareTo < 0) {
            throw new AssertionError();
        }
        if (this.mBus.requestName("com.dchoc.adead." + AlljoynBridge.getInstance().hostGetChannelName(), 4) != Status.OK) {
            AlljoynBridge.getInstance().alljoynError(103);
        } else {
            this.mHostChannelState = HostChannelState.NAMED;
            AlljoynBridge.getInstance().hostSetChannelState(this.mHostChannelState);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doSendMessages() {
        Log.i(TAG, "doSendMessages()");
        while (true) {
            byte[] outboundItem = AlljoynBridge.getInstance().getOutboundItem();
            if (outboundItem == null) {
                return;
            }
            Log.i(TAG, "doSendMessages(): sending message \"" + outboundItem + "\"");
            Log.i(TAG, "doSendMessages(): sending message \"" + outboundItem + "\"");
            try {
                if (this.mJoinedToSelf) {
                    Log.i(TAG, "AJService$doSendMessages mJoinedToSelf");
                    Log.i(TAG, "mHostSyncInterface != null " + (this.mHostSyncInterface != null));
                    if (this.mHostSyncInterface != null) {
                        this.mHostSyncInterface.sync(outboundItem);
                    }
                } else if (this.mSyncInterface != null) {
                    Log.i(TAG, "AJService$doSendMessages !!!!!!!!mJoinedToSelf");
                    this.mSyncInterface.sync(outboundItem);
                } else {
                    Log.i(TAG, "doSendMessages mSyncInterface is NULL, CANNONT SEND");
                }
            } catch (BusException e) {
                AlljoynBridge.getInstance().alljoynError(109);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doStartDiscovery() {
        Log.i(TAG, "doStartDiscovery()");
        if (!$assertionsDisabled && this.mBusAttachmentState != BusAttachmentState.CONNECTED) {
            throw new AssertionError();
        }
        if (this.mBus.findAdvertisedName(NAME_PREFIX) == Status.OK) {
            this.mBusAttachmentState = BusAttachmentState.DISCOVERING;
        } else {
            AlljoynBridge.getInstance().alljoynError(102);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doStopDiscovery() {
        Log.i(TAG, "doStopDiscovery()");
        if (!$assertionsDisabled && this.mBusAttachmentState != BusAttachmentState.CONNECTED) {
            throw new AssertionError();
        }
        this.mBus.cancelFindAdvertisedName(NAME_PREFIX);
        this.mBusAttachmentState = BusAttachmentState.CONNECTED;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doUnbindSession() {
        this.mBus.unbindSessionPort(CONTACT_PORT);
        this.mHostSyncInterface = null;
        this.mHostChannelState = HostChannelState.NAMED;
        AlljoynBridge.getInstance().hostSetChannelState(this.mHostChannelState);
    }

    private void startBusThread() {
        Log.i(TAG, "startBusThread");
        HandlerThread handlerThread = new HandlerThread("BackgroundHandler");
        handlerThread.start();
        this.mBackgroundHandler = new BackgroundHandler(handlerThread.getLooper());
    }

    private void stopBusThread() {
        this.mBackgroundHandler.exit();
    }

    public Handler getBackgroundHandler() {
        if (this.mBackgroundHandler != null) {
            return this.mBackgroundHandler;
        }
        return null;
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        Log.i(TAG, "onBind() ");
        return null;
    }

    @Override // android.app.Service
    public void onCreate() {
        Log.i(TAG, "onCreate()");
        if (this.mBus == null) {
            return;
        }
        startBusThread();
        this.mBackgroundHandler.connect();
        this.mBackgroundHandler.startDiscovery();
        AlljoynBridge.getInstance().setAlljoynServiceInstance(this);
    }

    @Override // android.app.Service
    public void onDestroy() {
        Log.i(TAG, "onDestroy()");
        if (this.mBus == null || this.mBackgroundHandler == null) {
            return;
        }
        this.mBackgroundHandler.cancelDiscovery();
        this.mBackgroundHandler.disconnect();
        stopBusThread();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        Log.i(TAG, "onStartCommand()");
        return START_NOT_STICKY;
    }

    @BusSignalHandler(iface = NAME_PREFIX, signal = "sync")
    public void sync(byte[] bArr) {
        Log.i(TAG, "@BusSignalHandler$Sync");
        String uniqueName = this.mBus.getUniqueName();
        MessageContext messageContext = this.mBus.getMessageContext();
        Log.i(TAG, "Chat(): use sessionId is " + this.mUseSessionId);
        Log.i(TAG, "Chat(): message sessionId is " + messageContext.sessionId);
        if (messageContext.sender.equals(uniqueName)) {
            Log.i(TAG, "Sync(): dropped our own signal received on session " + messageContext.sessionId);
            return;
        }
        if (!this.mJoinedToSelf && messageContext.sessionId == this.mHostSessionId) {
            Log.i(TAG, "Chat(): dropped signal received on hosted session " + messageContext.sessionId + " when not joined-to-self");
            Log.i(TAG, "Chat(): dropped signal received on hosted session " + messageContext.sessionId + " when not joined-to-self");
        } else {
            String str = messageContext.sender;
            String strSubstring = str.substring(str.length() - 10, str.length());
            Log.i(TAG, "Chat(): signal received from nickname " + strSubstring);
            AlljoynBridge.getInstance().newRemoteUserMessage(strSubstring, bArr);
        }
    }

    public synchronized void update(Object obj) {
        Log.i(TAG, "update(" + obj + ")");
        String str = (String) obj;
        if (str.equals(AlljoynBridge.APPLICATION_QUIT_EVENT)) {
            this.mHandler.sendMessage(this.mHandler.obtainMessage(0));
        }
        if (str.equals(AlljoynBridge.USE_JOIN_CHANNEL_EVENT)) {
            this.mHandler.sendMessage(this.mHandler.obtainMessage(1));
        }
        if (str.equals(AlljoynBridge.USE_LEAVE_CHANNEL_EVENT)) {
            this.mHandler.sendMessage(this.mHandler.obtainMessage(2));
        }
        if (str.equals(AlljoynBridge.HOST_INIT_CHANNEL_EVENT)) {
            this.mHandler.sendMessage(this.mHandler.obtainMessage(3));
        }
        if (str.equals(AlljoynBridge.HOST_START_CHANNEL_EVENT)) {
            this.mHandler.sendMessage(this.mHandler.obtainMessage(4));
        }
        if (str.equals(AlljoynBridge.HOST_ADVERTISE_CHANNEL_EVENT)) {
            this.mHandler.sendMessage(this.mHandler.obtainMessage(7));
        }
        if (str.equals(AlljoynBridge.HOST_STOP_CHANNEL_EVENT)) {
            this.mHandler.sendMessage(this.mHandler.obtainMessage(5));
        }
        if (str.equals(AlljoynBridge.OUTBOUND_CHANGED_EVENT)) {
            this.mHandler.sendMessage(this.mHandler.obtainMessage(6));
        }
    }
}
