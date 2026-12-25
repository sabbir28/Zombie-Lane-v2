package com.dchoc.toolkit;

import android.content.Context;
import android.util.Log;
import java.io.IOException;
import java.io.InputStream;

/**
 * Modern Android AssetManager stream loader with classpath fallback.
 */
public final class AndroidAssetLoader {
    private static Context sContext;

    private AndroidAssetLoader() {
    }

    public static void setContext(Context context) {
        sContext = context != null ? context.getApplicationContext() : null;
    }

    public static Context getContext() {
        return sContext != null ? sContext : DChocMIDlet.getInstance();
    }

    public static InputStream open(String path) {
        if (path == null) {
            return null;
        }
        String assetPath = path;
        if (assetPath.startsWith("/assets/")) {
            assetPath = assetPath.substring("/assets/".length());
        } else if (assetPath.startsWith("assets/")) {
            assetPath = assetPath.substring("assets/".length());
        } else if (assetPath.startsWith("/")) {
            assetPath = assetPath.substring(1);
        }
        Context ctx = sContext != null ? sContext : DChocMIDlet.getInstance();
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
