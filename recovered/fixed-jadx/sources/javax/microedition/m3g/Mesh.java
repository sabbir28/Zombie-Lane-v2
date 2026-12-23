package javax.microedition.m3g;

/* JADX INFO: loaded from: classes.dex */
public class Mesh extends Node {
    Mesh(int i) {
    }

    public Mesh(VertexBuffer vertexBuffer, IndexBuffer indexBuffer, Appearance appearance) {
    }

    public Mesh(VertexBuffer vertexBuffer, IndexBuffer[] indexBufferArr, Appearance[] appearanceArr) {
    }

    private static native int createMultiSubmesh(VertexBuffer vertexBuffer, int[] iArr, int[] iArr2);

    private static native int createSingleSubmesh(VertexBuffer vertexBuffer, IndexBuffer indexBuffer, Appearance appearance);

    private native int getAppearanceImpl(int i);

    private native int getIndexBufferImpl(int i);

    private native int getVertexBufferImpl();

    private native void setAppearanceImpl(int i, Appearance appearance);

    public Appearance getAppearance(int i) {
        return null;
    }

    public IndexBuffer getIndexBuffer(int i) {
        return null;
    }

    public native int getSubmeshCount();

    public VertexBuffer getVertexBuffer() {
        return null;
    }

    public void setAppearance(int i, Appearance appearance) {
    }
}
