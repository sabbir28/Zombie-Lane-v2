package javax.microedition.lcdui;

import android.content.Context;
import android.opengl.GLSurfaceView;
import android.opengl.GLU;
import com.dchoc.opengl.OGLTexture;
import com.dchoc.toolkit.CsvIDs;
import com.dchoc.toolkit.Toolkit;
import java.util.concurrent.ConcurrentLinkedQueue;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL;
import javax.microedition.khronos.opengles.GL10;
import javax.microedition.khronos.opengles.GL11;
import javax.microedition.midlet.MIDlet;

/* JADX INFO: loaded from: classes.dex */
public class DCRenderer implements GLSurfaceView.Renderer {
    private static int _height;
    private static int _width;
    private static GL mGL;
    private Context mContext;
    private Displayable mDisplayable;
    public static boolean mGLReady = false;
    public static boolean mLoadingComplete = false;
    public static boolean smDrawLoadingScreen = false;
    public static ConcurrentLinkedQueue<OGLTexture> smLoadTextures = new ConcurrentLinkedQueue<>();
    public static ConcurrentLinkedQueue<OGLTexture> smUnloadTextures = new ConcurrentLinkedQueue<>();
    public static ConcurrentLinkedQueue<OGLTexture> smActiveTextures = new ConcurrentLinkedQueue<>();
    public static Object smProcessingTexturesLock = new Object();
    public static int smFrameCounter = 0;

    public static class Texture {
        public int colorDepth;
        public String filename;
    }

    public DCRenderer(Context context, Displayable displayable) {
        this.mContext = context;
        this.mDisplayable = displayable;
    }

    public static GL getGL() {
        return mGL;
    }

    public static int getSurfaceHeight() {
        return _height;
    }

    /**
     * Returns the actual OpenGL surface width reported to {@link #onSurfaceChanged},
     * keeping HUD/window layout and touch hitboxes 1:1 aligned on edge-to-edge/cutout displays.
     */
    public static int getSurfaceWidth() {
        return _width;
    }

    public static boolean isGLReady() {
        return mGLReady;
    }

    public static void sleepUntilTexturesLoaded() {
        int retries = 0;
        while (smLoadTextures.size() > 0 && retries < 10) {
            retries++;
            try {
                Thread.sleep(50L);
            } catch (Exception e) {
            }
        }
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onDrawFrame(GL10 gl10) {
        GL11 gl11 = (GL11) gl10;
        smFrameCounter++;
        if (smFrameCounter < 0) {
            smFrameCounter = 5;
        }
        if (MIDlet.isPaused() || smFrameCounter < 5) {
            gl11.glDisable(CsvIDs.CSVID_OBJECTIVE255);
            gl11.glClearColor(1.0f, 1.0f, 1.0f, 0.0f);
            gl11.glClear(16384);
            gl11.glEnable(CsvIDs.CSVID_OBJECTIVE255);
        }
        if (smLoadTextures != null && smLoadTextures.size() > 0) {
            synchronized (smProcessingTexturesLock) {
                for (OGLTexture oGLTexture : smLoadTextures) {
                    oGLTexture.load((GL11) gl10);
                    smLoadTextures.remove(oGLTexture);
                    if (!smActiveTextures.contains(oGLTexture)) {
                        smActiveTextures.add(oGLTexture);
                    }
                }
            }
        }
        if (MIDlet.isPaused()) {
            mGLReady = false;
            smUnloadTextures.clear();
            return;
        }
        mGLReady = true;
        gl11.glMatrixMode(5889);
        gl11.glLoadIdentity();
        GLU.gluOrtho2D(gl11, 0.0f, _width, 0.0f, _height);
        gl11.glMatrixMode(5888);
        gl11.glLoadIdentity();
        if (isGLReady()) {
            try {
                GLGraphics gLGraphics = GLGraphics.getInstance();
                gLGraphics.setGl(gl11);
                this.mDisplayable.paint(gLGraphics);
                gl11.glPopMatrix();
            } catch (Exception e) {
                System.out.println("DRAW EXCEPTION! " + e);
                e.printStackTrace();
            }
        }
        if (smUnloadTextures != null && smUnloadTextures.size() > 0) {
            synchronized (smProcessingTexturesLock) {
                for (OGLTexture oGLTexture2 : smUnloadTextures) {
                    for (OGLTexture oGLTexture3 : smActiveTextures) {
                        if (oGLTexture3.getFilename().equals(oGLTexture2.getFilename())) {
                            smActiveTextures.remove(oGLTexture3);
                        }
                    }
                    oGLTexture2.unload((GL11) gl10);
                    smUnloadTextures.remove(oGLTexture2);
                }
            }
        }
        Toolkit.sm_okToPaint = false;
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onSurfaceChanged(GL10 gl10, int i, int i2) {
        GL11 gl11 = (GL11) gl10;
        gl11.glViewport(0, 0, i, i2);
        gl11.glMatrixMode(5889);
        gl11.glLoadIdentity();
        gl11.glDisable(CsvIDs.CSVID_OBJECTIVE255);
        gl11.glClear(16384);
        gl11.glClearColor(0.0f, 0.0f, 0.0f, 1.0f);
        gl11.glEnable(CsvIDs.CSVID_OBJECTIVE255);
        gl11.glMatrixMode(5888);
        gl11.glLoadIdentity();
        _width = i;
        _height = i2;
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onSurfaceCreated(GL10 gl10, EGLConfig eGLConfig) {
        GL11 gl11 = (GL11) gl10;
        gl11.glClearColor(0.0f, 0.0f, 0.0f, 1.0f);
        gl11.glHint(CsvIDs.CSVID_OBJECTIVE280, 4354);
        gl11.glHint(CsvIDs.CSVID_OBJECTIVE281, 4354);
        mLoadingComplete = false;
        mGL = gl11;
        mGLReady = false;
    }
}
