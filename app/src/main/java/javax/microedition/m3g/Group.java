package javax.microedition.m3g;

/* JADX INFO: loaded from: classes.dex */
public class Group extends Node {
    public Group() {
    }

    Group(int i) {
    }

    private native void addChildImpl(Node node);

    private static native int create();

    private native int getChildImpl(int i);

    private native boolean pickCamera(int i, float f, float f2, Camera camera, RayIntersection rayIntersection);

    private native boolean pickNode(int i, float f, float f2, float f3, float f4, float f5, float f6, RayIntersection rayIntersection);

    public void addChild(Node node) {
    }

    public Node getChild(int i) {
        return null;
    }

    public native int getChildCount();

    public boolean pick(int i, float f, float f2, float f3, float f4, float f5, float f6, RayIntersection rayIntersection) {
        return false;
    }

    public boolean pick(int i, float f, float f2, Camera camera, RayIntersection rayIntersection) {
        return false;
    }

    public native void removeChild(Node node);
}
