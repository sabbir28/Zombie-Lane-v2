package javax.microedition.m3g;

/* JADX INFO: loaded from: classes.dex */
public class RayIntersection {
    int swerveHandle;

    public RayIntersection() {
    }

    RayIntersection(int i) {
    }

    private static native int create();

    private native int getIntersectedImpl();

    public native float getDistance();

    public Node getIntersected() {
        return null;
    }

    public native float getNormalX();

    public native float getNormalY();

    public native float getNormalZ();

    public native void getRay(float[] fArr);

    public native int getSubmeshIndex();

    public native float getTextureS(int i);

    public native float getTextureT(int i);
}
