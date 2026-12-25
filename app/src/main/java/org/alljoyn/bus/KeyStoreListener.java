package org.alljoyn.bus;

/* JADX INFO: loaded from: classes.dex */
public interface KeyStoreListener {
    byte[] getKeys() throws BusException;

    char[] getPassword() throws BusException;

    void putKeys(byte[] bArr) throws BusException;
}
