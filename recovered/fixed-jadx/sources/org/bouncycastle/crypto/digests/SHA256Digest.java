package org.bouncycastle.crypto.digests;

import org.bouncycastle.crypto.util.Pack;

/* JADX INFO: loaded from: classes.dex */
public class SHA256Digest extends GeneralDigest {
    private static final int DIGEST_LENGTH = 32;
    static final int[] K = {1116352408, 1899447441, -1245643825, -373957723, 961987163, 1508970993, -1841331548, -1424204075, -670586216, 310598401, 607225278, 1426881987, 1925078388, -2132889090, -1680079193, -1046744716, -459576895, -272742522, 264347078, 604807628, 770255983, 1249150122, 1555081692, 1996064986, -1740746414, -1473132947, -1341970488, -1084653625, -958395405, -710438585, 113926993, 338241895, 666307205, 773529912, 1294757372, 1396182291, 1695183700, 1986661051, -2117940946, -1838011259, -1564481375, -1474664885, -1035236496, -949202525, -778901479, -694614492, -200395387, 275423344, 430227734, 506948616, 659060556, 883997877, 958139571, 1322822218, 1537002063, 1747873779, 1955562222, 2024104815, -2067236844, -1933114872, -1866530822, -1538233109, -1090935817, -965641998};
    private int H1;
    private int H2;
    private int H3;
    private int H4;
    private int H5;
    private int H6;
    private int H7;
    private int H8;
    private int[] X;
    private int xOff;

    public SHA256Digest() {
        this.X = new int[64];
        reset();
    }

    public SHA256Digest(SHA256Digest sHA256Digest) {
        super(sHA256Digest);
        this.X = new int[64];
        this.H1 = sHA256Digest.H1;
        this.H2 = sHA256Digest.H2;
        this.H3 = sHA256Digest.H3;
        this.H4 = sHA256Digest.H4;
        this.H5 = sHA256Digest.H5;
        this.H6 = sHA256Digest.H6;
        this.H7 = sHA256Digest.H7;
        this.H8 = sHA256Digest.H8;
        System.arraycopy(sHA256Digest.X, 0, this.X, 0, sHA256Digest.X.length);
        this.xOff = sHA256Digest.xOff;
    }

    private int Ch(int i, int i2, int i3) {
        return (i & i2) ^ ((i ^ (-1)) & i3);
    }

    private int Maj(int i, int i2, int i3) {
        return ((i & i2) ^ (i & i3)) ^ (i2 & i3);
    }

    private int Sum0(int i) {
        return (((i >>> 2) | (i << 30)) ^ ((i >>> 13) | (i << 19))) ^ ((i >>> 22) | (i << 10));
    }

    private int Sum1(int i) {
        return (((i >>> 6) | (i << 26)) ^ ((i >>> 11) | (i << 21))) ^ ((i >>> 25) | (i << 7));
    }

    private int Theta0(int i) {
        return (((i >>> 7) | (i << 25)) ^ ((i >>> 18) | (i << 14))) ^ (i >>> 3);
    }

    private int Theta1(int i) {
        return (((i >>> 17) | (i << 15)) ^ ((i >>> 19) | (i << 13))) ^ (i >>> 10);
    }

    @Override // org.bouncycastle.crypto.Digest
    public int doFinal(byte[] bArr, int i) {
        finish();
        Pack.intToBigEndian(this.H1, bArr, i);
        Pack.intToBigEndian(this.H2, bArr, i + 4);
        Pack.intToBigEndian(this.H3, bArr, i + 8);
        Pack.intToBigEndian(this.H4, bArr, i + 12);
        Pack.intToBigEndian(this.H5, bArr, i + 16);
        Pack.intToBigEndian(this.H6, bArr, i + 20);
        Pack.intToBigEndian(this.H7, bArr, i + 24);
        Pack.intToBigEndian(this.H8, bArr, i + 28);
        reset();
        return 32;
    }

    @Override // org.bouncycastle.crypto.Digest
    public String getAlgorithmName() {
        return "SHA-256";
    }

    @Override // org.bouncycastle.crypto.Digest
    public int getDigestSize() {
        return 32;
    }

    @Override // org.bouncycastle.crypto.digests.GeneralDigest
    protected void processBlock() {
        for (int i = 16; i <= 63; i++) {
            this.X[i] = Theta1(this.X[i - 2]) + this.X[i - 7] + Theta0(this.X[i - 15]) + this.X[i - 16];
        }
        int i2 = this.H1;
        int i3 = this.H2;
        int i4 = this.H3;
        int i5 = this.H4;
        int i6 = this.H5;
        int i7 = this.H6;
        int i8 = this.H7;
        int iSum0 = i3;
        int iSum1 = i2;
        int iSum2 = i5;
        int iSum3 = i4;
        int i9 = i7;
        int i10 = i6;
        int i11 = this.H8;
        int i12 = i8;
        int i13 = 0;
        for (int i14 = 0; i14 < 8; i14++) {
            int iSum4 = i11 + Sum1(i10) + Ch(i10, i9, i12) + K[i13] + this.X[i13];
            int i15 = iSum2 + iSum4;
            int iSum5 = iSum4 + Sum0(iSum1) + Maj(iSum1, iSum0, iSum3);
            int i16 = i13 + 1;
            int iSum6 = i12 + Sum1(i15) + Ch(i15, i10, i9) + K[i16] + this.X[i16];
            int i17 = iSum3 + iSum6;
            int iSum7 = iSum6 + Sum0(iSum5) + Maj(iSum5, iSum1, iSum0);
            int i18 = i16 + 1;
            int iSum8 = i9 + Sum1(i17) + Ch(i17, i15, i10) + K[i18] + this.X[i18];
            int i19 = iSum0 + iSum8;
            int iSum9 = iSum8 + Sum0(iSum7) + Maj(iSum7, iSum5, iSum1);
            int i20 = i18 + 1;
            int iSum10 = i10 + Sum1(i19) + Ch(i19, i17, i15) + K[i20] + this.X[i20];
            int i21 = iSum1 + iSum10;
            int iSum11 = iSum10 + Sum0(iSum9) + Maj(iSum9, iSum7, iSum5);
            int i22 = i20 + 1;
            int iSum12 = i15 + Sum1(i21) + Ch(i21, i19, i17) + K[i22] + this.X[i22];
            i11 = iSum5 + iSum12;
            iSum2 = iSum12 + Sum0(iSum11) + Maj(iSum11, iSum9, iSum7);
            int i23 = i22 + 1;
            int iSum13 = i17 + Sum1(i11) + Ch(i11, i21, i19) + K[i23] + this.X[i23];
            i12 = iSum7 + iSum13;
            iSum3 = iSum13 + Sum0(iSum2) + Maj(iSum2, iSum11, iSum9);
            int i24 = i23 + 1;
            int iSum14 = i19 + Sum1(i12) + Ch(i12, i11, i21) + K[i24] + this.X[i24];
            i9 = iSum9 + iSum14;
            iSum0 = iSum14 + Sum0(iSum3) + Maj(iSum3, iSum2, iSum11);
            int i25 = i24 + 1;
            int iSum15 = i21 + Sum1(i9) + Ch(i9, i12, i11) + K[i25] + this.X[i25];
            i10 = iSum11 + iSum15;
            iSum1 = iSum15 + Sum0(iSum0) + Maj(iSum0, iSum3, iSum2);
            i13 = i25 + 1;
        }
        this.H1 += iSum1;
        this.H2 += iSum0;
        this.H3 += iSum3;
        this.H4 += iSum2;
        this.H5 += i10;
        this.H6 += i9;
        this.H7 += i12;
        this.H8 += i11;
        this.xOff = 0;
        for (int i26 = 0; i26 < 16; i26++) {
            this.X[i26] = 0;
        }
    }

    @Override // org.bouncycastle.crypto.digests.GeneralDigest
    protected void processLength(long j) {
        if (this.xOff > 14) {
            processBlock();
        }
        this.X[14] = (int) (j >>> 32);
        this.X[15] = (int) ((-1) & j);
    }

    @Override // org.bouncycastle.crypto.digests.GeneralDigest
    protected void processWord(byte[] bArr, int i) {
        int i2 = i + 1;
        int i3 = (bArr[i] << 24) | ((bArr[i2] & 255) << 16);
        int i4 = i2 + 1;
        this.X[this.xOff] = i3 | ((bArr[i4] & 255) << 8) | (bArr[i4 + 1] & 255);
        int i5 = this.xOff + 1;
        this.xOff = i5;
        if (i5 == 16) {
            processBlock();
        }
    }

    @Override // org.bouncycastle.crypto.digests.GeneralDigest, org.bouncycastle.crypto.Digest
    public void reset() {
        super.reset();
        this.H1 = 1779033703;
        this.H2 = -1150833019;
        this.H3 = 1013904242;
        this.H4 = -1521486534;
        this.H5 = 1359893119;
        this.H6 = -1694144372;
        this.H7 = 528734635;
        this.H8 = 1541459225;
        this.xOff = 0;
        for (int i = 0; i != this.X.length; i++) {
            this.X[i] = 0;
        }
    }
}
