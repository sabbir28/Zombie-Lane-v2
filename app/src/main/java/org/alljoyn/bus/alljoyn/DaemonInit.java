package org.alljoyn.bus.alljoyn;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public class DaemonInit {
    private static final String TAG = "DaemonInit";
    private static Context sContext;
    private static InitThread sInitThread;
    private static boolean sIniting = false;
    private static boolean sDaemonInited = false;

    static class InitThread extends Thread {
        InitThread() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            DaemonInit.PrepareDaemon(DaemonInit.sContext);
            boolean unused = DaemonInit.sIniting = false;
        }
    }

    public static boolean IsDaemonInited() {
        return sDaemonInited;
    }

    public static void PrepareDaemonAsync(Context context) {
        if (!sIniting) {
            sInitThread = new InitThread();
            sContext = context.getApplicationContext();
            sInitThread.start();
            sIniting = true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0095  */
    /* JADX WARN: Code duplicated, block: B:34:0x00e7  */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Not found exit edge by exit block: B:23:0x0098
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.checkLoopExits(LoopRegionMaker.java:272)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeLoopRegion(LoopRegionMaker.java:237)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:80)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.processExcHandler(ExcHandlersRegionMaker.java:154)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:77)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    public static boolean PrepareDaemon(android.content.Context r15) {
        /*
            Method dump skipped, instruction units count: 288
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: org.alljoyn.bus.alljoyn.DaemonInit.PrepareDaemon(android.content.Context):boolean");
    }
}
