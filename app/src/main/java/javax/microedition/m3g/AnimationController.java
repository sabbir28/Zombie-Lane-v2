package javax.microedition.m3g;

/* JADX INFO: loaded from: classes.dex */
public class AnimationController extends Object3D {
    public AnimationController() {
    }

    AnimationController(int i) {
    }

    private static native int create();

    public native int getActiveIntervalEnd();

    public native int getActiveIntervalStart();

    public native float getPosition(int i);

    public native float getSpeed();

    public native float getWeight();

    public native void setActiveInterval(int i, int i2);

    public native void setPosition(float f, int i);

    public native void setSpeed(float f, int i);

    public native void setWeight(float f);
}
