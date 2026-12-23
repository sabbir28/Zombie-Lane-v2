package com.dchoc;

import android.app.Activity;
import android.app.Dialog;
import android.content.ComponentName;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.util.Log;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import com.dchoc.compat.Compat;
import com.dchoc.hud.WindowManager;
import com.dchoc.idead.Timing;
import com.dchoc.idead.isometric.IsometricUtils;
import com.dchoc.idead.player.NeighborGift;
import com.dchoc.idead.player.NeighborProfile;
import com.dchoc.idead.player.PlayerProfile;
import com.dchoc.idead.servlets.GetAccountInformation;
import com.dchoc.idead.servlets.Servlets;
import com.dchoc.idead.tracking.CRMEvents;
import com.dchoc.windows.WindowSocial;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Vector;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes.dex */
public class AlljoynBridge {
    public static final int ALLJOYN_CONNECTING_SUB_STATE_DISPLAYING_LIST = 2;
    public static final int ALLJOYN_CONNECTING_SUB_STATE_NONE = -1;
    public static final int ALLJOYN_CONNECTING_SUB_STATE_OTHER_USER_DECLINED = 5;
    public static final int ALLJOYN_CONNECTING_SUB_STATE_REQUESTING_CONFIRMATION = 4;
    public static final int ALLJOYN_CONNECTING_SUB_STATE_STARTING_SERVICE = 0;
    public static final int ALLJOYN_CONNECTING_SUB_STATE_WAITING_FOR_OTHER_PLAYERS = 1;
    public static final int ALLJOYN_CONNECTING_SUB_STATE_WAITING_FOR_OTHER_USER_RESPONSE = 3;
    public static final String APPLICATION_QUIT_EVENT = "APPLICATION_QUIT_EVENT";
    public static final int ERROR_CODE_ADVERTISE = 105;
    public static final int ERROR_CODE_BIND_SESSION = 104;
    public static final int ERROR_CODE_CANCEL_ADVERTISE = 106;
    public static final int ERROR_CODE_CONNECTION = 101;
    public static final int ERROR_CODE_JOIN_SESSION = 108;
    public static final int ERROR_CODE_REQUEST_NAME = 103;
    public static final int ERROR_CODE_SEND_MESSAGES = 109;
    public static final int ERROR_CODE_SESSION_LOST = 107;
    public static final int ERROR_CODE_START_DISCOVERY = 102;
    public static final String HOST_ADVERTISE_CHANNEL_EVENT = "HOST_ADVERTISE_CHANNEL_EVENT";
    public static final String HOST_INIT_CHANNEL_EVENT = "HOST_INIT_CHANNEL_EVENT";
    public static final String HOST_START_CHANNEL_EVENT = "HOST_START_CHANNEL_EVENT";
    public static final String HOST_STOP_CHANNEL_EVENT = "HOST_STOP_CHANNEL_EVENT";
    public static final String OUTBOUND_CHANGED_EVENT = "OUTBOUND_CHANGED_EVENT";
    public static final int OUTBOUND_MAX = 5;
    public static final String USE_JOIN_CHANNEL_EVENT = "USE_JOIN_CHANNEL_EVENT";
    public static final String USE_LEAVE_CHANNEL_EVENT = "USE_LEAVE_CHANNEL_EVENT";
    private String clientChannelName;
    private String hostChannelName;
    private static AlljoynBridge instance = null;
    public static boolean channelStarted = false;
    private static boolean addNeighbourToHUD = false;
    private AllJoynService.UseChannelState mUseChannelState = AllJoynService.UseChannelState.IDLE;
    private AllJoynService.HostChannelState mHostChannelState = AllJoynService.HostChannelState.IDLE;
    private ComponentName mRunningService = null;
    private AllJoynService alljoynServiceInstance = null;
    private List<String> mChannels = new ArrayList();
    private ConcurrentLinkedQueue<String> mNeighbourChannels = new ConcurrentLinkedQueue<>();
    private List<byte[]> mOutbound = new ArrayList();
    private int connectionState = 0;
    private int connectingSubState = -1;

    private void addAsNeighbour(String str) {
        if (str == null || this.hostChannelName == null) {
            Log.e(AllJoynService.TAG, "AB$addAsNeighbor return channel == null || hostChannelName == null");
        }
        if (str.endsWith(this.hostChannelName)) {
            return;
        }
        int iLastIndexOf = str.lastIndexOf(95);
        int iLastIndexOf2 = str.lastIndexOf(46);
        setAddNeighbourToHUD(true);
        WindowSocial windowSocial = (WindowSocial) WindowManager.getWindow(18);
        NeighborProfile neighborProfile = new NeighborProfile(str.substring(iLastIndexOf2 + 1, iLastIndexOf), str.substring(iLastIndexOf + 1), 1, 1926, true);
        windowSocial.addNeighbor(neighborProfile);
        Vector gifts = neighborProfile.getGifts();
        for (int i = 0; i < gifts.size(); i++) {
            NeighborGift neighborGift = (NeighborGift) gifts.elementAt(i);
            neighborGift.setStatus(0);
            neighborGift.setCountdown(Timing.getTimestamp() - 1);
        }
    }

    public static boolean getAddNeighbourToHUD() {
        return addNeighbourToHUD;
    }

    private Handler getHandler() {
        return ((DCiDead) IFAndroidHelper.getInstance().getCurrentActivity()).getHandler();
    }

    public static AlljoynBridge getInstance() {
        if (instance == null) {
            instance = new AlljoynBridge();
        }
        return instance;
    }

    private void initConnection() {
        if (!isServiceStarted()) {
            setConnectingSubState(0);
        } else {
            hostSetChannelName(DCiDead.getUsername() + "_" + PlayerProfile.getProfile().getUserID());
            hostStartChannel();
        }
    }

    private boolean isNeighbour(String str) {
        return this.mNeighbourChannels.contains(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeOtherPlayerDeclinedDialog() {
        getHandler().sendMessage(getHandler().obtainMessage(9));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removePlayerListDialog() {
        getHandler().sendMessage(getHandler().obtainMessage(1));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeRequestConfirmationDialog() {
        getHandler().sendMessage(getHandler().obtainMessage(7));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeWaitingForDevicesDialog() {
        getHandler().sendMessage(getHandler().obtainMessage(3));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeWaitingForOtherPlayerResponseDialog() {
        getHandler().sendMessage(getHandler().obtainMessage(3));
    }

    public static void setAddNeighbourToHUD(boolean z) {
        addNeighbourToHUD = z;
    }

    private void setConnectingSubState(int i) {
        switch (i) {
            case 0:
                startService();
                break;
            case 1:
                getHandler().sendMessage(getHandler().obtainMessage(2));
                break;
            case 2:
                getHandler().sendMessage(getHandler().obtainMessage(0));
                break;
            case 3:
                AlljoynConnection.sendConfirmationRequest();
                getHandler().sendMessage(getHandler().obtainMessage(4));
                break;
            case 4:
                getHandler().sendMessage(getHandler().obtainMessage(6));
                break;
            case 5:
                getHandler().sendMessage(getHandler().obtainMessage(8));
                break;
        }
        this.connectingSubState = i;
    }

    public synchronized void addFoundChannel(String str) {
        int iIndexOf = str.indexOf(95);
        int iLastIndexOf = str.lastIndexOf(95);
        int iLastIndexOf2 = str.lastIndexOf(46);
        if (iIndexOf != iLastIndexOf) {
            System.out.println("(first_ != last_) channel.substring(last_ + 1) " + str.substring(iLastIndexOf + 1) + " hostChannelName " + this.hostChannelName);
            String strSubstring = str.substring(iLastIndexOf + 1, iLastIndexOf + 8);
            String strSubstring2 = this.hostChannelName.substring(this.hostChannelName.indexOf(95) + 1);
            String strSubstring3 = str.substring(iIndexOf + 1, iLastIndexOf);
            String strSubstring4 = str.substring(8 + iLastIndexOf);
            if (strSubstring.equals(strSubstring2)) {
                Log.i(AllJoynService.TAG, "trimmedChannelHost " + strSubstring + " DCiDead.getNeighboursNames() " + DCiDead.getNeighboursNames());
                String strSubstring5 = str.substring(iLastIndexOf2 + 1, iIndexOf);
                if (strSubstring4.contains("gift")) {
                    String strSubstring6 = strSubstring4.substring(strSubstring4.indexOf(116) + 1);
                    Log.i(CRMEvents.GIFT, "AB$AddFoundChannel giftId " + strSubstring6);
                    showNeighbourSendGift(strSubstring5, strSubstring6, strSubstring3);
                } else if (strSubstring4.equals("")) {
                    showNeighbourVisit(strSubstring5);
                    IsometricUtils.getScene().createNeighborCharacter(strSubstring3);
                } else {
                    showNeighbourHelp(strSubstring5, strSubstring4);
                }
            }
        } else {
            queueAddNeighbourRequest(str);
            if (!str.endsWith(this.hostChannelName)) {
                this.mChannels.add(str);
                useSetChannelName(str);
                if (this.connectionState == 1 && this.connectingSubState == 1) {
                    setConnectingSubState(2);
                }
            }
        }
    }

    public synchronized void addOutboundItem(byte[] bArr) {
        if (this.mOutbound.size() == 5) {
            this.mOutbound.remove(0);
        }
        this.mOutbound.add(bArr);
        this.alljoynServiceInstance.update(OUTBOUND_CHANGED_EVENT);
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:2:0x0000. Please report as an issue. */
    public void alljoynError(int i) {
        switch (i) {
        }
    }

    public void askConfirmation() {
        setConnectingSubState(4);
    }

    public synchronized void checkForAvailablePlayersAndSetSubState() {
        if (this.mChannels.size() > 0) {
            setConnectingSubState(2);
        } else {
            setConnectingSubState(1);
        }
    }

    public void connectionAccepted() {
        removeWaitingForOtherPlayerResponseDialog();
        setConnectionState(2);
    }

    public void connectionRejected() {
        setConnectingSubState(5);
    }

    public Dialog createOtherPlayerDeclinedDialog() {
        Log.i(AllJoynService.TAG, " createOtherPlayerDeclinedDialog ");
        Dialog dialog = new Dialog(IFAndroidHelper.getInstance().getCurrentActivity());
        dialog.requestWindowFeature(1);
        dialog.setContentView(R.layout.otherplayerdeclined);
        ((TextView) dialog.findViewById(R.id.OtherPlayerDeclinedTextView)).setText(AndroidTexts.DIALOG_OTHER_PLAYER_DECLINED_TITLE);
        final Button button = (Button) dialog.findViewById(R.id.OtherPlayerDeclined_Okbutton);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.dchoc.AlljoynBridge.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (view == button) {
                    AlljoynBridge.this.removeOtherPlayerDeclinedDialog();
                    AlljoynBridge.this.checkForAvailablePlayersAndSetSubState();
                }
            }
        });
        return dialog;
    }

    public Dialog createPlayerListDialog() {
        Log.i(AllJoynService.TAG, "createPlayerListDialog()");
        Activity currentActivity = IFAndroidHelper.getInstance().getCurrentActivity();
        Dialog dialog = new Dialog(currentActivity);
        dialog.requestWindowFeature(1);
        dialog.setContentView(R.layout.usejoindialog);
        ArrayAdapter arrayAdapter = new ArrayAdapter(currentActivity, R.layout.row, R.id.label);
        final ListView listView = (ListView) dialog.findViewById(R.id.useJoinChannelList);
        listView.setAdapter((ListAdapter) arrayAdapter);
        for (String str : getFoundChannels()) {
            int iLastIndexOf = str.lastIndexOf(46);
            if (iLastIndexOf >= 0) {
                arrayAdapter.add(str.substring(iLastIndexOf + 1));
            }
        }
        arrayAdapter.notifyDataSetChanged();
        listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.dchoc.AlljoynBridge.2
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                AlljoynBridge.this.useSetChannelName(listView.getItemAtPosition(i).toString());
                AlljoynBridge.this.useJoinChannel();
                AlljoynBridge.this.removePlayerListDialog();
            }
        });
        ((Button) dialog.findViewById(R.id.useJoinCancel)).setOnClickListener(new View.OnClickListener() { // from class: com.dchoc.AlljoynBridge.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AlljoynBridge.this.removePlayerListDialog();
                AlljoynBridge.this.setConnectionState(0);
            }
        });
        return dialog;
    }

    public Dialog createRequestConfirmationDialog() {
        Log.i(AllJoynService.TAG, " createRequestConfirmationDialog ");
        Dialog dialog = new Dialog(IFAndroidHelper.getInstance().getCurrentActivity());
        dialog.requestWindowFeature(1);
        dialog.setContentView(R.layout.requestconfirmation);
        ((TextView) dialog.findViewById(R.id.RequestConfirmationTextView)).setText(AndroidTexts.DIALOG_REQUEST_CONFIRMATION_TITLE);
        final Button button = (Button) dialog.findViewById(R.id.RequestConfirmation_Declinebutton);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.dchoc.AlljoynBridge.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (view == button) {
                    AlljoynBridge.this.removeRequestConfirmationDialog();
                    AlljoynConnection.sendConfirmationResponse(1);
                    AlljoynBridge.this.checkForAvailablePlayersAndSetSubState();
                }
            }
        });
        final Button button2 = (Button) dialog.findViewById(R.id.RequestConfirmation_Acceptbutton);
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.dchoc.AlljoynBridge.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (view == button2) {
                    AlljoynBridge.this.removeRequestConfirmationDialog();
                    AlljoynConnection.sendConfirmationResponse(0);
                    AlljoynBridge.this.setConnectionState(3);
                }
            }
        });
        return dialog;
    }

    public Dialog createWaitingForDevicesDialog() {
        Log.i(AllJoynService.TAG, " createWaitingForDevicesDialog ");
        Dialog dialog = new Dialog(IFAndroidHelper.getInstance().getCurrentActivity());
        dialog.requestWindowFeature(1);
        dialog.setContentView(R.layout.waiting);
        final Button button = (Button) dialog.findViewById(R.id.Waitingcancelbutton);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.dchoc.AlljoynBridge.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (view == button) {
                    AlljoynBridge.this.removeWaitingForDevicesDialog();
                    AlljoynBridge.this.setConnectionState(0);
                }
            }
        });
        return dialog;
    }

    public Dialog createWaitingForOtherPlayerResponseDialog() {
        Log.i(AllJoynService.TAG, " createWaitingForOtherPlayerResponseDialog ");
        Dialog dialog = new Dialog(IFAndroidHelper.getInstance().getCurrentActivity());
        dialog.requestWindowFeature(1);
        dialog.setContentView(R.layout.waitingforotherplayerresponse);
        ((TextView) dialog.findViewById(R.id.WaitingforotherplayerresponseTextView)).setText(AndroidTexts.DIALOG_WAITING_FOR_OTHER_PLAYER_RESPONSE_TITLE + useGetChannelName());
        final Button button = (Button) dialog.findViewById(R.id.waitingforotherplayerresponse_canclebutton);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.dchoc.AlljoynBridge.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (view == button) {
                    AlljoynBridge.this.removeWaitingForOtherPlayerResponseDialog();
                    AlljoynBridge.this.checkForAvailablePlayersAndSetSubState();
                    AlljoynConnection.sendSimpleMessageData(AlljoynConnection.ALLJOYN_MESSAGE_REQUEST_CANCELLED);
                }
            }
        });
        return dialog;
    }

    public AllJoynService getAllJoynServiceInstance() {
        return this.alljoynServiceInstance;
    }

    public int getConnectionState() {
        return this.connectionState;
    }

    public synchronized List<String> getFoundChannels() {
        ArrayList arrayList;
        arrayList = new ArrayList(this.mChannels.size());
        Iterator<String> it = this.mChannels.iterator();
        while (it.hasNext()) {
            arrayList.add(new String(it.next()));
        }
        return arrayList;
    }

    public synchronized byte[] getOutboundItem() {
        return this.mOutbound.isEmpty() ? null : this.mOutbound.remove(0);
    }

    public String getPackageName() {
        return IFAndroidHelper.getInstance().getCurrentActivity().getApplicationContext().getPackageName();
    }

    public synchronized void hostAdvertiseChannel() {
        if (this.alljoynServiceInstance != null) {
            this.alljoynServiceInstance.update(HOST_ADVERTISE_CHANNEL_EVENT);
        }
    }

    public synchronized String hostGetChannelName() {
        return this.hostChannelName;
    }

    public synchronized AllJoynService.HostChannelState hostGetChannelState() {
        return this.mHostChannelState;
    }

    public synchronized void hostSetChannelName(String str) {
        Log.i(AllJoynService.TAG, "AB$hostSetChannelName name " + str);
        this.hostChannelName = str;
    }

    public synchronized void hostSetChannelState(AllJoynService.HostChannelState hostChannelState) {
        this.mHostChannelState = hostChannelState;
        if (this.connectionState == 1 && hostChannelState == AllJoynService.HostChannelState.CONNECTED) {
            useSetChannelName(hostGetChannelName());
            useJoinChannel();
        }
    }

    public synchronized void hostStartChannel() {
        channelStarted = true;
        this.alljoynServiceInstance.update(HOST_START_CHANNEL_EVENT);
    }

    public synchronized void hostStopChannel() {
        if (hostGetChannelState() == AllJoynService.HostChannelState.ADVERTISED || hostGetChannelState() == AllJoynService.HostChannelState.CONNECTED) {
            this.alljoynServiceInstance.update(HOST_STOP_CHANNEL_EVENT);
        }
    }

    public void isAnyRequestPending() {
        if (this.mNeighbourChannels.size() > 0) {
            for (String str : this.mNeighbourChannels) {
                if (isNeighbour(str)) {
                    addAsNeighbour(str);
                }
            }
        }
    }

    public boolean isServiceStarted() {
        return (this.mRunningService == null || this.alljoynServiceInstance == null) ? false : true;
    }

    public void killConnection() {
        setConnectionState(0);
    }

    public synchronized void newRemoteUserMessage(String str, byte[] bArr) {
        AlljoynConnection.receivedData(bArr, bArr.length);
    }

    public void queueAddNeighbourRequest(String str) {
        this.mNeighbourChannels.add(str);
    }

    public synchronized void removeChannel(String str) {
        Iterator<String> it = this.mChannels.iterator();
        while (it.hasNext()) {
            if (it.next().equals(str)) {
                it.remove();
            }
        }
    }

    public synchronized void removeFoundChannel(String str) {
        removeChannel(str);
        if (this.connectionState == 1 && this.connectingSubState == 2) {
            checkForAvailablePlayersAndSetSubState();
        }
    }

    public void requestCancelled() {
        checkForAvailablePlayersAndSetSubState();
    }

    public void sessionQuit() {
        this.alljoynServiceInstance.update(APPLICATION_QUIT_EVENT);
        this.alljoynServiceInstance.onDestroy();
    }

    public void setAlljoynServiceInstance(AllJoynService allJoynService) {
        this.alljoynServiceInstance = allJoynService;
        if (this.connectionState == 1 && this.connectingSubState == 0) {
            initConnection();
        }
    }

    public void setConnectionState(int i) {
        switch (i) {
            case 0:
                hostStopChannel();
                break;
            case 1:
                initConnection();
                break;
        }
        this.connectionState = i;
    }

    public void showNeighbourHelp(String str, String str2) {
        Handler alljoynHandler = DCiDead.getAlljoynHandler();
        Message messageObtainMessage = alljoynHandler.obtainMessage(2);
        Bundle bundle = new Bundle();
        bundle.putString(Servlets.PARAMETER_NAME, str);
        bundle.putString(GetAccountInformation.ELEMENT_ACTION, str2);
        messageObtainMessage.setData(bundle);
        alljoynHandler.sendMessage(messageObtainMessage);
    }

    public void showNeighbourSendGift(String str, String str2, String str3) {
        Handler alljoynHandler = DCiDead.getAlljoynHandler();
        Message messageObtainMessage = alljoynHandler.obtainMessage(3);
        Bundle bundle = new Bundle();
        bundle.putString(Servlets.PARAMETER_NAME, str);
        bundle.putString("giftId", str2);
        bundle.putString("neighborID", str3);
        messageObtainMessage.setData(bundle);
        alljoynHandler.sendMessage(messageObtainMessage);
    }

    public void showNeighbourVisit(String str) {
        Handler alljoynHandler = DCiDead.getAlljoynHandler();
        Message messageObtainMessage = alljoynHandler.obtainMessage(4);
        Bundle bundle = new Bundle();
        bundle.putString(Servlets.PARAMETER_NAME, str);
        messageObtainMessage.setData(bundle);
        alljoynHandler.sendMessage(messageObtainMessage);
    }

    public void showNewNeighbourToast(String str, String str2) {
        setAddNeighbourToHUD(true);
        Handler alljoynHandler = DCiDead.getAlljoynHandler();
        Message messageObtainMessage = alljoynHandler.obtainMessage(1);
        Bundle bundle = new Bundle();
        bundle.putString(Servlets.PARAMETER_NAME, str2);
        bundle.putString(Servlets.PARAMETER_DCGID, str);
        messageObtainMessage.setData(bundle);
        alljoynHandler.sendMessage(messageObtainMessage);
    }

    public void startService() {
        if (Compat.isAllJoynAvailable() && this.mRunningService == null) {
            this.mRunningService = IFAndroidHelper.getInstance().getCurrentApplicationInstance().startService(new Intent(IFAndroidHelper.getInstance().getCurrentApplicationInstance(), (Class<?>) AllJoynService.class));
            if (this.mRunningService == null) {
            }
        }
    }

    public synchronized String useGetChannelName() {
        return this.clientChannelName;
    }

    public synchronized AllJoynService.UseChannelState useGetChannelState() {
        return this.mUseChannelState;
    }

    public synchronized void useJoinChannel() {
        this.alljoynServiceInstance.update(USE_JOIN_CHANNEL_EVENT);
    }

    public synchronized void useLeaveChannel() {
        this.alljoynServiceInstance.update(USE_LEAVE_CHANNEL_EVENT);
    }

    public synchronized void useSetChannelName(String str) {
        Log.i(AllJoynService.TAG, "AB$useSetChannelName name " + str);
        this.clientChannelName = str;
    }

    public synchronized void useSetChannelState(AllJoynService.UseChannelState useChannelState) {
        if (this.connectionState == 1 && useChannelState == AllJoynService.UseChannelState.JOINED && !useGetChannelName().equals(hostGetChannelName())) {
            Log.i(AllJoynService.TAG, "In join session");
            setConnectingSubState(3);
        }
        this.mUseChannelState = useChannelState;
    }
}
