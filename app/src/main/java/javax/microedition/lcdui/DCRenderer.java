package javax.microedition.lcdui;

import android.content.Context;
import android.opengl.GLSurfaceView;
import android.opengl.GLU;
import com.dchoc.opengl.OGLTexture;
import com.dchoc.toolkit.CsvIDs;
import com.dchoc.toolkit.Toolkit;
import java.util.Iterator;
import java.util.concurrent.ConcurrentLinkedQueue;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL;
import javax.microedition.khronos.opengles.GL10;
import javax.microedition.khronos.opengles.GL11;
import javax.microedition.midlet.MIDlet;

/**
 * Robust OpenGL ES 1.1 / 1.0 renderer for Zombie Lane (`com.dchoc.DCiDead`).
 * Handles surface creation, texture loading/unloading queues safely, viewport scaling,
 * and frame rendering with full exception protection and matrix stack safety.
 */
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
        if (_height <= 0) {
            return com.dchoc.toolkit.Toolkit.getScreenHeight();
        }
        return _height;
    }

    /**
     * Returns the actual OpenGL surface width reported to {@link #onSurfaceChanged},
     * keeping HUD/window layout and touch hitboxes 1:1 aligned on edge-to-edge/cutout displays.
     */
    public static int getSurfaceWidth() {
        if (_width <= 0) {
            return com.dchoc.toolkit.Toolkit.getScreenWidth();
        }
        return _width;
    }

    public static boolean isGLReady() {
        return mGLReady;
    }

    public static void sleepUntilTexturesLoaded() {
        int retries = 0;
        while (smLoadTextures != null && smLoadTextures.size() > 0 && retries < 10) {
            retries++;
            try {
                Thread.sleep(50L);
            } catch (Exception e) {
            }
        }
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onDrawFrame(GL10 gl10) {
        if (gl10 == null) {
            return;
        }
        GL11 gl11 = null;
        if (gl10 instanceof GL11) {
            gl11 = (GL11) gl10;
        }

        smFrameCounter++;
        if (smFrameCounter < 0) {
            smFrameCounter = 5;
        }
        if (MIDlet.isPaused() || smFrameCounter < 5) {
            try {
                gl10.glClearColor(1.0f, 1.0f, 1.0f, 0.0f);
                gl10.glClear(16384);
            } catch (Throwable ignored) {
            }
            return;
        }

        // Process texture loading queue safely without concurrent modification
        if (smLoadTextures != null && !smLoadTextures.isEmpty()) {
            synchronized (smProcessingTexturesLock) {
                Iterator<OGLTexture> it = smLoadTextures.iterator();
                while (it.hasNext()) {
                    OGLTexture oGLTexture = it.next();
                    try {
                        if (gl11 != null) {
                            oGLTexture.load(gl11);
                        }
                        it.remove();
                        if (!smActiveTextures.contains(oGLTexture)) {
                            smActiveTextures.add(oGLTexture);
                        }
                    } catch (Throwable t) {
                        it.remove();
                    }
                }
            }
        }

        if (MIDlet.isPaused()) {
            mGLReady = false;
            if (smUnloadTextures != null) {
                smUnloadTextures.clear();
            }
            return;
        }
        mGLReady = true;

        try {
            gl10.glMatrixMode(5889); // GL_PROJECTION
            gl10.glLoadIdentity();
            GLU.gluOrtho2D(gl10, 0.0f, _width, 0.0f, _height);
            gl10.glMatrixMode(5888); // GL_MODELVIEW
            gl10.glLoadIdentity();

            if (isGLReady() && this.mDisplayable != null) {
                GLGraphics gLGraphics = GLGraphics.getInstance();
                if (gl11 != null) {
                    gLGraphics.setGl(gl11);
                }
                this.mDisplayable.paint(gLGraphics);
            }
        } catch (Throwable e) {
            System.out.println("DRAW EXCEPTION! " + e);
            e.printStackTrace();
        }

        // Process texture unloading queue safely without concurrent modification
        if (smUnloadTextures != null && !smUnloadTextures.isEmpty()) {
            synchronized (smProcessingTexturesLock) {
                Iterator<OGLTexture> it2 = smUnloadTextures.iterator();
                while (it2.hasNext()) {
                    OGLTexture oGLTexture2 = it2.next();
                    try {
                        Iterator<OGLTexture> activeIt = smActiveTextures.iterator();
                        while (activeIt.hasNext()) {
                            OGLTexture oGLTexture3 = activeIt.next();
                            if (oGLTexture3.getFilename() != null && oGLTexture3.getFilename().equals(oGLTexture2.getFilename())) {
                                activeIt.remove();
                            }
                        }
                        if (gl11 != null) {
                            oGLTexture2.unload(gl11);
                        }
                        it2.remove();
                    }
                    catch (Throwable t) {
                        it2.remove();
                    }
                }
            }
        }
        Toolkit.sm_okToPaint = false;
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onSurfaceChanged(GL10 gl10, int width, int height) {
        if (gl10 == null) {
            return;
        }

        try {
            // Configure OpenGL viewport to match surface dimensions
            gl10.glViewport(0, 0, width, height);

            // Configure projection matrix
            gl10.glMatrixMode(GL10.GL_PROJECTION);
            gl10.glLoadIdentity();

            // Clear color buffer and set clear color to black
            gl10.glClearColor(0.0f, 0.0f, 0.0f, 1.0f);
            gl10.glClear(GL10.GL_COLOR_BUFFER_BIT);

            // Reset modelview matrix
            gl10.glMatrixMode(GL10.GL_MODELVIEW);
            gl10.glLoadIdentity();
        } catch (Throwable t) {
            System.err.println("Error updating OpenGL surface dimensions: " + t.getMessage());
        }

        _width = width;
        _height = height;
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onSurfaceCreated(GL10 gl10, EGLConfig eGLConfig) {
        if (gl10 == null) {
            return;
        }
        try {
            gl10.glClearColor(0.0f, 0.0f, 0.0f, 1.0f);
            gl10.glHint(CsvIDs.CSVID_OBJECTIVE280, 4354);
            gl10.glHint(CsvIDs.CSVID_OBJECTIVE281, 4354);
        } catch (Throwable ignored) {
        }
        mLoadingComplete = false;
        mGL = gl10;
        mGLReady = false;
    }
}
