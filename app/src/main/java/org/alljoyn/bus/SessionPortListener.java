package org.alljoyn.bus;

/* JADX INFO: loaded from: classes.dex */
public class SessionPortListener {
    private long handle = 0;

    private native void create();

    private native void destroy();

    public SessionPortListener() {
        create();
    }

    protected void finalize() throws Throwable {
        try {
            destroy();
        } finally {
            super.finalize();
        }
    }

    public boolean acceptSessionJoiner(short s, String str, SessionOpts sessionOpts) {
        return false;
    }

    public void sessionJoined(short s, int i, String str) {
    }
}
