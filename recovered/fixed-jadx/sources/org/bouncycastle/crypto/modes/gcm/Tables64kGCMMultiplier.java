package org.bouncycastle.crypto.modes.gcm;

import java.lang.reflect.Array;
import org.bouncycastle.crypto.util.Pack;

/* JADX INFO: loaded from: classes.dex */
public class Tables64kGCMMultiplier implements GCMMultiplier {
    private final int[][][] M = (int[][][]) Array.newInstance((Class<?>) int[].class, 16, 256);

    @Override // org.bouncycastle.crypto.modes.gcm.GCMMultiplier
    public void init(byte[] bArr) {
        this.M[0][0] = new int[4];
        this.M[0][128] = GCMUtil.asInts(bArr);
        for (int i = 64; i >= 1; i >>= 1) {
            int[] iArr = new int[4];
            System.arraycopy(this.M[0][i + i], 0, iArr, 0, 4);
            GCMUtil.multiplyP(iArr);
            this.M[0][i] = iArr;
        }
        int i2 = 0;
        while (true) {
            int i3 = 2;
            while (true) {
                int i4 = i3;
                if (i4 >= 256) {
                    break;
                }
                for (int i5 = 1; i5 < i4; i5++) {
                    int[] iArr2 = new int[4];
                    System.arraycopy(this.M[i2][i4], 0, iArr2, 0, 4);
                    GCMUtil.xor(iArr2, this.M[i2][i5]);
                    this.M[i2][i4 + i5] = iArr2;
                }
                i3 = i4 + i4;
            }
            i2++;
            if (i2 == 16) {
                return;
            }
            this.M[i2][0] = new int[4];
            for (int i6 = 128; i6 > 0; i6 >>= 1) {
                int[] iArr3 = new int[4];
                System.arraycopy(this.M[i2 - 1][i6], 0, iArr3, 0, 4);
                GCMUtil.multiplyP8(iArr3);
                this.M[i2][i6] = iArr3;
            }
        }
    }

    @Override // org.bouncycastle.crypto.modes.gcm.GCMMultiplier
    public void multiplyH(byte[] bArr) {
        int[] iArr = new int[4];
        for (int i = 15; i >= 0; i--) {
            int[] iArr2 = this.M[i][bArr[i] & 255];
            iArr[0] = iArr[0] ^ iArr2[0];
            iArr[1] = iArr[1] ^ iArr2[1];
            iArr[2] = iArr[2] ^ iArr2[2];
            iArr[3] = iArr2[3] ^ iArr[3];
        }
        Pack.intToBigEndian(iArr[0], bArr, 0);
        Pack.intToBigEndian(iArr[1], bArr, 4);
        Pack.intToBigEndian(iArr[2], bArr, 8);
        Pack.intToBigEndian(iArr[3], bArr, 12);
    }
}
