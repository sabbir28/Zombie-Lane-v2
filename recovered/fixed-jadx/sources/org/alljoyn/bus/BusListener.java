package org.alljoyn.bus;

/* JADX INFO: loaded from: classes.dex */
public class BusListener {
    private long handle = 0;

    public BusListener() {
        create();
    }

    private native void create();

    private native void destroy();

    public void busStopping() {
    }

    protected void finalize() throws Throwable {
        try {
            destroy();
        } finally {
            super.finalize();
        }
    }

    public void foundAdvertisedName(String str, short s, String str2) {
    }

    public void lostAdvertisedName(String str, short s, String str2) {
    }

    public void nameOwnerChanged(String str, String str2, String str3) {
    }
}
