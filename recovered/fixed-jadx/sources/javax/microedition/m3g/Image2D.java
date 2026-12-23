package javax.microedition.m3g;

/* JADX INFO: loaded from: classes.dex */
public class Image2D extends Object3D {
    public static final int ALPHA = 96;
    public static final int LUMINANCE = 97;
    public static final int LUMINANCE_ALPHA = 98;
    public static final int RGB = 99;
    public static final int RGBA = 100;

    Image2D(int i) {
    }

    public Image2D(int i, int i2, int i3) {
    }

    private Image2D(int i, int i2, int i3, boolean z) {
    }

    public Image2D(int i, int i2, int i3, byte[] bArr) {
    }

    public Image2D(int i, int i2, int i3, byte[] bArr, byte[] bArr2) {
    }

    public Image2D(int i, Object obj) {
    }

    private static native int create(int i, int i2, int i3, byte[] bArr);

    private static int createImage(int i, Object obj) {
        return -1;
    }

    private static native int createMutable(int i, int i2, int i3);

    private static native int createPalettized(int i, int i2, int i3, byte[] bArr, byte[] bArr2);

    private static native int createUninitialized(int i, int i2, int i3, boolean z);

    private native void setRGB(int[] iArr, int i, int i2, int i3, int i4, boolean z);

    public native int getFormat();

    public native int getHeight();

    public native int getWidth();

    public native boolean isMutable();

    public native void set(int i, int i2, int i3, int i4, byte[] bArr);
}
