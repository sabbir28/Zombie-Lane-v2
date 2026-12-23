package javax.microedition.m3g;

/* JADX INFO: loaded from: classes.dex */
public class VertexBuffer extends Object3D {
    public VertexBuffer() {
    }

    VertexBuffer(int i) {
    }

    private static native int create();

    private native int getColorsImpl();

    private native int getNormalsImpl();

    private native int getPositionsImpl(float[] fArr);

    private native int getTexCoordsImpl(int i, float[] fArr);

    private native void setColorsImpl(VertexArray vertexArray);

    private native void setNormalsImpl(VertexArray vertexArray);

    private native void setPositionsImpl(VertexArray vertexArray, float f, float[] fArr);

    private native void setTexCoordsImpl(int i, VertexArray vertexArray, float f, float[] fArr);

    public VertexArray getColors() {
        return null;
    }

    public native int getDefaultColor();

    public VertexArray getNormals() {
        return null;
    }

    public VertexArray getPositions(float[] fArr) {
        return null;
    }

    public VertexArray getTexCoords(int i, float[] fArr) {
        return null;
    }

    public native int getVertexCount();

    public void setColors(VertexArray vertexArray) {
    }

    public native void setDefaultColor(int i);

    public void setNormals(VertexArray vertexArray) {
    }

    public void setPositions(VertexArray vertexArray, float f, float[] fArr) {
    }

    public void setTexCoords(int i, VertexArray vertexArray, float f, float[] fArr) {
    }
}
