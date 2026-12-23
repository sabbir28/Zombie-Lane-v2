package com.dchoc;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class AlljoynConnection {
    public static final int ALLJOYN_CONFIRMATION_RESPONSE_ACCEPTED = 0;
    public static final int ALLJOYN_CONFIRMATION_RESPONSE_REJECTED = 1;
    public static final int ALLJOYN_MESSAGE_ASK_CONFIRMATION = -105;
    public static final int ALLJOYN_MESSAGE_CONFIRMATION_RESPONSE = -106;
    public static final int ALLJOYN_MESSAGE_GAME_PAUSED = -104;
    public static final int ALLJOYN_MESSAGE_I_AM_HOST = -102;
    public static final int ALLJOYN_MESSAGE_LETS_GO = -103;
    public static final int ALLJOYN_MESSAGE_REQUEST_CANCELLED = -107;
    public static final int ALLJOYN_MESSAGE_RESTART_RACE = -101;
    public static final int ALLJOYN_MESSAGE_START_GAME = -100;
    public static final int ALLJOYN_STATE_CONNECTED_AS_CLIENT = 3;
    public static final int ALLJOYN_STATE_CONNECTED_AS_HOST = 2;
    public static final int ALLJOYN_STATE_CONNECTING = 1;
    public static final int ALLJOYN_STATE_NOT_CONNECTED = 0;
    private static final int DATA_BATCH_SIZE = 4;
    private static final int DATA_BUFFER_SIZE = 16;
    public static final int NUMBER_OF_DELAY_TURNS = 7;
    private static byte[] smDataBuffer;
    public static intVector smDataToSend;
    private static intVector smLocalCommandsTurn;
    private static intVector smLocalCommandsValue;
    private static int smMutex;
    private static intVector smRemoteCommandsTurn;
    private static intVector smRemoteCommandsValue;
    private static int smBufferIdx = 0;
    private static int mSelectedLevel = -1;
    public static int cheatState = 0;

    private static void addByteToBuffer(byte b) {
        smDataBuffer[smBufferIdx] = b;
        smBufferIdx++;
    }

    private static void addIntToBuffer(int i) {
        System.out.println("AlljoynConnection$addIntToBuffer data " + i);
        smDataBuffer[smBufferIdx] = (byte) ((i >> 24) & 255);
        smDataBuffer[smBufferIdx + 1] = (byte) ((i >> 16) & 255);
        smDataBuffer[smBufferIdx + 2] = (byte) ((i >> 8) & 255);
        smDataBuffer[smBufferIdx + 3] = (byte) (i & 255);
        smBufferIdx += 4;
    }

    public static void addLocalCommand(int i, int i2) {
        smLocalCommandsTurn.add(i);
        smLocalCommandsValue.add(i2);
    }

    public static int getConnectionState() {
        return AlljoynBridge.getInstance().getConnectionState();
    }

    public static int getLocalCommandForTurn(int i) {
        int size = smLocalCommandsTurn.size();
        for (int i2 = 0; i2 < size; i2++) {
            if (smLocalCommandsTurn.elementAt(i2) == i) {
                return smLocalCommandsValue.elementAt(i2);
            }
        }
        return -1;
    }

    public static int getRemoteCommandForTurn(int i) {
        int size = smRemoteCommandsTurn.size();
        for (int i2 = 0; i2 < size; i2++) {
            if (smRemoteCommandsTurn.elementAt(i2) == i) {
                return smRemoteCommandsValue.elementAt(i2);
            }
        }
        return -1;
    }

    public static int getSelectedLevel() {
        return mSelectedLevel;
    }

    private static void initMutex() {
        smMutex = 0;
    }

    public static void initialize() {
        initMutex();
        smDataBuffer = new byte[16];
        smLocalCommandsTurn = new intVector(20);
        smLocalCommandsValue = new intVector(20);
        smRemoteCommandsTurn = new intVector(20);
        smRemoteCommandsValue = new intVector(20);
        smDataToSend = new intVector(5);
    }

    public static boolean isConnected() {
        return AlljoynBridge.getInstance().getConnectionState() >= 2;
    }

    public static void killConnection() {
        resetSelectedLevel();
        AlljoynBridge.getInstance().killConnection();
    }

    private static int readInt(byte[] bArr, int i) {
        int i2 = i + 1;
        int i3 = i2 + 1;
        return ((bArr[i2] & 255) << 16) | (bArr[i] << 24) | ((bArr[i3] & 255) << 8) | (bArr[i3 + 1] & 255);
    }

    public static void receivedData(byte[] bArr, int i) {
        int i2 = readInt(bArr, 0);
        Log.i(AllJoynService.TAG, "AC$recievedData msgCode " + i2);
        if (i2 == -100) {
            mSelectedLevel = readInt(bArr, 4);
            return;
        }
        if (i2 != -105) {
            if (i2 == -106) {
                int i3 = readInt(bArr, 4);
                if (i3 == 0) {
                    AlljoynBridge.getInstance().connectionAccepted();
                    return;
                } else {
                    if (i3 == 1) {
                        AlljoynBridge.getInstance().connectionRejected();
                        return;
                    }
                    return;
                }
            }
            if (i2 == -107) {
                AlljoynBridge.getInstance().requestCancelled();
                return;
            }
            if (i2 == -101 || i2 == -102 || i2 == -103 || i2 == -104 || i2 < 0) {
                return;
            }
            for (int i4 = 4; i4 < i; i4++) {
                smRemoteCommandsTurn.add((i2 + i4) - 4);
                smRemoteCommandsValue.add(bArr[i4]);
            }
        }
    }

    public static void removeLocalCommandForTurn(int i) {
        int size = smLocalCommandsTurn.size();
        for (int i2 = 0; i2 < size; i2++) {
            if (smLocalCommandsTurn.elementAt(i2) == i) {
                smLocalCommandsTurn.removeElementAt(i2);
                smLocalCommandsValue.removeElementAt(i2);
                return;
            }
        }
    }

    public static void removeRemoteCommandForTurn(int i) {
        int size = smRemoteCommandsTurn.size();
        for (int i2 = 0; i2 < size; i2++) {
            if (smRemoteCommandsTurn.elementAt(i2) == i) {
                smRemoteCommandsTurn.removeElementAt(i2);
                smRemoteCommandsValue.removeElementAt(i2);
                return;
            }
        }
    }

    public static void reset() {
        resetBuffer();
        smLocalCommandsTurn.removeAllElements();
        smLocalCommandsValue.removeAllElements();
        smRemoteCommandsTurn.removeAllElements();
        smRemoteCommandsValue.removeAllElements();
        smDataToSend.removeAllElements();
    }

    private static void resetBuffer() {
        smBufferIdx = 0;
    }

    public static void resetSelectedLevel() {
        mSelectedLevel = -1;
    }

    private static void sendBufferData() {
        AlljoynBridge.getInstance().addOutboundItem(smDataBuffer);
    }

    public static void sendCommandToRemoveDevice(int i, int i2) {
        smDataToSend.add(i2);
        if (smDataToSend.size() == 4) {
            resetBuffer();
            addIntToBuffer((i - 4) + 1);
            for (int i3 = 0; i3 < 4; i3++) {
                addByteToBuffer((byte) smDataToSend.elementAt(i3));
            }
            sendBufferData();
            smDataToSend.removeAllElements();
        }
    }

    public static void sendConfirmationRequest() {
        System.out.println("AlljoynConnection$sendConfirmationRequest");
        resetBuffer();
        addIntToBuffer(ALLJOYN_MESSAGE_ASK_CONFIRMATION);
        sendBufferData();
        resetBuffer();
    }

    public static void sendConfirmationResponse(int i) {
        System.out.println("AlljoynConnection$sendConfirmationResponse response " + i);
        resetBuffer();
        addIntToBuffer(ALLJOYN_MESSAGE_CONFIRMATION_RESPONSE);
        addIntToBuffer(i);
        sendBufferData();
        resetBuffer();
    }

    public static void sendSimpleMessageData(int i) {
        System.out.println("AlljoynConnection$sendSimpleMessageData message " + i);
        resetBuffer();
        addIntToBuffer(i);
        sendBufferData();
        resetBuffer();
    }

    public static void sendStartGameMessageData(int i) {
        Log.i(AllJoynService.TAG, "AlljoynConnection$sendStartGameMessageData level " + i);
        resetBuffer();
        addIntToBuffer(-100);
        addIntToBuffer(i);
        sendBufferData();
        resetBuffer();
    }
}
