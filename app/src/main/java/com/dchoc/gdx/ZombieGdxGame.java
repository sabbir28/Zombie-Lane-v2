package com.dchoc.gdx;

import com.badlogic.gdx.ApplicationAdapter;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.files.FileHandle;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.graphics.OrthographicCamera;
import com.badlogic.gdx.graphics.Texture;
import com.badlogic.gdx.graphics.g2d.BitmapFont;
import com.badlogic.gdx.graphics.g2d.SpriteBatch;
import com.dchoc.idead.Game;
import com.dchoc.idead.GameEngine;
import com.dchoc.opengl.GdxOGLBackend;
import com.dchoc.opengl.OGL;
import java.util.ArrayList;
import java.util.List;

/**
 * Core libGDX ApplicationAdapter entry point for Zombie Lane.
 * Loads and renders real PNG sprite sheets from assets/bundle_* and bridges input to GameEngine.
 */
public class ZombieGdxGame extends ApplicationAdapter {
    private static final String[] SAMPLE_TEXTURES = new String[]{
        "bundle_0/1.png",
        "bundle_0/2.png",
        "bundle_0/3.png",
        "bundle_1/1.png",
        "bundle_1/2.png",
        "bundle_10/1.png",
        "bundle_100/1.png"
    };

    private SpriteBatch batch;
    private BitmapFont font;
    private OrthographicCamera camera;
    private final List<Texture> textures = new ArrayList<>();
    private final List<String> textureNames = new ArrayList<>();
    private int currentTextureIndex = 0;
    private String statusText = "Initializing ZombieGdxGame...";
    private String engineStatus = "Engine: not started";
    private boolean engineActive = false;
    private boolean loadingComplete = false;
    private int loadingStep = 0;
    private boolean wasTouched = false;

    @Override
    public void create() {
        batch = new SpriteBatch();
        font = new BitmapFont();
        font.getData().setScale(2.0f);
        camera = new OrthographicCamera();
        camera.setToOrtho(false, Gdx.graphics.getWidth(), Gdx.graphics.getHeight());

        for (String path : SAMPLE_TEXTURES) {
            FileHandle fh = Gdx.files.internal(path);
            if (fh.exists()) {
                try {
                    textures.add(new Texture(fh));
                    textureNames.add(path);
                } catch (Exception e) {
                    Gdx.app.error("ZombieGdx", "Failed to load texture: " + path, e);
                }
            }
        }

        FileHandle r1 = Gdx.files.internal("r1");
        statusText = "libGDX Active | Loaded " + textures.size() + " PNG sheets | r1: "
                + (r1.exists() ? r1.length() + "B" : "missing") + " | Tap to cycle";
        Gdx.app.log("ZombieGdx", statusText);

        try {
            GdxOGLBackend.init();
            OGL.init();
            Game.getInstance().init(new GdxApplicationControl());
            if (GameEngine.getInstance() != null) {
                engineActive = true;
                engineStatus = "Engine: RUNNING";
            } else {
                engineStatus = "Engine: null";
            }
            Gdx.app.log("ZombieGdx", engineStatus);
        } catch (Throwable t) {
            engineActive = false;
            engineStatus = "Engine init: " + t.getClass().getSimpleName() + ": " + t.getMessage();
            Gdx.app.error("ZombieGdx", engineStatus, t);
        }
    }

    @Override
    public void resize(int width, int height) {
        GdxOGLBackend.resize(width, height);
        if (camera != null) {
            camera.setToOrtho(false, width, height);
            camera.update();
        }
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
        if (engineActive && engine != null) {
            if (!loadingComplete) {
                try {
                    engine.load(loadingStep);
                } catch (Throwable t) {
                    Gdx.app.error("ZombieGdx", "load(" + loadingStep + ") warning: " + t.getClass().getSimpleName() + ": " + t.getMessage(), t);
                }
                loadingStep++;
                engineStatus = "Loading Zombie Lane: " + loadingStep + "%";
                if (loadingStep >= 100) {
                    loadingComplete = true;
                    try {
                        if (engine.getState() == 0) {
                            engine.changeState(2);
                        }
                        engineStatus = "Engine: RUNNING (state=" + engine.getState() + ")";
                    } catch (Throwable t) {
                        engineStatus = "changeState(2): " + t.getClass().getSimpleName() + ": " + t.getMessage();
                        Gdx.app.error("ZombieGdx", engineStatus, t);
                    }
                }
            } else {
                try {
                    int deltaMs = Math.max(1, (int) (Gdx.graphics.getDeltaTime() * 1000f));
                    dispatchTouchInput(engine);
                    engine.logicUpdate(deltaMs);
                    GdxOGLBackend.beginFrame();
                    engine.doDraw();
                    engine.doPostDraw();
                    GdxOGLBackend.endFrame();
                    return;
                } catch (Throwable t) {
                    GdxOGLBackend.endFrame();
                    engineActive = false;
                    engineStatus = "Engine runtime: " + t.getClass().getSimpleName() + ": " + t.getMessage();
                    Gdx.app.error("ZombieGdx", engineStatus, t);
                }
            }
        }

        if (Gdx.input.justTouched() && !textures.isEmpty()) {
            currentTextureIndex = (currentTextureIndex + 1) % textures.size();
        }

        camera.update();
        batch.setProjectionMatrix(camera.combined);
        batch.begin();
        if (!textures.isEmpty()) {
            Texture tex = textures.get(currentTextureIndex);
            float scale = Math.min(
                    (Gdx.graphics.getWidth() * 0.85f) / tex.getWidth(),
                    (Gdx.graphics.getHeight() * 0.70f) / tex.getHeight()
            );
            float drawW = tex.getWidth() * scale;
            float drawH = tex.getHeight() * scale;
            float drawX = (Gdx.graphics.getWidth() - drawW) / 2f;
            float drawY = (Gdx.graphics.getHeight() - drawH) / 2f;
            batch.draw(tex, drawX, drawY, drawW, drawH);

            String label = textureNames.get(currentTextureIndex)
                    + " (" + tex.getWidth() + "x" + tex.getHeight() + ") ["
                    + (currentTextureIndex + 1) + "/" + textures.size() + "] - Tap for next";
            font.draw(batch, label, 24f, Gdx.graphics.getHeight() - 24f);
            font.draw(batch, engineStatus, 24f, 48f);
        } else {
            font.draw(batch, statusText, 40f, Gdx.graphics.getHeight() / 2f);
            font.draw(batch, engineStatus, 40f, (Gdx.graphics.getHeight() / 2f) - 48f);
        }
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
        GdxOGLBackend.dispose();
        for (Texture tex : textures) {
            tex.dispose();
        }
        textures.clear();
        if (font != null) {
            font.dispose();
        }
        if (batch != null) {
            batch.dispose();
        }
    }
}
