package javax.microedition.m3g;

/* JADX INFO: loaded from: classes.dex */
public class Appearance extends Object3D {
    public Appearance() {
    }

    Appearance(int i) {
    }

    private static native int create();

    private native int getCompositingModeImpl();

    private native int getFogImpl();

    private native int getMaterialImpl();

    private native int getPolygonModeImpl();

    private native int getTextureImpl(int i);

    private native void setCompositingModeImpl(CompositingMode compositingMode);

    private native void setFogImpl(Fog fog);

    private native void setMaterialImpl(Material material);

    private native void setPolygonModeImpl(PolygonMode polygonMode);

    private native void setTextureImpl(int i, Texture2D texture2D);

    public CompositingMode getCompositingMode() {
        return null;
    }

    public Fog getFog() {
        return null;
    }

    public native int getLayer();

    public Material getMaterial() {
        return null;
    }

    public PolygonMode getPolygonMode() {
        return null;
    }

    public Texture2D getTexture(int i) {
        return null;
    }

    public void setCompositingMode(CompositingMode compositingMode) {
    }

    public void setFog(Fog fog) {
    }

    public native void setLayer(int i);

    public void setMaterial(Material material) {
    }

    public void setPolygonMode(PolygonMode polygonMode) {
    }

    public void setTexture(int i, Texture2D texture2D) {
    }
}
