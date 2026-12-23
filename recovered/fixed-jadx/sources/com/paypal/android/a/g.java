package com.paypal.android.a;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class g {
    private static byte[] a;
    private static g b = null;

    public static void a() {
        if (b == null) {
            b = new g();
        }
        a = b.b("com/paypal/android/utils/data/data.bin");
    }

    public static byte[] a(int i, int i2) {
        return a(i, i2, a);
    }

    public static byte[] a(int i, int i2, byte[] bArr) {
        byte[] bArr2 = new byte[i2];
        System.arraycopy(bArr, i, bArr2, 0, i2);
        return bArr2;
    }

    public static byte[] a(String str) {
        return b.b(str);
    }

    public static void b() {
        a = null;
        b = null;
    }

    private byte[] b(String str) throws Throwable {
        ByteArrayOutputStream byteArrayOutputStream;
        ByteArrayOutputStream byteArrayOutputStream2;
        InputStream inputStream;
        InputStream resourceAsStream;
        InputStream inputStream2 = null;
        byteArray = null;
        byteArray = null;
        byteArray = null;
        byteArray = null;
        byteArray = null;
        byte[] byteArray = null;
        try {
            ClassLoader classLoader = getClass().getClassLoader();
            if (classLoader != null) {
                resourceAsStream = classLoader.getResourceAsStream(str);
                if (resourceAsStream != null) {
                    try {
                        byteArrayOutputStream = new ByteArrayOutputStream();
                        try {
                            byte[] bArr = new byte[1024];
                            while (true) {
                                int i = resourceAsStream.read(bArr, 0, bArr.length);
                                if (i == -1) {
                                    break;
                                }
                                byteArrayOutputStream.write(bArr, 0, i);
                                Thread.yield();
                            }
                            byteArray = byteArrayOutputStream.toByteArray();
                            try {
                                byteArrayOutputStream.close();
                            } catch (Throwable th) {
                            }
                            if (resourceAsStream != null) {
                                try {
                                    resourceAsStream.close();
                                } catch (Throwable th2) {
                                }
                            }
                        } catch (IOException e) {
                            inputStream = resourceAsStream;
                            byteArrayOutputStream2 = byteArrayOutputStream;
                            if (byteArrayOutputStream2 != null) {
                                try {
                                    byteArrayOutputStream2.close();
                                } catch (Throwable th3) {
                                }
                            }
                            if (inputStream != null) {
                                try {
                                    inputStream.close();
                                } catch (Throwable th4) {
                                }
                            }
                        } catch (Throwable th5) {
                            inputStream2 = resourceAsStream;
                            th = th5;
                            if (byteArrayOutputStream != null) {
                                try {
                                    byteArrayOutputStream.close();
                                } catch (Throwable th6) {
                                }
                            }
                            if (inputStream2 == null) {
                                throw th;
                            }
                            try {
                                inputStream2.close();
                                throw th;
                            } catch (Throwable th7) {
                                throw th;
                            }
                        }
                    } catch (IOException e2) {
                        inputStream = resourceAsStream;
                        byteArrayOutputStream2 = null;
                    } catch (Throwable th8) {
                        byteArrayOutputStream = null;
                        inputStream2 = resourceAsStream;
                        th = th8;
                    }
                }
                return byteArray;
            }
            resourceAsStream = null;
            if (resourceAsStream != null) {
                try {
                    resourceAsStream.close();
                } catch (Throwable th9) {
                }
            }
        } catch (IOException e3) {
            byteArrayOutputStream2 = null;
            inputStream = null;
        } catch (Throwable th10) {
            th = th10;
            byteArrayOutputStream = null;
        }
        return byteArray;
    }
}
