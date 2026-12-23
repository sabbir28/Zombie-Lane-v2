package javax.microedition.m3g;

import java.io.IOException;
import java.io.InputStream;
import javax.microedition.lcdui.Image;

/* JADX INFO: loaded from: classes.dex */
public class Loader {
    static int BLOCK_SIZE = 0;
    static final int ERROR_ABORT = -2;
    static final int ERROR_DATAPASTEOF = -11;
    static final int ERROR_INVALIDBODY = -8;
    static final int ERROR_INVALIDCHECKSUM = -9;
    static final int ERROR_INVALIDHEADER = -7;
    static final int ERROR_NONE = -1;
    static final int ERROR_NOTFOUND = -3;
    static final int ERROR_READ = -4;
    static final int ERROR_UNABLETOCREATE = -5;
    static final int ERROR_UNABLETOFREE = -6;
    static final int ERROR_UNKNOWN = -10;
    static int m3gIdentifierLength;
    int swerveHandle;

    Loader() {
    }

    Loader(int i) {
    }

    static Image createImage(String str) throws IOException {
        return null;
    }

    static Image createImage(byte[] bArr, int i, int i2) {
        return null;
    }

    private static native int createImpl();

    private Object3D[] createRoots() {
        return null;
    }

    static int getImageHeight(Image image) {
        return -1;
    }

    static void getImageRGB(Image image, int[] iArr, int i, int i2, int i3, int i4, int i5, int i6) {
    }

    static int getImageWidth(Image image) {
        return -1;
    }

    private native int getRootImpl(int i);

    static boolean isOpaque(Image image) {
        return false;
    }

    private static boolean isRelative(String str) {
        return false;
    }

    public static Object3D[] load(String str) throws IOException {
        return null;
    }

    public static Object3D[] load(byte[] bArr, int i) throws IOException {
        return null;
    }

    private static Object3D[] loadHelper(String str, boolean z) throws IOException {
        return null;
    }

    private static Object3D[] loadHelper(byte[] bArr, int i, boolean z) throws IOException {
        return null;
    }

    static InputStream openInputStream(String str) throws IOException {
        return null;
    }

    private void processXREFs(String str) throws IOException {
    }

    private static String resolveURI(String str, String str2) {
        return null;
    }

    native int getRootCount();

    native int getXREFName(byte[] bArr);

    native boolean getbContainsExtensions();

    native int onData(byte[] bArr, int i, int i2);

    native int onDataEnd();

    native int onDataStart(boolean z);

    native void onError(int i);

    native void resolveXREF(Object3D object3D);
}
