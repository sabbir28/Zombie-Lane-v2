package javax.microedition.midlet;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Bundle;
import android.os.Process;
import android.util.Log;
import android.view.Window;
import com.dchoc.idead.GameEngine;
import com.dchoc.toolkit.Toolkit;
import java.io.IOException;
import java.util.Vector;
import javax.microedition.io.ConnectionNotFoundException;
import javax.microedition.lcdui.DCRenderer;
import javax.microedition.sensor.AccelerometerConnection;
import javax.microedition.sensor.DataListener;

/* JADX INFO: loaded from: classes.dex */
public abstract class MIDlet extends Activity {
    private static final int ACCELEROMETER_BUFFER_SIZE = 1;
    private static MIDlet instance;
    private static boolean mPaused;
    private static Window window;
    private AccelerometerConnection accelerometerConnection = null;
    private DataListener dataListener = null;
    private static Vector<Integer> pids = new Vector<>();
    private static boolean pauseable = true;
    private static boolean isCreated = false;

    public MIDlet() {
        instance = this;
    }

    /**
     * Uses the live {@link DCRenderer} surface height when available so OpenGL viewport,
     * HUD/window positioning, and {@code DCSurfaceView.onTouchEvent} share identical coordinates.
     */
    public static int getHeight() {
        int surfaceHeight = DCRenderer.getSurfaceHeight();
        if (surfaceHeight > 0) {
            return surfaceHeight;
        }
        return window != null ? window.getWindowManager().getDefaultDisplay().getHeight() : 480;
    }

    public static final MIDlet getMIDletInstance() {
        return instance;
    }

    /**
     * Uses the live {@link DCRenderer} surface width when available so immersive/cutout
     * displays do not offset {@code GLGraphics} or HUD hitboxes relative to touch events.
     */
    public static int getWidth() {
        int surfaceWidth = DCRenderer.getSurfaceWidth();
        if (surfaceWidth > 0) {
            return surfaceWidth;
        }
        return window != null ? window.getWindowManager().getDefaultDisplay().getWidth() : 800;
    }

    public static boolean isPaused() {
        return mPaused;
    }

    protected abstract void destroyApp(boolean z) throws MIDletStateChangeException;

    public final String getAppProperty(String str) {
        return null;
    }

    public final void notifyDestroyed() {
        pids.removeAllElements();
        finish();
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        Log.i("LCM", "MIDlet.onConfigurationChanged");
        super.onConfigurationChanged(configuration);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        android.os.StrictMode.setThreadPolicy(new android.os.StrictMode.ThreadPolicy.Builder().permitAll().build());
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            @Override
            public void uncaughtException(Thread thread, Throwable throwable) {
                final String trace = Log.getStackTraceString(throwable);
                Log.e("ZombieLaneCrash", trace);
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        android.os.Looper.prepare();
                        try {
                            new android.app.AlertDialog.Builder(MIDlet.this)
                                .setTitle("Crash Report")
                                .setMessage(trace)
                                .setCancelable(false)
                                .setNeutralButton("Copy", new android.content.DialogInterface.OnClickListener() {
                                    @Override
                                    public void onClick(android.content.DialogInterface dialog, int which) {
                                        android.content.ClipboardManager cm = (android.content.ClipboardManager) getSystemService(CLIPBOARD_SERVICE);
                                        if (cm != null) {
                                            cm.setPrimaryClip(android.content.ClipData.newPlainText("Crash Report", trace));
                                        }
                                        android.widget.Toast.makeText(MIDlet.this, "Copied to clipboard", android.widget.Toast.LENGTH_SHORT).show();
                                    }
                                })
                                .setPositiveButton("Close", new android.content.DialogInterface.OnClickListener() {
                                    @Override
                                    public void onClick(android.content.DialogInterface dialog, int which) {
                                        Process.killProcess(Process.myPid());
                                        System.exit(1);
                                    }
                                })
                                .show();
                            android.os.Looper.loop();
                        } catch (Throwable ignored) {
                            Process.killProcess(Process.myPid());
                            System.exit(1);
                        }
                    }
                }).start();
                try {
                    Thread.sleep(60000L);
                } catch (InterruptedException ignored) {
                }
            }
        });
        pids.add(Integer.valueOf(Process.myPid()));
        if (isCreated) {
            if (pids.size() > 1) {
                Process.killProcess(pids.get(0).intValue());
            }
            startActivity(new Intent(instance, instance.getClass()));
            System.exit(0);
        }
        isCreated = true;
        window = instance.getWindow();
        window.requestFeature(1);
        window.addFlags(128);
        window.setFlags(1024, 1024);
        setVolumeControlStream(3);
        Log.i("LCM", "MIDlet.onCreate");
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        Log.i("LCM", "MIDlet.onDestroy");
        Log.e("AJ", "MIDLet$onDestroy");
        super.onDestroy();
        try {
            if (this.accelerometerConnection != null) {
                try {
                    this.accelerometerConnection.close();
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
            DCRenderer.mGLReady = false;
            DCRenderer.smUnloadTextures.clear();
            DCRenderer.smLoadTextures.clear();
            DCRenderer.smActiveTextures.clear();
            destroyApp(true);
        } catch (MIDletStateChangeException e2) {
            e2.printStackTrace();
        }
    }

    @Override // android.app.Activity
    protected void onPause() {
        Log.i("LCM", "MIDlet.onPause");
        mPaused = true;
        Toolkit.pauseMidlet(pauseable);
        Log.e("AJ", "MIDLet$onPause GameEngine.loading " + GameEngine.loading + " GameEngine.reloading " + GameEngine.reloading);
        if (GameEngine.loading || GameEngine.reloading) {
            DCRenderer.mGLReady = false;
            DCRenderer.smUnloadTextures.clear();
            try {
                notifyDestroyed();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        if (this.accelerometerConnection != null) {
            this.dataListener = this.accelerometerConnection.getDataListener();
            this.accelerometerConnection.removeDataListener();
        }
        super.onPause();
    }

    @Override // android.app.Activity
    protected void onResume() {
        Log.i("LCM", "MIDlet.onResume");
        mPaused = false;
        try {
            if (pauseable) {
                startApp();
            }
        } catch (MIDletStateChangeException e) {
        }
        if (this.accelerometerConnection != null) {
            this.accelerometerConnection.setDataListener(this.dataListener, 1);
        }
        super.onResume();
    }

    protected abstract void pauseApp();

    public final boolean platformRequest(String str) throws ConnectionNotFoundException {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
            return false;
        } catch (ActivityNotFoundException e) {
            throw new ConnectionNotFoundException();
        }
    }

    public void setAccelerometerConnection(AccelerometerConnection accelerometerConnection) {
        this.accelerometerConnection = accelerometerConnection;
    }

    public void setPauseable(boolean z) {
        pauseable = z;
    }

    protected abstract void startApp() throws MIDletStateChangeException;
}
