package org.alljoyn.bus;

/* JADX INFO: loaded from: classes.dex */
public class BusException extends Exception {
    private static native void logln(String str);

    public BusException() {
    }

    public BusException(String str) {
        super(str);
    }

    public BusException(String str, Throwable th) {
        super(str, th);
    }

    static void log(Throwable th) {
        String str = "";
        do {
            logln(str + th.getClass().getName() + (th.getMessage() == null ? "" : ": " + th.getMessage()));
            for (StackTraceElement stackTraceElement : th.getStackTrace()) {
                logln("    at " + stackTraceElement);
            }
            th = th.getCause();
            str = "Caused by: ";
        } while (th != null);
    }
}
