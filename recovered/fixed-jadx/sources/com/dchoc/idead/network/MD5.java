package com.dchoc.idead.network;

import org.bouncycastle.crypto.digests.MD5Digest;

/* JADX INFO: loaded from: classes.dex */
public class MD5 {
    private static final char[] HEX_VALUES = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};

    private static String bytesToHex(byte[] bArr) {
        char[] cArr = new char[bArr.length * 2];
        for (int i = 0; i < bArr.length; i++) {
            int i2 = (bArr[i] + 256) % 256;
            cArr[(i * 2) + 0] = HEX_VALUES[i2 >> 4];
            cArr[(i * 2) + 1] = HEX_VALUES[i2 & 15];
        }
        return new String(cArr);
    }

    public static String create(String str) {
        byte[] bytes = str.getBytes();
        MD5Digest mD5Digest = new MD5Digest();
        mD5Digest.update(bytes, 0, bytes.length);
        byte[] bArr = new byte[mD5Digest.getDigestSize()];
        mD5Digest.doFinal(bArr, 0);
        return bytesToHex(bArr);
    }
}
