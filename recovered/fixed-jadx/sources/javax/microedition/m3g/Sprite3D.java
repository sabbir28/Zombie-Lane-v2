package javax.microedition.m3g;

/* JADX INFO: loaded from: classes.dex */
public class Sprite3D extends Node {
    Sprite3D(int i) {
    }

    public Sprite3D(boolean z, Image2D image2D, Appearance appearance) {
    }

    private static native int create(boolean z, Image2D image2D, Appearance appearance);

    private native int getAppearanceImpl();

    private native int getImageImpl();

    private native void setAppearanceImpl(Appearance appearance);

    private native void setImageImpl(Image2D image2D);

    public Appearance getAppearance() {
        return null;
    }

    public native int getCropHeight();

    public native int getCropWidth();

    public native int getCropX();

    public native int getCropY();

    public Image2D getImage() {
        return null;
    }

    public native boolean isScaled();

    public void setAppearance(Appearance appearance) {
    }

    public native void setCrop(int i, int i2, int i3, int i4);

    public void setImage(Image2D image2D) {
    }
}
