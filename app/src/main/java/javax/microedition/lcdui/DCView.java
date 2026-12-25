package javax.microedition.lcdui;

import android.content.Context;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import javax.microedition.khronos.opengles.GL;

/* JADX INFO: loaded from: classes.dex */
public class DCView extends View implements IDCView {
    private Displayable displayable;

    public DCView(Context context, Displayable displayable) {
        super(context);
        this.displayable = displayable;
    }

    @Override // javax.microedition.lcdui.IDCView
    public void createGraphicsContext() {
    }

    @Override // javax.microedition.lcdui.IDCView
    public void destroyGraphicsContext() {
    }

    @Override // javax.microedition.lcdui.IDCView
    public void doDraw() {
        postInvalidate();
    }

    @Override // javax.microedition.lcdui.IDCView
    public void doRequestRender() {
    }

    @Override // javax.microedition.lcdui.IDCView
    public GL getGraphicsContext() {
        return null;
    }

    @Override // javax.microedition.lcdui.IDCView
    public boolean isGraphicsContextReady() {
        return true;
    }

    @Override // android.view.View
    protected void onDraw(android.graphics.Canvas canvas) {
        GLGraphics gLGraphics = GLGraphics.getInstance();
        gLGraphics.setCanvas(canvas);
        this.displayable.paint(gLGraphics);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        this.displayable.keyPressed(i);
        return true;
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        this.displayable.keyReleased(i);
        return true;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.displayable.pointerPressed((int) motionEvent.getX(), (int) motionEvent.getY());
        }
        if (motionEvent.getAction() == 1) {
            this.displayable.pointerReleased((int) motionEvent.getX(), (int) motionEvent.getY());
        }
        if (motionEvent.getAction() == 2) {
            this.displayable.pointerDragged((int) motionEvent.getX(), (int) motionEvent.getY());
        }
        return true;
    }
}
