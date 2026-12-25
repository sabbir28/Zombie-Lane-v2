package javax.microedition.lcdui;

import javax.microedition.khronos.opengles.GL;

/* JADX INFO: loaded from: classes.dex */
public interface IDCView {
    void createGraphicsContext();

    void destroyGraphicsContext();

    void doDraw();

    void doRequestRender();

    GL getGraphicsContext();

    boolean isGraphicsContextReady();
}
