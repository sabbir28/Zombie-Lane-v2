package com.flurry.org.codehaus.jackson.io;

import com.dchoc.idead.servlets.Platform;
import com.dchoc.toolkit.Statics;
import com.facebook.AppEventsConstants;

/* JADX INFO: loaded from: classes.dex */
public final class NumberOutput {
    static final byte[] FULL_TRIPLETS_B;
    private static final char NULL_CHAR = 0;
    static final String[] sSmallIntStrs;
    static final String[] sSmallIntStrs2;
    private static int MILLION = 1000000;
    private static int BILLION = 1000000000;
    private static long TEN_BILLION_L = 10000000000L;
    private static long THOUSAND_L = 1000;
    private static long MIN_INT_AS_LONG = -2147483648L;
    private static long MAX_INT_AS_LONG = 2147483647L;
    static final String SMALLEST_LONG = String.valueOf(Long.MIN_VALUE);
    static final char[] LEADING_TRIPLETS = new char[4000];
    static final char[] FULL_TRIPLETS = new char[4000];

    static {
        int i = 0;
        int i2 = 0;
        while (i2 < 10) {
            char c = (char) (i2 + 48);
            char c2 = i2 == 0 ? (char) 0 : c;
            int i3 = 0;
            while (i3 < 10) {
                char c3 = (char) (i3 + 48);
                char c4 = (i2 == 0 && i3 == 0) ? (char) 0 : c3;
                for (int i4 = 0; i4 < 10; i4++) {
                    char c5 = (char) (i4 + 48);
                    LEADING_TRIPLETS[i] = c2;
                    LEADING_TRIPLETS[i + 1] = c4;
                    LEADING_TRIPLETS[i + 2] = c5;
                    FULL_TRIPLETS[i] = c;
                    FULL_TRIPLETS[i + 1] = c3;
                    FULL_TRIPLETS[i + 2] = c5;
                    i += 4;
                }
                i3++;
            }
            i2++;
        }
        FULL_TRIPLETS_B = new byte[4000];
        for (int i5 = 0; i5 < 4000; i5++) {
            FULL_TRIPLETS_B[i5] = (byte) FULL_TRIPLETS[i5];
        }
        sSmallIntStrs = new String[]{AppEventsConstants.EVENT_PARAM_VALUE_NO, "1", Platform.FB, "3", "4", Platform.RESERVED, Platform.GAMECENTER, Platform.GOOGLEPLUS, Platform.MSN, Platform.DCSN, Statics.CRM_APP_ID};
        sSmallIntStrs2 = new String[]{"-1", "-2", "-3", "-4", "-5", "-6", "-7", "-8", "-9", "-10"};
    }

    private static int calcLongStrLength(long j) {
        int i = 10;
        for (long j2 = TEN_BILLION_L; j >= j2 && i != 19; j2 = (j2 << 3) + (j2 << 1)) {
            i++;
        }
        return i;
    }

    private static int outputFullTriplet(int i, byte[] bArr, int i2) {
        int i3 = i << 2;
        int i4 = i2 + 1;
        int i5 = i3 + 1;
        bArr[i2] = FULL_TRIPLETS_B[i3];
        int i6 = i4 + 1;
        bArr[i4] = FULL_TRIPLETS_B[i5];
        int i7 = i6 + 1;
        bArr[i6] = FULL_TRIPLETS_B[i5 + 1];
        return i7;
    }

    private static int outputFullTriplet(int i, char[] cArr, int i2) {
        int i3 = i << 2;
        int i4 = i2 + 1;
        int i5 = i3 + 1;
        cArr[i2] = FULL_TRIPLETS[i3];
        int i6 = i4 + 1;
        cArr[i4] = FULL_TRIPLETS[i5];
        int i7 = i6 + 1;
        cArr[i6] = FULL_TRIPLETS[i5 + 1];
        return i7;
    }

    public static int outputInt(int i, byte[] bArr, int i2) {
        int iOutputFullTriplet;
        if (i < 0) {
            if (i == Integer.MIN_VALUE) {
                return outputLong(i, bArr, i2);
            }
            bArr[i2] = 45;
            i = -i;
            i2++;
        }
        if (i < MILLION) {
            if (i >= 1000) {
                int i3 = i / 1000;
                iOutputFullTriplet = outputFullTriplet(i - (i3 * 1000), bArr, outputLeadingTriplet(i3, bArr, i2));
            } else if (i < 10) {
                bArr[i2] = (byte) (i + 48);
                iOutputFullTriplet = i2 + 1;
            } else {
                iOutputFullTriplet = outputLeadingTriplet(i, bArr, i2);
            }
            return iOutputFullTriplet;
        }
        boolean z = i >= BILLION;
        if (z) {
            i -= BILLION;
            if (i >= BILLION) {
                i -= BILLION;
                bArr[i2] = 50;
                i2++;
            } else {
                bArr[i2] = 49;
                i2++;
            }
        }
        int i4 = i / 1000;
        int i5 = i - (i4 * 1000);
        int i6 = i4 / 1000;
        return outputFullTriplet(i5, bArr, outputFullTriplet(i4 - (i6 * 1000), bArr, z ? outputFullTriplet(i6, bArr, i2) : outputLeadingTriplet(i6, bArr, i2)));
    }

    public static int outputInt(int i, char[] cArr, int i2) {
        int iOutputFullTriplet;
        if (i < 0) {
            if (i == Integer.MIN_VALUE) {
                return outputLong(i, cArr, i2);
            }
            cArr[i2] = '-';
            i = -i;
            i2++;
        }
        if (i < MILLION) {
            if (i >= 1000) {
                int i3 = i / 1000;
                iOutputFullTriplet = outputFullTriplet(i - (i3 * 1000), cArr, outputLeadingTriplet(i3, cArr, i2));
            } else if (i < 10) {
                cArr[i2] = (char) (i + 48);
                iOutputFullTriplet = i2 + 1;
            } else {
                iOutputFullTriplet = outputLeadingTriplet(i, cArr, i2);
            }
            return iOutputFullTriplet;
        }
        boolean z = i >= BILLION;
        if (z) {
            i -= BILLION;
            if (i >= BILLION) {
                i -= BILLION;
                cArr[i2] = '2';
                i2++;
            } else {
                cArr[i2] = '1';
                i2++;
            }
        }
        int i4 = i / 1000;
        int i5 = i - (i4 * 1000);
        int i6 = i4 / 1000;
        return outputFullTriplet(i5, cArr, outputFullTriplet(i4 - (i6 * 1000), cArr, z ? outputFullTriplet(i6, cArr, i2) : outputLeadingTriplet(i6, cArr, i2)));
    }

    private static int outputLeadingTriplet(int i, byte[] bArr, int i2) {
        int i3 = i << 2;
        int i4 = i3 + 1;
        char c = LEADING_TRIPLETS[i3];
        if (c != 0) {
            bArr[i2] = (byte) c;
            i2++;
        }
        int i5 = i4 + 1;
        char c2 = LEADING_TRIPLETS[i4];
        if (c2 != 0) {
            bArr[i2] = (byte) c2;
            i2++;
        }
        int i6 = i2 + 1;
        bArr[i2] = (byte) LEADING_TRIPLETS[i5];
        return i6;
    }

    private static int outputLeadingTriplet(int i, char[] cArr, int i2) {
        int i3 = i << 2;
        int i4 = i3 + 1;
        char c = LEADING_TRIPLETS[i3];
        if (c != 0) {
            cArr[i2] = c;
            i2++;
        }
        int i5 = i4 + 1;
        char c2 = LEADING_TRIPLETS[i4];
        if (c2 != 0) {
            cArr[i2] = c2;
            i2++;
        }
        int i6 = i2 + 1;
        cArr[i2] = LEADING_TRIPLETS[i5];
        return i6;
    }

    public static int outputLong(long j, byte[] bArr, int i) {
        if (j < 0) {
            if (j > MIN_INT_AS_LONG) {
                return outputInt((int) j, bArr, i);
            }
            if (j == Long.MIN_VALUE) {
                int length = SMALLEST_LONG.length();
                int i2 = 0;
                int i3 = i;
                while (i2 < length) {
                    bArr[i3] = (byte) SMALLEST_LONG.charAt(i2);
                    i2++;
                    i3++;
                }
                return i3;
            }
            bArr[i] = 45;
            j = -j;
            i++;
        } else if (j <= MAX_INT_AS_LONG) {
            return outputInt((int) j, bArr, i);
        }
        int i4 = i;
        int iCalcLongStrLength = i + calcLongStrLength(j);
        int i5 = iCalcLongStrLength;
        while (j > MAX_INT_AS_LONG) {
            i5 -= 3;
            long j2 = j / THOUSAND_L;
            outputFullTriplet((int) (j - (THOUSAND_L * j2)), bArr, i5);
            j = j2;
        }
        int i6 = (int) j;
        while (i6 >= 1000) {
            i5 -= 3;
            int i7 = i6 / 1000;
            outputFullTriplet(i6 - (i7 * 1000), bArr, i5);
            i6 = i7;
        }
        outputLeadingTriplet(i6, bArr, i4);
        return iCalcLongStrLength;
    }

    public static int outputLong(long j, char[] cArr, int i) {
        if (j < 0) {
            if (j > MIN_INT_AS_LONG) {
                return outputInt((int) j, cArr, i);
            }
            if (j == Long.MIN_VALUE) {
                int length = SMALLEST_LONG.length();
                SMALLEST_LONG.getChars(0, length, cArr, i);
                return i + length;
            }
            cArr[i] = '-';
            j = -j;
            i++;
        } else if (j <= MAX_INT_AS_LONG) {
            return outputInt((int) j, cArr, i);
        }
        int i2 = i;
        int iCalcLongStrLength = i + calcLongStrLength(j);
        int i3 = iCalcLongStrLength;
        while (j > MAX_INT_AS_LONG) {
            i3 -= 3;
            long j2 = j / THOUSAND_L;
            outputFullTriplet((int) (j - (THOUSAND_L * j2)), cArr, i3);
            j = j2;
        }
        int i4 = (int) j;
        while (i4 >= 1000) {
            i3 -= 3;
            int i5 = i4 / 1000;
            outputFullTriplet(i4 - (i5 * 1000), cArr, i3);
            i4 = i5;
        }
        outputLeadingTriplet(i4, cArr, i2);
        return iCalcLongStrLength;
    }

    public static String toString(double d) {
        return Double.toString(d);
    }

    public static String toString(int i) {
        if (i < sSmallIntStrs.length) {
            if (i >= 0) {
                return sSmallIntStrs[i];
            }
            int i2 = (-i) - 1;
            if (i2 < sSmallIntStrs2.length) {
                return sSmallIntStrs2[i2];
            }
        }
        return Integer.toString(i);
    }

    public static String toString(long j) {
        return (j > 2147483647L || j < -2147483648L) ? Long.toString(j) : toString((int) j);
    }
}
