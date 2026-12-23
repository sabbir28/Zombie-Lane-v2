package org.bouncycastle.crypto.engines;

import org.bouncycastle.crypto.BlockCipher;
import org.bouncycastle.crypto.CipherParameters;
import org.bouncycastle.crypto.DataLengthException;
import org.bouncycastle.crypto.params.KeyParameter;

/* JADX INFO: loaded from: classes.dex */
public class RC6Engine implements BlockCipher {
    private static final int LGW = 5;
    private static final int P32 = -1209970333;
    private static final int Q32 = -1640531527;
    private static final int _noRounds = 20;
    private static final int bytesPerWord = 4;
    private static final int wordSize = 32;
    private int[] _S = null;
    private boolean forEncryption;

    private int bytesToWord(byte[] bArr, int i) {
        int i2 = 0;
        for (int i3 = 3; i3 >= 0; i3--) {
            i2 = (i2 << 8) + (bArr[i3 + i] & 255);
        }
        return i2;
    }

    private int decryptBlock(byte[] bArr, int i, byte[] bArr2, int i2) {
        int iBytesToWord = bytesToWord(bArr, i);
        int iBytesToWord2 = bytesToWord(bArr, i + 4);
        int iBytesToWord3 = bytesToWord(bArr, i + 8);
        int iBytesToWord4 = bytesToWord(bArr, i + 12);
        int i3 = iBytesToWord3 - this._S[43];
        int i4 = iBytesToWord - this._S[42];
        int i5 = 20;
        while (i5 >= 1) {
            int iRotateLeft = rotateLeft(((i4 * 2) + 1) * i4, 5);
            int iRotateLeft2 = rotateLeft(((i3 * 2) + 1) * i3, 5);
            int iRotateRight = rotateRight(iBytesToWord2 - this._S[(i5 * 2) + 1], iRotateLeft) ^ iRotateLeft2;
            int iRotateRight2 = rotateRight(iBytesToWord4 - this._S[i5 * 2], iRotateLeft2) ^ iRotateLeft;
            i5--;
            int i6 = i3;
            i3 = iRotateRight;
            iBytesToWord2 = i4;
            i4 = iRotateRight2;
            iBytesToWord4 = i6;
        }
        int i7 = iBytesToWord4 - this._S[1];
        int i8 = iBytesToWord2 - this._S[0];
        wordToBytes(i4, bArr2, i2);
        wordToBytes(i8, bArr2, i2 + 4);
        wordToBytes(i3, bArr2, i2 + 8);
        wordToBytes(i7, bArr2, i2 + 12);
        return 16;
    }

    private int encryptBlock(byte[] bArr, int i, byte[] bArr2, int i2) {
        int i3 = 1;
        int iBytesToWord = bytesToWord(bArr, i);
        int iBytesToWord2 = bytesToWord(bArr, i + 4);
        int iBytesToWord3 = bytesToWord(bArr, i + 8);
        int iBytesToWord4 = bytesToWord(bArr, i + 12);
        int i4 = this._S[0] + iBytesToWord2;
        int i5 = this._S[1] + iBytesToWord4;
        int i6 = iBytesToWord;
        int i7 = i4;
        int i8 = iBytesToWord3;
        while (i3 <= 20) {
            int iRotateLeft = rotateLeft(((i7 * 2) + 1) * i7, 5);
            int iRotateLeft2 = rotateLeft(((i5 * 2) + 1) * i5, 5);
            int iRotateLeft3 = rotateLeft(i6 ^ iRotateLeft, iRotateLeft2) + this._S[i3 * 2];
            int iRotateLeft4 = rotateLeft(i8 ^ iRotateLeft2, iRotateLeft) + this._S[(i3 * 2) + 1];
            i3++;
            i6 = i7;
            i7 = iRotateLeft4;
            i8 = i5;
            i5 = iRotateLeft3;
        }
        int i9 = this._S[42] + i6;
        int i10 = this._S[43] + i8;
        wordToBytes(i9, bArr2, i2);
        wordToBytes(i7, bArr2, i2 + 4);
        wordToBytes(i10, bArr2, i2 + 8);
        wordToBytes(i5, bArr2, i2 + 12);
        return 16;
    }

    private int rotateLeft(int i, int i2) {
        return (i << i2) | (i >>> (-i2));
    }

    private int rotateRight(int i, int i2) {
        return (i >>> i2) | (i << (-i2));
    }

    private void setKey(byte[] bArr) {
        if ((bArr.length + 3) / 4 == 0) {
        }
        int[] iArr = new int[((bArr.length + 4) - 1) / 4];
        for (int length = bArr.length - 1; length >= 0; length--) {
            iArr[length / 4] = (iArr[length / 4] << 8) + (bArr[length] & 255);
        }
        this._S = new int[44];
        this._S[0] = P32;
        for (int i = 1; i < this._S.length; i++) {
            this._S[i] = this._S[i - 1] + Q32;
        }
        int length2 = iArr.length > this._S.length ? iArr.length * 3 : this._S.length * 3;
        int length3 = 0;
        int length4 = 0;
        int iRotateLeft = 0;
        int iRotateLeft2 = 0;
        for (int i2 = 0; i2 < length2; i2++) {
            int[] iArr2 = this._S;
            iRotateLeft2 = rotateLeft(iRotateLeft2 + this._S[length4] + iRotateLeft, 3);
            iArr2[length4] = iRotateLeft2;
            iRotateLeft = rotateLeft(iArr[length3] + iRotateLeft2 + iRotateLeft, iRotateLeft + iRotateLeft2);
            iArr[length3] = iRotateLeft;
            length4 = (length4 + 1) % this._S.length;
            length3 = (length3 + 1) % iArr.length;
        }
    }

    private void wordToBytes(int i, byte[] bArr, int i2) {
        for (int i3 = 0; i3 < 4; i3++) {
            bArr[i3 + i2] = (byte) i;
            i >>>= 8;
        }
    }

    @Override // org.bouncycastle.crypto.BlockCipher
    public String getAlgorithmName() {
        return "RC6";
    }

    @Override // org.bouncycastle.crypto.BlockCipher
    public int getBlockSize() {
        return 16;
    }

    @Override // org.bouncycastle.crypto.BlockCipher
    public void init(boolean z, CipherParameters cipherParameters) {
        if (!(cipherParameters instanceof KeyParameter)) {
            throw new IllegalArgumentException(new StringBuffer().append("invalid parameter passed to RC6 init - ").append(cipherParameters.getClass().getName()).toString());
        }
        this.forEncryption = z;
        setKey(((KeyParameter) cipherParameters).getKey());
    }

    @Override // org.bouncycastle.crypto.BlockCipher
    public int processBlock(byte[] bArr, int i, byte[] bArr2, int i2) {
        int blockSize = getBlockSize();
        if (this._S == null) {
            throw new IllegalStateException("RC6 engine not initialised");
        }
        if (i + blockSize > bArr.length) {
            throw new DataLengthException("input buffer too short");
        }
        if (blockSize + i2 > bArr2.length) {
            throw new DataLengthException("output buffer too short");
        }
        return this.forEncryption ? encryptBlock(bArr, i, bArr2, i2) : decryptBlock(bArr, i, bArr2, i2);
    }

    @Override // org.bouncycastle.crypto.BlockCipher
    public void reset() {
    }
}
