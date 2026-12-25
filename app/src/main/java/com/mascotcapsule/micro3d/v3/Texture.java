package com.mascotcapsule.micro3d.v3;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class Texture {
    boolean isModel;
    int p;

    public Texture(String str, boolean z) throws IOException {
    }

    public Texture(byte[] bArr, boolean z) {
    }

    private native void closeI();

    private native int makeI(byte[] bArr, boolean z);

    public final void dispose() {
    }
}
