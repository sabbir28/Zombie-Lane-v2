package javax.microedition.m3g;

/* JADX INFO: loaded from: classes.dex */
public class World extends Group {
    public World() {
    }

    World(int i) {
    }

    private static native int create();

    private native int getActiveCameraImpl();

    private native int getBackgroundImpl();

    private native void setActiveCameraImpl(Camera camera);

    private native void setBackgroundImpl(Background background);

    public Camera getActiveCamera() {
        return null;
    }

    public Background getBackground() {
        return null;
    }

    public void setActiveCamera(Camera camera) {
    }

    public void setBackground(Background background) {
    }
}
