package com.dchoc.toolkit;

import java.io.EOFException;
import java.lang.reflect.Array;
import java.util.Random;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class ToolkitHelpers {
    public static final int MIN_RESOURCE_ID = 32;
    private static Random smRandom = new Random(System.currentTimeMillis());
    private static String[] smParam = new String[1];
    private static String[] smParams = new String[2];

    public static void fastRemove(int i, Vector vector) {
        int size = vector.size() - 1;
        if (i != size) {
            vector.setElementAt(vector.elementAt(size), i);
        }
        vector.removeElementAt(size);
    }

    public static void fastRemove(Object obj, Vector vector) {
        int iIndexOf = vector.indexOf(obj);
        if (iIndexOf != -1) {
            fastRemove(iIndexOf, vector);
        }
    }

    public static String formatTime(int i, boolean z) {
        int i2 = i / 60;
        int i3 = i - (i2 * 60);
        if (!z) {
            smParams[0] = Integer.toString(i2);
            smParams[1] = Integer.toString(i3);
            return Toolkit.replaceParameters(Toolkit.getText(30), smParams);
        }
        smParam[0] = Integer.toString(i2);
        String strReplaceParameters = Toolkit.replaceParameters(Toolkit.getText(26), smParam);
        smParam[0] = Integer.toString(i3);
        return strReplaceParameters + " " + Toolkit.replaceParameters(Toolkit.getText(27), smParam);
    }

    public static float getRandomFloat() {
        return smRandom.nextFloat();
    }

    public static float getRandomFloat(float f, float f2) {
        return (smRandom.nextFloat() * (f2 - f)) + f;
    }

    public static int getRandomInt() {
        return smRandom.nextInt();
    }

    public static int getRandomInt(int i, int i2) {
        return i >= i2 ? i : Math.abs(smRandom.nextInt((i2 - i) + 1) + i);
    }

    public static int parseInt(String str, int i) {
        try {
            return Integer.parseInt(str);
        } catch (Exception e) {
            return i;
        }
    }

    public static long parseLong(String str, long j) {
        try {
            return Long.parseLong(str);
        } catch (Exception e) {
            return j;
        }
    }

    public static int[] readIntArray(DChocByteArray dChocByteArray) throws EOFException {
        int i = dChocByteArray.readInt();
        if (i <= 0) {
            return null;
        }
        int[] iArr = new int[i];
        for (int i2 = 0; i2 < i; i2++) {
            iArr[i2] = dChocByteArray.readInt();
        }
        return iArr;
    }

    public static long readLong(DChocByteArray dChocByteArray) throws EOFException {
        return (((long) dChocByteArray.readInt()) & 4294967295L) | ((((long) dChocByteArray.readInt()) & 4294967295L) << 32);
    }

    public static int[] readResourceIDs(DChocByteArray dChocByteArray, boolean z) throws EOFException {
        if (!z) {
            int i = dChocByteArray.readInt();
            if (i == -1) {
                return null;
            }
            return new int[]{i};
        }
        int i2 = dChocByteArray.readInt();
        if (i2 <= 0) {
            return null;
        }
        int[] iArr = new int[i2];
        for (int i3 = 0; i3 < i2; i3++) {
            iArr[i3] = dChocByteArray.readInt();
        }
        return iArr;
    }

    public static int[][] readValueList(DChocByteArray dChocByteArray) throws EOFException {
        int i = dChocByteArray.readInt();
        if (i <= 0) {
            return (int[][]) null;
        }
        int[][] iArr = (int[][]) Array.newInstance((Class<?>) Integer.TYPE, i, 2);
        for (int i2 = 0; i2 < i; i2++) {
            iArr[i2][0] = dChocByteArray.readInt();
            iArr[i2][1] = dChocByteArray.readInt();
        }
        return iArr;
    }

    public static String replaceParameter(String str, String str2) {
        try {
            return replaceSubstring(str, "%U", str2);
        } catch (Exception e) {
            return str;
        }
    }

    private static String replaceSubstring(String str, String str2, String str3) {
        int iIndexOf = str.indexOf(str2);
        return iIndexOf >= 0 ? str.substring(0, iIndexOf) + str3 + str.substring(iIndexOf + str2.length()) : str;
    }

    public static void writeLong(long j, DChocByteArray dChocByteArray) {
        dChocByteArray.writeInt((int) ((j >> 32) & 4294967295L));
        dChocByteArray.writeInt((int) (j & 4294967295L));
    }
}
