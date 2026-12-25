package com.dchoc.opengl;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.opengl.GLUtils;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.files.FileHandle;
import com.badlogic.gdx.graphics.Texture;
import com.dchoc.iphonewrappers.FileWrapper;
import com.dchoc.toolkit.AndroidAssetLoader;
import com.dchoc.toolkit.Toolkit;
import java.io.InputStream;
import java.nio.Buffer;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.IntBuffer;
import java.nio.ShortBuffer;
import javax.microedition.khronos.opengles.GL11;

/* JADX INFO: loaded from: classes.dex */
public class OGLTexture {
    public static final int COLOR_DEPTH_4444 = 2;
    public static final int COLOR_DEPTH_5551 = 1;
    public static final int COLOR_DEPTH_565 = 3;
    public static final int COLOR_DEPTH_8888 = 0;
    private static final boolean TEST_SIMULATE_LONG_LOADING_TIME = false;
    private static final boolean TEST_SIMULATE_LONG_UNLOADING_TIME = false;
    private int mColorDepth;
    private String mFilePath;
    private String mFilename;
    private Texture mGdxTexture;
    private int mHeight;
    private int mID;
    private boolean mUseRootDirectory;
    private int mWidth;
    private static int smPreAllocatedBufferSize = 0;
    private static long smTotalSystemMemory = 0;
    private static boolean smUsePreAllocatedBuffer = false;
    private static ByteBuffer smPreAllocatedByteBuffer = null;
    private static IntBuffer smTextureNameBuffer = null;
    private static IntBuffer smUnloadTextureNameBuffer = null;

    public OGLTexture(String str, int i) {
        this.mFilePath = new String("");
        this.mUseRootDirectory = false;
        this.mFilename = str;
        this.mColorDepth = i;
        this.mUseRootDirectory = this.mFilename.charAt(0) == '/' || this.mFilename.startsWith(FileWrapper.FLAT_FILE_HIERARCHY_PREFIX_STR);
        try {
            if (this.mUseRootDirectory) {
                this.mFilePath = new String(this.mFilename + ".png");
            } else {
                this.mFilePath = new String("/assets/" + this.mFilename + ".png");
            }
        } catch (Exception e) {
            System.out.println("OGLTexture.load() - error " + e);
        }
        this.mWidth = 2;
        this.mHeight = 2;
        this.mID = -1;
        if (smTotalSystemMemory == 0) {
            calculateBufferSize();
        }
        if (!GdxOGLBackend.isActive() && smUsePreAllocatedBuffer && smPreAllocatedByteBuffer == null) {
            smPreAllocatedByteBuffer = ByteBuffer.allocateDirect(smPreAllocatedBufferSize);
        }
    }

    public static void calculateBufferSize() {
        smTotalSystemMemory = Runtime.getRuntime().maxMemory();
        int bufferSize = 1048576;
        int screenWidth = Gdx.graphics != null ? Gdx.graphics.getWidth() : Toolkit.getScreenWidth();
        smUsePreAllocatedBuffer = true;
        boolean isHighRes = screenWidth > 500;
        if (smTotalSystemMemory >= 8388608L && isHighRes) {
            bufferSize = 2097152;
        }
        if (smTotalSystemMemory >= 16777216L && isHighRes) {
            bufferSize = 4194304;
        }
        smPreAllocatedBufferSize = bufferSize;
    }

    private static int createTextureID(GL11 gl11) {
        if (smTextureNameBuffer == null) {
            smTextureNameBuffer = BufferUtils.createIntBuffer(1);
        }
        gl11.glGenTextures(1, smTextureNameBuffer);
        return smTextureNameBuffer.get(0);
    }

    public int getColorDepth() {
        return this.mColorDepth;
    }

    public String getFilename() {
        return this.mFilename;
    }

    public int getHeight() {
        return this.mHeight;
    }

    public int getID() {
        return this.mID;
    }

    public int getWidth() {
        return this.mWidth;
    }

    public void load(GL11 gl11) {
        InputStream inputStreamLoadFile;
        boolean z;
        ByteBuffer byteBufferCreateByteBuffer;
        Buffer buffer;
        gl11.glActiveTexture(33984);
        gl11.glEnable(3553);
        int iCreateTextureID = createTextureID(gl11);
        gl11.glBindTexture(3553, iCreateTextureID);
        gl11.glTexParameteri(3553, 10241, 9729);
        gl11.glTexParameteri(3553, 10240, 9729);
        gl11.glTexParameteri(3553, 10242, 33071);
        gl11.glTexParameteri(3553, 10243, 33071);
        try {
            inputStreamLoadFile = this.mUseRootDirectory ? FileWrapper.loadFile(this.mFilePath) : AndroidAssetLoader.open(this.mFilePath);
        } catch (Exception e) {
            System.out.println("OGLTexture.load() - error " + e);
            inputStreamLoadFile = null;
        }
        if (inputStreamLoadFile == null) {
            System.out.println("OGLTexture.load() - unable to load " + this.mFilePath);
            return;
        }
        try {
            Bitmap bitmap = BitmapFactory.decodeStream(inputStreamLoadFile);
            if (bitmap != null) {
                this.mWidth = bitmap.getWidth();
                this.mHeight = bitmap.getHeight();
                GLUtils.texImage2D(3553, 0, bitmap, 0);
                bitmap.recycle();
            } else {
                System.out.println("OGLTexture.load() - BitmapFactory returned null for " + this.mFilePath);
            }
        } catch (Exception e2) {
            System.out.println("OGLTexture.load() - decoder error " + e2);
        }
        try {
            inputStreamLoadFile.close();
        } catch (Exception e3) {
        }
        this.mID = iCreateTextureID;
    }

    public Texture getGdxTexture() {
        if (this.mGdxTexture == null && Gdx.files != null) {
            loadGdx();
        }
        return this.mGdxTexture;
    }

    public void loadGdx() {
        if (this.mGdxTexture != null || Gdx.files == null) {
            return;
        }
        String assetPath = this.mFilePath;
        if (assetPath.startsWith("/assets/")) {
            assetPath = assetPath.substring("/assets/".length());
        } else if (assetPath.startsWith("/")) {
            assetPath = assetPath.substring(1);
        }
        FileHandle handle = Gdx.files.internal(assetPath);
        if (handle.exists()) {
            this.mGdxTexture = new Texture(handle);
            this.mWidth = this.mGdxTexture.getWidth();
            this.mHeight = this.mGdxTexture.getHeight();
            this.mID = this.mGdxTexture.getTextureObjectHandle();
        }
    }

    public void unloadGdx() {
        if (this.mGdxTexture != null) {
            this.mGdxTexture.dispose();
            this.mGdxTexture = null;
            this.mID = -1;
        }
    }

    public void unload(GL11 gl11) {
        unloadGdx();
        if (gl11 == null) {
            return;
        }
        if (smUnloadTextureNameBuffer == null) {
            smUnloadTextureNameBuffer = BufferUtils.createIntBuffer(1);
        }
        smUnloadTextureNameBuffer.clear();
        smUnloadTextureNameBuffer.put(this.mID);
        smUnloadTextureNameBuffer.flip();
        gl11.glDeleteTextures(1, smUnloadTextureNameBuffer);
    }
}
