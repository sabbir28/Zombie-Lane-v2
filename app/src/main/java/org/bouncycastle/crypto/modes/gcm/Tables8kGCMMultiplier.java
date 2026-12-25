package org.bouncycastle.crypto.modes.gcm;

import java.lang.reflect.Array;
import org.bouncycastle.crypto.util.Pack;

/* JADX INFO: loaded from: classes.dex */
public class Tables8kGCMMultiplier implements GCMMultiplier {
    private final int[][][] M = (int[][][]) Array.newInstance((Class<?>) int[].class, 32, 16);

    @Override // org.bouncycastle.crypto.modes.gcm.GCMMultiplier
    public void init(byte[] bArr) {
        this.M[0][0] = new int[4];
        this.M[1][0] = new int[4];
        this.M[1][8] = GCMUtil.asInts(bArr);
        for (int i = 4; i >= 1; i >>= 1) {
            int[] iArr = new int[4];
            System.arraycopy(this.M[1][i + i], 0, iArr, 0, 4);
            GCMUtil.multiplyP(iArr);
            this.M[1][i] = iArr;
        }
        int[] iArr2 = new int[4];
        System.arraycopy(this.M[1][1], 0, iArr2, 0, 4);
        GCMUtil.multiplyP(iArr2);
        this.M[0][8] = iArr2;
        for (int i2 = 4; i2 >= 1; i2 >>= 1) {
            int[] iArr3 = new int[4];
            System.arraycopy(this.M[0][i2 + i2], 0, iArr3, 0, 4);
            GCMUtil.multiplyP(iArr3);
            this.M[0][i2] = iArr3;
        }
        int i3 = 0;
        while (true) {
            int i4 = 2;
            while (true) {
                int i5 = i4;
                if (i5 >= 16) {
                    break;
                }
                for (int i6 = 1; i6 < i5; i6++) {
                    int[] iArr4 = new int[4];
                    System.arraycopy(this.M[i3][i5], 0, iArr4, 0, 4);
                    GCMUtil.xor(iArr4, this.M[i3][i6]);
                    this.M[i3][i5 + i6] = iArr4;
                }
                i4 = i5 + i5;
            }
            i3++;
            if (i3 == 32) {
                return;
            }
            if (i3 > 1) {
                this.M[i3][0] = new int[4];
                for (int i7 = 8; i7 > 0; i7 >>= 1) {
                    int[] iArr5 = new int[4];
                    System.arraycopy(this.M[i3 - 2][i7], 0, iArr5, 0, 4);
                    GCMUtil.multiplyP8(iArr5);
                    this.M[i3][i7] = iArr5;
                }
            }
        }
    }

    @Override // org.bouncycastle.crypto.modes.gcm.GCMMultiplier
    public void multiplyH(byte[] bArr) {
        int[] iArr = new int[4];
        for (int i = 15; i >= 0; i--) {
            int[] iArr2 = this.M[i + i][bArr[i] & 15];
            iArr[0] = iArr[0] ^ iArr2[0];
            iArr[1] = iArr[1] ^ iArr2[1];
            iArr[2] = iArr[2] ^ iArr2[2];
            iArr[3] = iArr2[3] ^ iArr[3];
            int[] iArr3 = this.M[i + i + 1][(bArr[i] & 240) >>> 4];
            iArr[0] = iArr[0] ^ iArr3[0];
            iArr[1] = iArr[1] ^ iArr3[1];
            iArr[2] = iArr[2] ^ iArr3[2];
            iArr[3] = iArr3[3] ^ iArr[3];
        }
        Pack.intToBigEndian(iArr[0], bArr, 0);
        Pack.intToBigEndian(iArr[1], bArr, 4);
        Pack.intToBigEndian(iArr[2], bArr, 8);
        Pack.intToBigEndian(iArr[3], bArr, 12);
    }
}
