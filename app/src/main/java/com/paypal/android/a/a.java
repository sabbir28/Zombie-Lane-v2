package com.paypal.android.a;

import com.dchoc.hud.HUDObject;
import java.io.ByteArrayOutputStream;
import java.io.FilterOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.util.zip.GZIPOutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    private static final byte[] a = {65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 43, 47};
    private static final byte[] b = {-9, -9, -9, -9, -9, -9, -9, -9, -9, -5, -5, -9, -9, -5, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -5, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, 62, -9, -9, -9, 63, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, -9, -9, -9, -1, -9, -9, -9, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, -9, -9, -9, -9, -9, -9, 26, HUDObject.TYPE_INPUT_FIELD, HUDObject.TYPE_RED_COUNTER, HUDObject.TYPE_COLLECTIBLE_HELPER, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, -9, -9, -9, -9};
    private static final byte[] c = {65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 45, 95};
    private static final byte[] d = {-9, -9, -9, -9, -9, -9, -9, -9, -9, -5, -5, -9, -9, -5, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -5, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, 62, -9, -9, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, -9, -9, -9, -1, -9, -9, -9, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, -9, -9, -9, -9, 63, -9, 26, HUDObject.TYPE_INPUT_FIELD, HUDObject.TYPE_RED_COUNTER, HUDObject.TYPE_COLLECTIBLE_HELPER, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, -9, -9, -9, -9};
    private static final byte[] e = {45, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 95, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122};
    private static final byte[] f = {-9, -9, -9, -9, -9, -9, -9, -9, -9, -5, -5, -9, -9, -5, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -5, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, -9, 0, -9, -9, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -9, -9, -9, -1, -9, -9, -9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, HUDObject.TYPE_INPUT_FIELD, HUDObject.TYPE_RED_COUNTER, HUDObject.TYPE_COLLECTIBLE_HELPER, 30, 31, 32, 33, 34, 35, 36, -9, -9, -9, -9, 37, -9, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, -9, -9, -9, -9};

    /* JADX INFO: renamed from: com.paypal.android.a.a$a, reason: collision with other inner class name */
    public static class C0007a extends FilterOutputStream {
        private boolean a;
        private int b;
        private byte[] c;
        private int d;
        private int e;
        private boolean f;
        private byte[] g;
        private boolean h;
        private int i;
        private byte[] j;

        public C0007a(OutputStream outputStream, int i) {
            super(outputStream);
            this.f = (i & 8) != 8;
            this.a = (i & 1) == 1;
            this.d = this.a ? 3 : 4;
            this.c = new byte[this.d];
            this.b = 0;
            this.e = 0;
            this.h = false;
            this.g = new byte[4];
            this.i = i;
            this.j = a.b(i);
        }

        @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
        public final void close() throws IOException {
            if (this.b > 0) {
                if (!this.a) {
                    throw new IOException("Base64 input not properly padded.");
                }
                this.out.write(a.a(this.g, this.c, this.b, this.i));
                this.b = 0;
            }
            super.close();
            this.c = null;
            this.out = null;
        }

        @Override // java.io.FilterOutputStream, java.io.OutputStream
        public final void write(int i) throws IOException {
            if (this.a) {
                byte[] bArr = this.c;
                int i2 = this.b;
                this.b = i2 + 1;
                bArr[i2] = (byte) i;
                if (this.b >= this.d) {
                    this.out.write(a.a(this.g, this.c, this.d, this.i));
                    this.e += 4;
                    if (this.f && this.e >= 76) {
                        this.out.write(10);
                        this.e = 0;
                    }
                    this.b = 0;
                    return;
                }
                return;
            }
            if (this.j[i & 127] <= -5) {
                if (this.j[i & 127] != -5) {
                    throw new IOException("Invalid character in Base64 data.");
                }
                return;
            }
            byte[] bArr2 = this.c;
            int i3 = this.b;
            this.b = i3 + 1;
            bArr2[i3] = (byte) i;
            if (this.b >= this.d) {
                this.out.write(this.g, 0, a.a(this.c, 0, this.g, 0, this.i));
                this.b = 0;
            }
        }

        @Override // java.io.FilterOutputStream, java.io.OutputStream
        public final void write(byte[] bArr, int i, int i2) throws IOException {
            for (int i3 = 0; i3 < i2; i3++) {
                write(bArr[i + i3]);
            }
        }
    }

    private a() {
    }

    static /* synthetic */ int a(byte[] bArr, int i, byte[] bArr2, int i2, int i3) {
        return b(bArr, 0, bArr2, 0, i3);
    }

    public static String a(byte[] bArr, int i) {
        return a(bArr, 0, bArr.length, 8);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v11, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v2, types: [com.paypal.android.a.a$a] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    /* JADX WARN: Type inference failed for: r2v5, types: [com.paypal.android.a.a$a] */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* JADX WARN: Type inference failed for: r2v8 */
    /* JADX WARN: Type inference failed for: r2v9, types: [com.paypal.android.a.a$a, java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v10 */
    /* JADX WARN: Type inference failed for: r3v11, types: [java.util.zip.GZIPOutputStream] */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.util.zip.GZIPOutputStream] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v5, types: [java.util.zip.GZIPOutputStream] */
    /* JADX WARN: Type inference failed for: r3v6 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r3v8 */
    /* JADX WARN: Type inference failed for: r3v9 */
    private static String a(byte[] bArr, int i, int i2, int i3) throws Throwable {
        ByteArrayOutputStream byteArrayOutputStream;
        String str = null;
        int i4 = i3 & 8;
        int c0007a = i3 & 2;
        int gZIPOutputStream = 2;
        try {
            if (c0007a != 2) {
                boolean z = i4 == 0;
                int i5 = (i2 << 2) / 3;
                byte[] bArr2 = new byte[(z ? i5 / 76 : 0) + i5 + (i2 % 3 > 0 ? 4 : 0)];
                int i6 = i2 - 2;
                int i7 = 0;
                int i8 = 0;
                int i9 = 0;
                while (i8 < i6) {
                    a(bArr, i8, 3, bArr2, i9, i3);
                    int i10 = i7 + 4;
                    if (z && i10 == 76) {
                        bArr2[i9 + 4] = 10;
                        i9++;
                        i10 = 0;
                    }
                    i8 += 3;
                    i9 += 4;
                    i7 = i10;
                }
                if (i8 < i2) {
                    a(bArr, i8, i2 - i8, bArr2, i9, i3);
                    i9 += 4;
                }
                try {
                    return new String(bArr2, 0, i9, "UTF-8");
                } catch (UnsupportedEncodingException e2) {
                    return new String(bArr2, 0, i9);
                }
            }
            try {
                byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    c0007a = new C0007a(byteArrayOutputStream, i3 | 1);
                    try {
                        gZIPOutputStream = new GZIPOutputStream(c0007a);
                        try {
                            gZIPOutputStream.write(bArr, 0, i2);
                            gZIPOutputStream.close();
                            try {
                                gZIPOutputStream.close();
                            } catch (Exception e3) {
                            }
                            try {
                                c0007a.close();
                            } catch (Exception e4) {
                            }
                            try {
                                byteArrayOutputStream.close();
                            } catch (Exception e5) {
                            }
                            try {
                                c0007a = "UTF-8";
                                str = new String(byteArrayOutputStream.toByteArray(), "UTF-8");
                            } catch (UnsupportedEncodingException e6) {
                                str = new String(byteArrayOutputStream.toByteArray());
                            }
                        } catch (IOException e7) {
                            e = e7;
                            e.printStackTrace();
                            try {
                                gZIPOutputStream.close();
                            } catch (Exception e8) {
                            }
                            try {
                                c0007a.close();
                            } catch (Exception e9) {
                            }
                            try {
                                byteArrayOutputStream.close();
                            } catch (Exception e10) {
                            }
                        }
                    } catch (IOException e11) {
                        e = e11;
                        gZIPOutputStream = 0;
                    } catch (Throwable th) {
                        gZIPOutputStream = 0;
                        th = th;
                    }
                } catch (IOException e12) {
                    e = e12;
                    c0007a = 0;
                    gZIPOutputStream = 0;
                } catch (Throwable th2) {
                    c0007a = 0;
                    gZIPOutputStream = 0;
                    th = th2;
                }
            } catch (IOException e13) {
                e = e13;
                c0007a = 0;
                gZIPOutputStream = 0;
                byteArrayOutputStream = null;
            } catch (Throwable th3) {
                c0007a = 0;
                gZIPOutputStream = 0;
                byteArrayOutputStream = null;
                th = th3;
            }
            return str;
        } catch (Throwable th4) {
            th = th4;
        }
        try {
            gZIPOutputStream.close();
        } catch (Exception e14) {
        }
        try {
            c0007a.close();
        } catch (Exception e15) {
        }
        try {
            byteArrayOutputStream.close();
            throw th;
        } catch (Exception e16) {
            throw th;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private static byte[] a(byte[] bArr, int i, int i2, byte[] bArr2, int i3, int i4) {
        byte[] bArr3;
        if ((i4 & 16) == 16) {
            bArr3 = c;
        } else {
            bArr3 = (i4 & 32) == 32 ? e : a;
        }
        int i5 = (i2 > 2 ? (bArr[i + 2] << 24) >>> 24 : 0) | (i2 > 1 ? (bArr[i + 1] << 24) >>> 16 : 0) | (i2 > 0 ? (bArr[i] << 24) >>> 8 : 0);
        switch (i2) {
            case 1:
                bArr2[i3] = bArr3[i5 >>> 18];
                bArr2[i3 + 1] = bArr3[(i5 >>> 12) & 63];
                bArr2[i3 + 2] = 61;
                bArr2[i3 + 3] = 61;
                return bArr2;
            case 2:
                bArr2[i3] = bArr3[i5 >>> 18];
                bArr2[i3 + 1] = bArr3[(i5 >>> 12) & 63];
                bArr2[i3 + 2] = bArr3[(i5 >>> 6) & 63];
                bArr2[i3 + 3] = 61;
                return bArr2;
            case 3:
                bArr2[i3] = bArr3[i5 >>> 18];
                bArr2[i3 + 1] = bArr3[(i5 >>> 12) & 63];
                bArr2[i3 + 2] = bArr3[(i5 >>> 6) & 63];
                bArr2[i3 + 3] = bArr3[i5 & 63];
                return bArr2;
            default:
                return bArr2;
        }
    }

    static /* synthetic */ byte[] a(byte[] bArr, byte[] bArr2, int i, int i2) {
        a(bArr2, 0, i, bArr, 0, i2);
        return bArr;
    }

    private static int b(byte[] bArr, int i, byte[] bArr2, int i2, int i3) {
        byte[] bArrB = b(i3);
        if (bArr[i + 2] == 61) {
            bArr2[i2] = (byte) ((((bArrB[bArr[i + 1]] & 255) << 12) | ((bArrB[bArr[i]] & 255) << 18)) >>> 16);
            return 1;
        }
        if (bArr[i + 3] == 61) {
            int i4 = ((bArrB[bArr[i + 2]] & 255) << 6) | ((bArrB[bArr[i]] & 255) << 18) | ((bArrB[bArr[i + 1]] & 255) << 12);
            bArr2[i2] = (byte) (i4 >>> 16);
            bArr2[i2 + 1] = (byte) (i4 >>> 8);
            return 2;
        }
        try {
            int i5 = ((bArrB[bArr[i]] & 255) << 18) | ((bArrB[bArr[i + 1]] & 255) << 12) | ((bArrB[bArr[i + 2]] & 255) << 6) | (bArrB[bArr[i + 3]] & 255);
            bArr2[i2] = (byte) (i5 >> 16);
            bArr2[i2 + 1] = (byte) (i5 >> 8);
            bArr2[i2 + 2] = (byte) i5;
            return 3;
        } catch (Exception e2) {
            System.out.println("" + ((int) bArr[i]) + ": " + ((int) bArrB[bArr[i]]));
            System.out.println("" + ((int) bArr[i + 1]) + ": " + ((int) bArrB[bArr[i + 1]]));
            System.out.println("" + ((int) bArr[i + 2]) + ": " + ((int) bArrB[bArr[i + 2]]));
            System.out.println("" + ((int) bArr[i + 3]) + ": " + ((int) bArrB[bArr[i + 3]]));
            return -1;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final byte[] b(int i) {
        if ((i & 16) == 16) {
            return d;
        }
        return (i & 32) == 32 ? f : b;
    }
}
