package com.dchoc.gdx;

import android.os.Bundle;
import com.badlogic.gdx.backends.android.AndroidApplication;
import com.badlogic.gdx.backends.android.AndroidApplicationConfiguration;
import com.dchoc.toolkit.AndroidAssetLoader;
import com.dchoc.toolkit.AndroidStorage;

/**
 * Android launcher for the libGDX-based ZombieGdxGame.
 */
public class ZombieGdxLauncher extends AndroidApplication {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        AndroidAssetLoader.setContext(this);
        AndroidStorage.setContext(this);
        AndroidApplicationConfiguration config = new AndroidApplicationConfiguration();
        config.useAccelerometer = false;
        config.useCompass = false;
        initialize(new ZombieGdxGame(), config);
    }
}
