package com.mascotcapsule.micro3d.v3;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class Figure {
    private Texture[] myTextureArray;
    private Texture myTextureNow;
    private int p;

    public Figure(String str) throws IOException {
    }

    public Figure(byte[] bArr) {
    }

    private native void closeI();

    private native int makeI(byte[] bArr);

    private native void setPat(int i);

    private native void setPos(ActionTable actionTable, int i, int i2);

    public final void dispose() {
    }

    public final native int getNumPattern();

    public final int getNumTextures() {
        return -1;
    }

    public final Texture getTexture() {
        return null;
    }

    public final void selectTexture(int i) {
    }

    public final void setPattern(int i) {
    }

    public final void setPosture(ActionTable actionTable, int i, int i2) {
    }

    public final void setTexture(Texture texture) {
    }

    public final void setTexture(Texture[] textureArr) {
    }
}
