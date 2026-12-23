package com.dchoc.idead.servlets;

import com.dchoc.hud.WindowManager;
import com.dchoc.idead.GameEngine;
import com.dchoc.idead.network.MD5;
import com.dchoc.idead.player.PlayerProfile;
import com.dchoc.iphonewrappers.SettingsWrapper;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.DChocHTTPConnection;
import com.dchoc.toolkit.HTTPRequest;
import com.dchoc.toolkit.HTTPResponse;
import com.dchoc.toolkit.IHTTPResponseListener;
import com.dchoc.toolkit.Toolkit;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class ServletRequest implements IHTTPResponseListener {
    public static final String EMPTY_STRING = "";
    public static final int INITIAL_PARAMETERS_CAPACITY = 8;
    public static final int MAX_STRING_LENGTH = 1024;
    public static final String PARAMS_SEPARATOR = "&";
    public static final int SIGNATURE_LENGTH = 21;
    public static final String SIGNATURE_PREFIX = "&sig=";
    public static final int STATE_NONE = 0;
    public static final int STATE_RESPONSE_RECIEVED = 2;
    public static final int STATE_WAITING_FOR_RESPONSE = 1;
    public static final String TARGET_SEPARATOR = "?";
    public static final String VALUE_SEPARATOR = "=";
    public static final String WHITE_SPACE = " ";
    public static final String WHITE_SPACE_URL = "%20";
    private boolean mAddUserInfo;
    private DChocHTTPConnection mConnection;
    private Vector mParameters = new Vector(8);
    private int mParametersLength;
    protected HTTPResponse mResponse;
    private String mServiceName;
    private boolean mShowOffline;
    private int mState;

    public ServletRequest(String str, boolean z) {
        this.mServiceName = str;
        this.mShowOffline = z;
        ServletsManager.addRequest(this);
        this.mParametersLength = 0;
        this.mResponse = null;
        this.mState = 0;
        this.mAddUserInfo = true;
    }

    private String createParamtersString() {
        int size = this.mParameters.size() / 2;
        for (int i = 0; i < size - 1; i++) {
            int i2 = i + 1;
            String str = (String) this.mParameters.elementAt(i * 2);
            while (i2 < size) {
                String str2 = (String) this.mParameters.elementAt(i2 * 2);
                if (str2.compareTo(str) < 0) {
                    this.mParameters.setElementAt(str2, i * 2);
                    this.mParameters.setElementAt(str, i2 * 2);
                    String str3 = (String) this.mParameters.elementAt((i * 2) + 1);
                    this.mParameters.setElementAt((String) this.mParameters.elementAt((i2 * 2) + 1), (i * 2) + 1);
                    this.mParameters.setElementAt(str3, (i2 * 2) + 1);
                } else {
                    str2 = str;
                }
                i2++;
                str = str2;
            }
        }
        StringBuffer stringBuffer = new StringBuffer(this.mParametersLength);
        for (int i3 = 0; i3 < this.mParameters.size(); i3++) {
            String strReplaceSubString = replaceSubString((String) this.mParameters.elementAt(i3), " ", WHITE_SPACE_URL);
            if (i3 % 2 == 0) {
                if (i3 > 1) {
                    stringBuffer.append(PARAMS_SEPARATOR);
                }
                stringBuffer.append(strReplaceSubString);
                if (this.mParameters.elementAt(i3 + 1) != "") {
                    stringBuffer.append(VALUE_SEPARATOR);
                }
            } else if (strReplaceSubString != "") {
                stringBuffer.append(strReplaceSubString);
            }
        }
        return stringBuffer.toString();
    }

    private String replaceSubString(String str, String str2, String str3) {
        int iIndexOf = str.indexOf(str2);
        return iIndexOf >= 0 ? str.substring(0, iIndexOf) + str3 + str.substring(iIndexOf + str2.length()) : str;
    }

    protected void addParameter(String str, String str2) {
        if (str2 == null) {
            str2 = "";
        }
        this.mParameters.addElement(str);
        this.mParameters.addElement(str2);
        this.mParametersLength += str.length() + str2.length() + 2;
    }

    protected void clearParameters() {
        this.mParameters.removeAllElements();
        this.mParametersLength = 0;
    }

    public void debug(String str) {
    }

    public void execute() {
        String sessionID;
        String userID = null;
        this.mResponse = null;
        String text = Toolkit.getText(4);
        String serverURL = SettingsWrapper.getServerURL();
        if (this.mAddUserInfo) {
            sessionID = GameEngine.getInstance().getSessionID();
            userID = PlayerProfile.getProfile().getUserID();
        } else {
            sessionID = null;
        }
        if (userID != null) {
            addParameter(Servlets.PARAMETER_DCGID, userID);
        }
        addParameter(Servlets.PARAMETER_VER, SettingsWrapper.getVersion());
        addParameter("platform", SettingsWrapper.getPlatform());
        String strCreateParamtersString = createParamtersString();
        StringBuffer stringBuffer = new StringBuffer(this.mParametersLength + 21);
        stringBuffer.append(strCreateParamtersString);
        stringBuffer.append(SIGNATURE_PREFIX);
        if (sessionID != null) {
            stringBuffer.append(MD5.create(replaceSubString(strCreateParamtersString, WHITE_SPACE_URL, " ") + sessionID + text));
        } else {
            stringBuffer.append(MD5.create(text));
        }
        HTTPRequest hTTPRequest = new HTTPRequest(serverURL + this.mServiceName);
        DChocByteArray dChocByteArrayCreateByteArrayForWriting = DChocByteArray.createByteArrayForWriting();
        for (byte b : stringBuffer.toString().getBytes()) {
            dChocByteArrayCreateByteArrayForWriting.writeByte(b);
        }
        hTTPRequest.setData(dChocByteArrayCreateByteArrayForWriting);
        this.mState = 1;
        this.mConnection = new DChocHTTPConnection();
        this.mConnection.setResponseListener(this);
        this.mConnection.sendRequest(hTTPRequest);
        debug("Request sent to " + hTTPRequest.getURL());
    }

    public HTTPResponse getResponse() {
        return this.mResponse;
    }

    public int getState() {
        return this.mState;
    }

    public boolean isAddingUserInfo() {
        return this.mAddUserInfo;
    }

    public boolean isResponseRecieved() {
        return this.mState == 2;
    }

    public boolean isWaitingForResponse() {
        return this.mState == 1;
    }

    @Override // com.dchoc.toolkit.IHTTPResponseListener
    public void percentageDataReceived(int i) {
    }

    public void processResponse() {
        this.mState = 2;
        if (this.mResponse != null) {
            debug("Received response " + this.mResponse.getResponseCode());
            DChocByteArray data = this.mResponse.getData();
            if (data != null) {
                debug(new String(data.getBytes()));
            }
        }
        if (this.mShowOffline && (this.mResponse == null || this.mResponse.getResponseCode() != 200)) {
            WindowManager.openNPCDialog(3);
        }
        ServletsManager.removeRequest(this);
    }

    @Override // com.dchoc.toolkit.IHTTPResponseListener
    public void responseCodeReceived(int i) {
    }

    @Override // com.dchoc.toolkit.IHTTPResponseListener
    public void responseReceived(HTTPResponse hTTPResponse) {
        this.mResponse = hTTPResponse;
        ServletsManager.processRequest(this);
    }

    public void setAddUserInfo(boolean z) {
        this.mAddUserInfo = z;
    }
}
