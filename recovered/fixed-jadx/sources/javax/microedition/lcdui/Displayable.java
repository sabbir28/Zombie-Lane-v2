package javax.microedition.lcdui;

import javax.microedition.khronos.opengles.GL;
import javax.microedition.midlet.MIDlet;

/* JADX INFO: loaded from: classes.dex */
public abstract class Displayable {
    protected static DCSurfaceView view;

    public static void destroyView() {
        view = null;
    }

    public static IDCView getView() {
        return view;
    }

    protected GL getGraphicsContext() {
        return view.getGraphicsContext();
    }

    public int getHeight() {
        return MIDlet.getHeight();
    }

    public int getWidth() {
        return MIDlet.getWidth();
    }

    protected abstract void keyEventWithChars(int i, int i2, char[] cArr);

    protected abstract void keyPressed(int i);

    protected abstract void keyReleased(int i);

    protected abstract void keyRepeated(int i);

    protected abstract void paint(GLGraphics gLGraphics);

    protected abstract void pointerDragged(int i, int i2);

    protected abstract void pointerPressed(int i, int i2);

    protected abstract void pointerReleased(int i, int i2);

    protected void setView(MIDlet mIDlet) {
        switch (1) {
            case 1:
                view = new DCSurfaceView(mIDlet, this);
                break;
        }
        view.setFocusable(true);
        view.setFocusableInTouchMode(true);
    }
}
