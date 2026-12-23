package javax.microedition.m3g;

import java.util.Hashtable;
import javax.microedition.lcdui.Graphics;

/* JADX INFO: loaded from: classes.dex */
public class Graphics3D {
    public static final int ANTIALIAS = 2;
    public static final int DITHER = 4;
    static final int MAXLIGHTS = 256;
    static final int MAXSPRITECROPDIMENSION = 1024;
    static final int MAXTEXTUREDIMENSION = 1024;
    static final int MAXTRANSFORMSPERVERTEX = 2;
    static final int MAXVIEWPORTDIMENSION = 1024;
    static final int NUMTEXTUREUNITS = 2;
    static final int SUPPORTANTIALIASING = 0;
    static final int SUPPORTDITHERING = 0;
    static final int SUPPORTLOCALCAMERALIGHTING = 1;
    static final int SUPPORTMIPMAP = 0;
    static final int SUPPORTPERSPECTIVECORRECTION = 1;
    static final int SUPPORTTRUECOLOR = 0;
    public static final int TRUE_COLOR = 8;
    private static Hashtable properties;
    private Object boundTarget;
    private boolean isGraphics;
    int swerveHandle;

    Graphics3D() {
    }

    Graphics3D(int i) {
    }

    private void bindTarget(Graphics graphics) {
    }

    private native void bindTargetGraphics(Graphics graphics, int i, int i2, int i3, int i4);

    private native void clearImpl(Background background);

    public static final Graphics3D getInstance() {
        return null;
    }

    private static native int getInstanceImpl();

    public static final synchronized Hashtable getProperties() {
        return null;
    }

    private native void releaseTargetGraphics(Graphics graphics);

    private native void renderNode(Node node, Transform transform);

    private native void renderPrimitive(VertexBuffer vertexBuffer, IndexBuffer indexBuffer, Appearance appearance, Transform transform, int i);

    private native void renderWorld(World world);

    private native void setBackBufferImage2D(Image2D image2D);

    private native void setHints(boolean z, int i);

    private native void setViewportImpl(int i, int i2, int i3, int i4);

    public native int addLight(Light light, Transform transform);

    public synchronized void bindTarget(Object obj) {
    }

    public synchronized void bindTarget(Object obj, boolean z, int i) {
    }

    public synchronized void clear(Background background) {
    }

    public synchronized void releaseTarget() {
    }

    public synchronized void render(Node node, Transform transform) {
    }

    public void render(VertexBuffer vertexBuffer, IndexBuffer indexBuffer, Appearance appearance, Transform transform) {
    }

    public synchronized void render(VertexBuffer vertexBuffer, IndexBuffer indexBuffer, Appearance appearance, Transform transform, int i) {
    }

    public synchronized void render(World world) {
    }

    public native void resetLights();

    public native void setCamera(Camera camera, Transform transform);

    public native void setDepthRange(float f, float f2);

    public native void setLight(int i, Light light, Transform transform);

    public void setViewport(int i, int i2, int i3, int i4) {
    }
}
