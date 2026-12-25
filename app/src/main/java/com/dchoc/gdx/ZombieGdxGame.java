package com.dchoc.gdx;

import com.badlogic.gdx.ApplicationAdapter;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.files.FileHandle;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.graphics.g2d.BitmapFont;
import com.badlogic.gdx.graphics.g2d.SpriteBatch;

/**
 * Core libGDX ApplicationAdapter entry point for Zombie Lane.
 * Verifies packed asset access (r1, res.bin) and renders on-screen status.
 */
public class ZombieGdxGame extends ApplicationAdapter {
    private SpriteBatch batch;
    private BitmapFont font;
    private String statusText = "Initializing ZombieGdxGame...";

    @Override
    public void create() {
        batch = new SpriteBatch();
        font = new BitmapFont();
        font.getData().setScale(2.0f);

        FileHandle r1 = Gdx.files.internal("r1");
        FileHandle resBin = Gdx.files.internal("res.bin");
        if (r1.exists() && resBin.exists()) {
            statusText = "libGDX Active | r1: " + r1.length() + " bytes | res.bin: " + resBin.length() + " bytes";
        } else {
            statusText = "libGDX Active | Missing r1 or res.bin in assets/";
        }
        Gdx.app.log("ZombieGdx", statusText);
    }

    @Override
    public void render() {
        Gdx.gl.glClearColor(0.08f, 0.10f, 0.12f, 1f);
        Gdx.gl.glClear(GL20.GL_COLOR_BUFFER_BIT);
        batch.begin();
        font.draw(batch, statusText, 40f, Gdx.graphics.getHeight() / 2f);
        batch.end();
    }

    @Override
    public void dispose() {
        if (font != null) {
            font.dispose();
        }
        if (batch != null) {
            batch.dispose();
        }
    }
}
