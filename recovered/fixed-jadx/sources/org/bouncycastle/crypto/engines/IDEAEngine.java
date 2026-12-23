package org.bouncycastle.crypto.engines;

import android.support.v4.view.MotionEventCompat;
import org.bouncycastle.crypto.BlockCipher;
import org.bouncycastle.crypto.CipherParameters;
import org.bouncycastle.crypto.DataLengthException;
import org.bouncycastle.crypto.params.KeyParameter;

/* JADX INFO: loaded from: classes.dex */
public class IDEAEngine implements BlockCipher {
    private static final int BASE = 65537;
    protected static final int BLOCK_SIZE = 8;
    private static final int MASK = 65535;
    private int[] workingKey = null;

    private int bytesToWord(byte[] bArr, int i) {
        return ((bArr[i] << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK) + (bArr[i + 1] & 255);
    }

    private int[] expandKey(byte[] bArr) {
        int[] iArr = new int[52];
        if (bArr.length < 16) {
            byte[] bArr2 = new byte[16];
            System.arraycopy(bArr, 0, bArr2, bArr2.length - bArr.length, bArr.length);
            bArr = bArr2;
        }
        for (int i = 0; i < 8; i++) {
            iArr[i] = bytesToWord(bArr, i * 2);
        }
        for (int i2 = 8; i2 < 52; i2++) {
            if ((i2 & 7) < 6) {
                iArr[i2] = (((iArr[i2 - 7] & 127) << 9) | (iArr[i2 - 6] >> 7)) & 65535;
            } else if ((i2 & 7) == 6) {
                iArr[i2] = (((iArr[i2 - 7] & 127) << 9) | (iArr[i2 - 14] >> 7)) & 65535;
            } else {
                iArr[i2] = (((iArr[i2 - 15] & 127) << 9) | (iArr[i2 - 14] >> 7)) & 65535;
            }
        }
        return iArr;
    }

    private int[] generateWorkingKey(boolean z, byte[] bArr) {
        return z ? expandKey(bArr) : invertKey(expandKey(bArr));
    }

    private void ideaFunc(int[] iArr, byte[] bArr, int i, byte[] bArr2, int i2) {
        int iBytesToWord = bytesToWord(bArr, i);
        int i3 = iBytesToWord;
        int iBytesToWord2 = bytesToWord(bArr, i + 2);
        int iBytesToWord3 = bytesToWord(bArr, i + 4);
        int iBytesToWord4 = bytesToWord(bArr, i + 6);
        int i4 = 0;
        for (int i5 = 0; i5 < 8; i5++) {
            int i6 = i4 + 1;
            int iMul = mul(i3, iArr[i4]);
            int i7 = i6 + 1;
            int i8 = (iBytesToWord2 + iArr[i6]) & 65535;
            int i9 = i7 + 1;
            int i10 = (iArr[i7] + iBytesToWord3) & 65535;
            int i11 = i9 + 1;
            int iMul2 = mul(iBytesToWord4, iArr[i9]);
            int i12 = i11 + 1;
            int iMul3 = mul(i10 ^ iMul, iArr[i11]);
            i4 = i12 + 1;
            int iMul4 = mul(((i8 ^ iMul2) + iMul3) & 65535, iArr[i12]);
            int i13 = (iMul3 + iMul4) & 65535;
            i3 = iMul ^ iMul4;
            iBytesToWord4 = iMul2 ^ i13;
            iBytesToWord2 = iMul4 ^ i10;
            iBytesToWord3 = i13 ^ i8;
        }
        int i14 = i4 + 1;
        wordToBytes(mul(i3, iArr[i4]), bArr2, i2);
        int i15 = i14 + 1;
        wordToBytes(iArr[i14] + iBytesToWord3, bArr2, i2 + 2);
        wordToBytes(iArr[i15] + iBytesToWord2, bArr2, i2 + 4);
        wordToBytes(mul(iBytesToWord4, iArr[i15 + 1]), bArr2, i2 + 6);
    }

    private int[] invertKey(int[] iArr) {
        int[] iArr2 = new int[52];
        int iMulInv = mulInv(iArr[0]);
        int iAddInv = addInv(iArr[1]);
        int iAddInv2 = addInv(iArr[2]);
        int i = 4;
        iArr2[51] = mulInv(iArr[3]);
        iArr2[50] = iAddInv2;
        iArr2[49] = iAddInv;
        int i2 = 48;
        iArr2[48] = iMulInv;
        for (int i3 = 1; i3 < 8; i3++) {
            int i4 = i + 1;
            int i5 = iArr[i];
            int i6 = i4 + 1;
            int i7 = i2 - 1;
            iArr2[i7] = iArr[i4];
            int i8 = i7 - 1;
            iArr2[i8] = i5;
            int i9 = i6 + 1;
            int iMulInv2 = mulInv(iArr[i6]);
            int i10 = i9 + 1;
            int iAddInv3 = addInv(iArr[i9]);
            int i11 = i10 + 1;
            int iAddInv4 = addInv(iArr[i10]);
            i = i11 + 1;
            int i12 = i8 - 1;
            iArr2[i12] = mulInv(iArr[i11]);
            int i13 = i12 - 1;
            iArr2[i13] = iAddInv3;
            int i14 = i13 - 1;
            iArr2[i14] = iAddInv4;
            i2 = i14 - 1;
            iArr2[i2] = iMulInv2;
        }
        int i15 = i + 1;
        int i16 = iArr[i];
        int i17 = i15 + 1;
        int i18 = i2 - 1;
        iArr2[i18] = iArr[i15];
        int i19 = i18 - 1;
        iArr2[i19] = i16;
        int i20 = i17 + 1;
        int iMulInv3 = mulInv(iArr[i17]);
        int i21 = i20 + 1;
        int iAddInv5 = addInv(iArr[i20]);
        int i22 = i21 + 1;
        int iAddInv6 = addInv(iArr[i21]);
        int i23 = i19 - 1;
        iArr2[i23] = mulInv(iArr[i22]);
        int i24 = i23 - 1;
        iArr2[i24] = iAddInv6;
        int i25 = i24 - 1;
        iArr2[i25] = iAddInv5;
        iArr2[i25 - 1] = iMulInv3;
        return iArr2;
    }

    private int mul(int i, int i2) {
        int i3;
        if (i == 0) {
            i3 = 65537 - i2;
        } else if (i2 == 0) {
            i3 = 65537 - i;
        } else {
            int i4 = i * i2;
            int i5 = i4 & 65535;
            int i6 = i4 >>> 16;
            i3 = (i5 < i6 ? 1 : 0) + (i5 - i6);
        }
        return i3 & 65535;
    }

    private int mulInv(int i) {
        if (i < 2) {
            return i;
        }
        int i2 = 65537 / i;
        int i3 = 65537 % i;
        int i4 = i;
        int i5 = 1;
        while (i3 != 1) {
            int i6 = i4 / i3;
            i4 %= i3;
            i5 = ((i6 * i2) + i5) & 65535;
            if (i4 == 1) {
                return i5;
            }
            int i7 = i3 / i4;
            i3 %= i4;
            i2 = (i2 + (i7 * i5)) & 65535;
        }
        return (1 - i2) & 65535;
    }

    private void wordToBytes(int i, byte[] bArr, int i2) {
        bArr[i2] = (byte) (i >>> 8);
        bArr[i2 + 1] = (byte) i;
    }

    int addInv(int i) {
        return (0 - i) & 65535;
    }

    @Override // org.bouncycastle.crypto.BlockCipher
    public String getAlgorithmName() {
        return "IDEA";
    }

    @Override // org.bouncycastle.crypto.BlockCipher
    public int getBlockSize() {
        return 8;
    }

    @Override // org.bouncycastle.crypto.BlockCipher
    public void init(boolean z, CipherParameters cipherParameters) {
        if (!(cipherParameters instanceof KeyParameter)) {
            throw new IllegalArgumentException(new StringBuffer().append("invalid parameter passed to IDEA init - ").append(cipherParameters.getClass().getName()).toString());
        }
        this.workingKey = generateWorkingKey(z, ((KeyParameter) cipherParameters).getKey());
    }

    @Override // org.bouncycastle.crypto.BlockCipher
    public int processBlock(byte[] bArr, int i, byte[] bArr2, int i2) {
        if (this.workingKey == null) {
            throw new IllegalStateException("IDEA engine not initialised");
        }
        if (i + 8 > bArr.length) {
            throw new DataLengthException("input buffer too short");
        }
        if (i2 + 8 > bArr2.length) {
            throw new DataLengthException("output buffer too short");
        }
        ideaFunc(this.workingKey, bArr, i, bArr2, i2);
        return 8;
    }

    @Override // org.bouncycastle.crypto.BlockCipher
    public void reset() {
    }
}
