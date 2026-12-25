package com.dchoc.toolkit;

import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Enumeration;
import java.util.Hashtable;
import javax.microedition.io.Connector;
import javax.microedition.io.HttpConnection;

/* JADX INFO: loaded from: classes.dex */
public class DChocHTTPConnection implements IHTTPConnection, Runnable {
    private static boolean smCancelCurrentRequest = false;
    private static IHTTPConnection sm_httpConnection;
    private IHTTPResponseListener listener;
    private HTTPRequest request;
    private boolean running;

    public static void cancelCurrentRequest() {
        smCancelCurrentRequest = true;
    }

    public static IHTTPConnection getHTTPConnection() {
        return new DChocHTTPConnection();
    }

    @Override // java.lang.Runnable
    public void run() {
        InputStream inputStreamOpenInputStream;
        HttpConnection httpConnection;
        int responseCode;
        HttpConnection httpConnection2;
        InputStream inputStream;
        DChocByteArray dChocByteArrayCreateByteArrayForReading = null;
        responseCode = -1;
        inputStream = null;
        httpConnection2 = null;
        try {
            if (smCancelCurrentRequest) {
                responseCode = -1;
                inputStream = null;
                httpConnection2 = null;
            } else {
                httpConnection = (HttpConnection) Connector.open(this.request.getURL());
                responseCode = -1;
        inputStream = null;
        httpConnection2 = null;
        try {
                    httpConnection.setRequestProperty("Accept-Encoding", "identity");
                    if (this.request.getData() != null) {
                        httpConnection.setRequestMethod(HttpConnection.POST);
                        httpConnection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
                        httpConnection.setRequestProperty("Content-Length", "" + this.request.getData().getSize());
                    } else {
                        httpConnection.setRequestMethod(HttpConnection.GET);
                    }
                    Hashtable headers = this.request.getHeaders();
                    Enumeration enumerationKeys = headers.keys();
                    while (enumerationKeys.hasMoreElements()) {
                        String str = (String) enumerationKeys.nextElement();
                        String str2 = (String) headers.get(str);
                        if (str2 != null) {
                            httpConnection.setRequestProperty(str, str2);
                        }
                    }
                    if (this.request.getData() != null) {
                        DataOutputStream dataOutputStreamOpenDataOutputStream = httpConnection.openDataOutputStream();
                        dataOutputStreamOpenDataOutputStream.write(this.request.getData().getBytes());
                        responseCode = -1;
        inputStream = null;
        httpConnection2 = null;
        try {
                            dataOutputStreamOpenDataOutputStream.flush();
                            dataOutputStreamOpenDataOutputStream.close();
                        } catch (IOException e) {
                        }
                    }
                    if (!smCancelCurrentRequest) {
                        this.listener.responseCodeReceived(httpConnection.getResponseCode());
                    }
                    if (httpConnection.getResponseCode() == 200) {
                        int length = (int) httpConnection.getLength();
                        inputStreamOpenInputStream = httpConnection.openInputStream();
                        responseCode = -1;
        inputStream = null;
        httpConnection2 = null;
        try {
                            if (length > 0) {
                                byte[] bArr = new byte[length];
                                int i = 0;
                                while (i < length && !smCancelCurrentRequest) {
                                    i += inputStreamOpenInputStream.read(bArr, i, length - i);
                                    this.listener.percentageDataReceived((i * 100) / length);
                                }
                                dChocByteArrayCreateByteArrayForReading = !smCancelCurrentRequest ? DChocByteArray.createByteArrayForReading(bArr, 0, length) : null;
                            } else {
                                DChocByteArray dChocByteArrayCreateByteArrayForWriting = DChocByteArray.createByteArrayForWriting();
                                for (int i2 = inputStreamOpenInputStream.read(); i2 != -1 && !smCancelCurrentRequest; i2 = inputStreamOpenInputStream.read()) {
                                    dChocByteArrayCreateByteArrayForWriting.writeByte(i2);
                                }
                                if (!smCancelCurrentRequest) {
                                    dChocByteArrayCreateByteArrayForReading = DChocByteArray.createByteArrayForReading(dChocByteArrayCreateByteArrayForWriting.getBytes(), 0, dChocByteArrayCreateByteArrayForWriting.getSize());
                                }
                            }
                            responseCode = !smCancelCurrentRequest ? 200 : -1;
                            httpConnection2 = httpConnection;
                            inputStream = inputStreamOpenInputStream;
                        } catch (Exception e2) {
                            responseCode = -1;
                            InputStream inputStream2 = inputStreamOpenInputStream;
                            httpConnection2 = httpConnection;
                            inputStream = inputStream2;
                        }
                    } else {
                        responseCode = httpConnection.getResponseCode();
                        httpConnection2 = httpConnection;
                        inputStream = null;
                    }
                } catch (Exception e3) {
                    inputStreamOpenInputStream = null;
                }
            }
        } catch (Exception e4) {
            inputStreamOpenInputStream = null;
            httpConnection = null;
        }
        if (inputStream != null) {
            responseCode = -1;
        inputStream = null;
        httpConnection2 = null;
        try {
                inputStream.close();
            } catch (Exception e5) {
            }
        }
        if (httpConnection2 != null) {
            responseCode = -1;
        inputStream = null;
        httpConnection2 = null;
        try {
                httpConnection2.close();
            } catch (Exception e6) {
            }
        }
        System.gc();
        this.running = false;
        if (smCancelCurrentRequest) {
            return;
        }
        this.listener.responseReceived(new HTTPResponse(responseCode, dChocByteArrayCreateByteArrayForReading));
    }

    @Override // com.dchoc.toolkit.IHTTPConnection
    public void sendRequest(HTTPRequest hTTPRequest) {
        if (this.running) {
            return;
        }
        smCancelCurrentRequest = false;
        this.request = hTTPRequest;
        this.running = true;
        new Thread(this).start();
    }

    @Override // com.dchoc.toolkit.IHTTPConnection
    public void setResponseListener(IHTTPResponseListener iHTTPResponseListener) {
        this.listener = iHTTPResponseListener;
    }
}
