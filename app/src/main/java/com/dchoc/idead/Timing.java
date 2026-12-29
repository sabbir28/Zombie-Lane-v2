package com.dchoc.idead;

/* JADX INFO: loaded from: classes.dex */
public class Timing {
    /**
     * Fix for 40,000+ hours timer bug on app restart:
     * Guards against uninitialized (j <= 0) target timestamps and negative/clock-skew values.
     */
    public static long getCoundownLeft(long j) {
        if (j <= 0) {
            return 0;
        }
        long left = j - getTimestamp();
        return left < 0 ? 0 : left;
    }

    public static long getTimestamp() {
        return System.currentTimeMillis();
    }

    /**
     * Fix for 40,000+ hours elapsed time bug on app restart:
     * Guards against uninitialized (j <= 0) timestamps (e.g. default 0 epoch time from old save states)
     * and negative deltas.
     */
    public static long getTimestampDelta(long j) {
        if (j <= 0) {
            return 0;
        }
        long delta = getTimestamp() - j;
        return delta < 0 ? 0 : delta;
    }
}
