package com.dchoc.gdx;

import com.badlogic.gdx.ApplicationAdapter;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.files.FileHandle;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.graphics.g2d.BitmapFont;
import com.badlogic.gdx.graphics.g2d.SpriteBatch;
import com.dchoc.idead.GameEngine;

/**
 * Core libGDX ApplicationAdapter entry point for Zombie Lane.
 * Bridges libGDX lifecycle, delta timing, and touch input to GameEngine.
 */
public class ZombieGdxGame extends ApplicationAdapter {
    private SpriteBatch batch;
    private BitmapFont font;
    private String statusText = "Initializing ZombieGdxGame...";
    private boolean wasTouched = false;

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

    private void dispatchTouchInput(GameEngine engine) {
        boolean isTouched = Gdx.input.isTouched();
        if (!isTouched && !wasTouched) {
            return;
        }
        int x = Gdx.input.getX();
        int y = Gdx.input.getY();
        int action;
        if (isTouched && !wasTouched) {
            action = 0; // pressed
        } else if (isTouched) {
            action = 2; // dragged
        } else {
            action = 1; // released
        }
        wasTouched = isTouched;
        int[][] pointers = new int[][]{{x, y, action, 0}};
        int[] actions = new int[]{action};
        engine.touchEventOccurred(pointers, actions);
    }

    @Override
    public void render() {
        Gdx.gl.glClearColor(0.08f, 0.10f, 0.12f, 1f);
        Gdx.gl.glClear(GL20.GL_COLOR_BUFFER_BIT);

        GameEngine engine = GameEngine.getInstance();
        if (engine != null) {
            int deltaMs = Math.max(1, (int) (Gdx.graphics.getDeltaTime() * 1000f));
            dispatchTouchInput(engine);
            engine.logicUpdate(deltaMs);
            engine.doDraw();
            engine.doPostDraw();
            return;
        }

        batch.begin();
        font.draw(batch, statusText, 40f, Gdx.graphics.getHeight() / 2f);
        batch.end();
    }

    @Override
    public void pause() {
        GameEngine engine = GameEngine.getInstance();
        if (engine != null) {
            engine.pauseGame();
        }
    }

    @Override
    public void resume() {
        GameEngine engine = GameEngine.getInstance();
        if (engine != null) {
            engine.resumeGame();
        }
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
