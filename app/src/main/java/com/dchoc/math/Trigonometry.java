package com.dchoc.math;

/* JADX INFO: loaded from: classes.dex */
public class Trigonometry {
    private static final double PI = 3.141592653589793d;
    private static final double PIO2 = 1.5707963267948966d;
    private static final double p0 = 896.7859740366387d;
    private static final double p1 = 1780.406316433197d;
    private static final double p2 = 1153.029351540485d;
    private static final double p3 = 268.42548195503974d;
    private static final double p4 = 16.15364129822302d;
    private static final double q0 = 896.7859740366387d;
    private static final double q1 = 2079.33497444541d;
    private static final double q2 = 1666.7838148816338d;
    private static final double q3 = 536.2653740312153d;
    private static final double q4 = 58.95697050844462d;
    private static final double sq2m1 = 0.41421356237309503d;
    private static final double sq2p1 = 2.414213562373095d;

    public static double acos(double d) {
        return PIO2 - asin(d);
    }

    public static double asin(double d) {
        char c = 0;
        if (d < 0.0d) {
            d = -d;
            c = 1;
        }
        double dSqrt = Math.sqrt(1.0d - (d * d));
        double dAtan = d > 0.7d ? PIO2 - atan(dSqrt / d) : atan(d / dSqrt);
        return c > 0 ? -dAtan : dAtan;
    }

    public static double atan(double d) {
        return d > 0.0d ? msatan(d) : -msatan(-d);
    }

    public static double atan2(double d, double d2) {
        if (d + d2 == d) {
            if (d >= 0.0d) {
                return PIO2;
            }
            return -1.5707963267948966d;
        }
        double dAtan = atan(d / d2);
        if (d2 < 0.0d) {
            return dAtan <= 0.0d ? dAtan + PI : dAtan - PI;
        }
        return dAtan;
    }

    public static float degreesToRadians(float f) {
        return (float) (((double) f) * 0.017453292519943295d);
    }

    private static double msatan(double d) {
        if (d < sq2m1) {
            return mxatan(d);
        }
        return d > sq2p1 ? PIO2 - mxatan(1.0d / d) : 0.7853981633974483d + mxatan((d - 1.0d) / (1.0d + d));
    }

    private static double mxatan(double d) {
        double d2 = d * d;
        return (((((((((p4 * d2) + p3) * d2) + p2) * d2) + p1) * d2) + 896.7859740366387d) / ((d2 * (((((((q4 + d2) * d2) + q3) * d2) + q2) * d2) + q1)) + 896.7859740366387d)) * d;
    }

    public static float radiansToDegrees(float f) {
        return (float) (((double) f) * 57.29577951308232d);
    }
}
