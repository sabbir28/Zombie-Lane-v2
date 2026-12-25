package com.dchoc.opengl;

import javax.microedition.lcdui.DCRenderer;

/* JADX INFO: loaded from: classes.dex */
public class OGLTextureManager {
    public static final int INITIAL_TEXTURE_CAPACITY = 256;

    public static OGLTexture loadTexture(int i, int i2) {
        return loadTexture("" + i, i2);
    }

    public static OGLTexture loadTexture(String str, int i) {
        OGLTexture oGLTexture;
        OGLTexture oGLTexture2 = new OGLTexture(str, i);
        OGLTexture oGLTexture3 = null;
        synchronized (DCRenderer.smProcessingTexturesLock) {
            for (OGLTexture oGLTexture4 : DCRenderer.smActiveTextures) {
                if (str.equals(oGLTexture4.getFilename())) {
                    oGLTexture3 = oGLTexture4;
                    break;
                }
            }
            if (oGLTexture3 != null) {
                for (OGLTexture oGLTexture5 : DCRenderer.smUnloadTextures) {
                    if (str.equals(oGLTexture5.getFilename())) {
                        DCRenderer.smUnloadTextures.remove(oGLTexture5);
                    }
                }
                oGLTexture = oGLTexture3;
            } else {
                DCRenderer.smLoadTextures.add(oGLTexture2);
                oGLTexture = oGLTexture2;
            }
        }
        return oGLTexture;
    }

    public static void unloadTexture(OGLTexture oGLTexture) {
        synchronized (DCRenderer.smProcessingTexturesLock) {
            DCRenderer.smUnloadTextures.add(oGLTexture);
        }
    }
}
