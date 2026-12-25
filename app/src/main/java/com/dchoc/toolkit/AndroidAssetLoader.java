package com.dchoc.toolkit;

import android.content.Context;
import android.util.Log;
import java.io.IOException;
import java.io.InputStream;

/**
 * Modern Android AssetManager stream loader with classpath fallback.
 */
final class AndroidAssetLoader {
    private AndroidAssetLoader() {
    }

    static InputStream open(String path) {
        if (path == null) {
            return null;
        }
        String assetPath = path.startsWith("/") ? path.substring(1) : path;
        Context ctx = DChocMIDlet.getInstance();
        if (ctx != null) {
            try {
                return ctx.getAssets().open(assetPath);
            } catch (IOException e) {
                Log.w("ZombieLine", "AssetManager.open failed for " + assetPath + ", trying classpath", e);
            }
        }
        return AndroidAssetLoader.class.getResourceAsStream(path);
    }
}
