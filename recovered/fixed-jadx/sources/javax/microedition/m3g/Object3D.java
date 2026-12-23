package javax.microedition.m3g;

/* JADX INFO: loaded from: classes.dex */
public abstract class Object3D {
    boolean ii;
    int swerveHandle;
    Object uo;

    Object3D() {
    }

    Object3D(int i) {
    }

    private native void addAnimationTrackImpl(AnimationTrack animationTrack);

    private static void duplicateHelper(Object3D object3D, Object3D object3D2) {
    }

    private native int duplicateImpl();

    private native int findImpl(int i);

    private native int getAnimationTrackImpl(int i);

    private native int getReferencesImpl(int[] iArr);

    public void addAnimationTrack(AnimationTrack animationTrack) {
    }

    public final native int animate(int i);

    public final Object3D duplicate() {
        return null;
    }

    public Object3D find(int i) {
        return null;
    }

    public AnimationTrack getAnimationTrack(int i) {
        return null;
    }

    public native int getAnimationTrackCount();

    public int getReferences(Object3D[] object3DArr) {
        return -1;
    }

    public native int getUserID();

    public Object getUserObject() {
        return null;
    }

    native int getUserParameterID(int i);

    native int getUserParameterValue(int i, byte[] bArr);

    public native void removeAnimationTrack(AnimationTrack animationTrack);

    native void removeUserParameters();

    public native void setUserID(int i);

    public void setUserObject(Object obj) {
    }
}
