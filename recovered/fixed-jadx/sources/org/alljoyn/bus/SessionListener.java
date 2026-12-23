package org.alljoyn.bus;

/* JADX INFO: loaded from: classes.dex */
public class SessionListener {
    private long handle = 0;

    public SessionListener() {
        create();
    }

    private native void create();

    private native void destroy();

    protected void finalize() throws Throwable {
        try {
            destroy();
        } finally {
            super.finalize();
        }
    }

    public void sessionLost(int i) {
    }

    public void sessionMemberAdded(int i, String str) {
    }

    public void sessionMemberRemoved(int i, String str) {
    }
}
