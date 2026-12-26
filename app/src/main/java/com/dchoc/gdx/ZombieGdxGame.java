package com.dchoc.gdx;

import com.badlogic.gdx.ApplicationAdapter;
import com.badlogic.gdx.Gdx;
import com.badlogic.gdx.graphics.GL20;
import com.badlogic.gdx.graphics.OrthographicCamera;
import com.badlogic.gdx.graphics.g2d.BitmapFont;
import com.badlogic.gdx.graphics.g2d.SpriteBatch;
import com.dchoc.DCiDead;
import com.dchoc.idead.Game;
import com.dchoc.idead.GameEngine;
import com.dchoc.opengl.GdxOGLBackend;
import com.dchoc.opengl.OGL;
import com.dchoc.spriteobject.DavinciUtilities;
import com.dchoc.toolkit.Toolkit;

/**
 * Core libGDX ApplicationAdapter entry point for Zombie Lane.
 * Initializes OGL + Game + GameEngine, steps through loading (0..99), and runs live gameplay.
 * Features robust render error handling and batch state protection.
 */
public class ZombieGdxGame extends ApplicationAdapter {
    private SpriteBatch uiBatch;
    private BitmapFont font;
    private OrthographicCamera uiCamera;
    private String engineStatus = "Starting Zombie Lane...";
    private boolean engineActive = false;
    private boolean loadingComplete = false;
    private int loadingStep = 0;
    private int frameCounter = 0;
    private boolean wasTouched = false;

    @Override
    public void create() {
        uiBatch = new SpriteBatch();
        font = new BitmapFont();
        font.getData().setScale(2.0f);
        uiCamera = new OrthographicCamera();
        uiCamera.setToOrtho(false, Gdx.graphics.getWidth(), Gdx.graphics.getHeight());

        try {
            Toolkit.initialize();
            GdxOGLBackend.init();
            OGL.init();
            DavinciUtilities.initialize();
            DCiDead.initializeFonts();
            Game.getInstance().init(new GdxApplicationControl());
            if (GameEngine.getInstance() != null) {
                engineActive = true;
                engineStatus = "Loading Zombie Lane: 0%";
            } else {
                engineStatus = "Engine init failed: GameEngine.getInstance() is null";
            }
            Gdx.app.log("ZombieGdx", engineStatus);
        } catch (Throwable t) {
            engineActive = false;
            engineStatus = "Engine init error: " + t.getClass().getSimpleName() + ": " + t.getMessage();
            Gdx.app.error("ZombieGdx", engineStatus, t);
        }
    }

    @Override
    public void resize(int width, int height) {
        GdxOGLBackend.resize(width, height);
        if (uiCamera != null) {
            uiCamera.setToOrtho(false, width, height);
            uiCamera.update();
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

    private static String getStepDescription(int step) {
        if (step < 10) return "Tuner & Setup";
        if (step < 20) return "Social Services";
        if (step < 30) return "Animations Manager";
        if (step < 50) return "Items & Collections";
        if (step < 60) return "Player Profile & Isometric Scene";
        if (step < 70) return "Events, Spawning & Missions";
        if (step < 80) return "HUD & Interface";
        if (step < 85) return "Gamefield Scene Loader";
        if (step < 90) return "Missions & Payments";
        if (step < 99) return "Tutorial Flow";
        return "Starting Game World";
    }

    @Override
    public void render() {
        Gdx.gl.glClearColor(0f, 0f, 0f, 1f);
        Gdx.gl.glClear(GL20.GL_COLOR_BUFFER_BIT);

        GameEngine engine = GameEngine.getInstance();
        if (engineActive && engine != null) {
            if (!loadingComplete) {
                if (loadingStep == 0 || loadingStep == 10 || loadingStep == 20 || loadingStep == 30
                        || loadingStep == 50 || loadingStep == 60 || loadingStep == 70
                        || loadingStep == 80 || loadingStep == 85 || loadingStep == 90 || loadingStep == 99) {
                    Gdx.app.log("ZombieGdx", "Starting load step " + loadingStep + " (" + getStepDescription(loadingStep) + ")");
                }
                try {
                    engine.load(loadingStep);
                } catch (Throwable t) {
                    Gdx.app.error("ZombieGdx", "load(" + loadingStep + ") warning: " + t.getClass().getSimpleName() + ": " + t.getMessage(), t);
                }
                if (loadingStep == 0 || loadingStep == 20 || loadingStep == 30 || loadingStep == 50 || loadingStep == 60 || loadingStep == 80 || loadingStep == 99) {
                    Gdx.app.log("ZombieGdx", "Completed load step " + loadingStep + " (state=" + engine.getState() + ")");
                }
                loadingStep++;
                engineStatus = "Loading Zombie Lane: " + loadingStep + "% - " + getStepDescription(loadingStep);
                if (loadingStep >= 100) {
                    loadingComplete = true;
                    try {
                        if (engine.getState() != 2) {
                            engine.changeState(2);
                        }
                        engineStatus = "Engine: RUNNING (state=" + engine.getState() + ")";
                        Gdx.app.log("ZombieGdx", engineStatus);
                    } catch (Throwable t) {
                        engineStatus = "changeState(2) error: " + t.getClass().getSimpleName() + ": " + t.getMessage();
                        Gdx.app.error("ZombieGdx", engineStatus, t);
                    }
                }
            } else {
                try {
                    int deltaMs = Math.max(1, (int) (Gdx.graphics.getDeltaTime() * 1000f));
                    if (frameCounter == 0) Gdx.app.log("ZombieGdx", "Frame #1: logicUpdate start");
                    dispatchTouchInput(engine);
                    engine.logicUpdate(deltaMs);
                    if (frameCounter == 0) Gdx.app.log("ZombieGdx", "Frame #1: logicUpdate done -> doDraw start");

                    GdxOGLBackend.beginFrame();
                    try {
                        engine.doDraw();
                        engine.doPostDraw();
                    } finally {
                        GdxOGLBackend.endFrame();
                    }

                    frameCounter++;
                    if (frameCounter == 1 || frameCounter % 120 == 0) {
                        Gdx.app.log("ZombieGdx", "Frame #" + frameCounter + " state=" + engine.getState()
                                + " texDraws=" + GdxOGLBackend.getTexDrawCount()
                                + " rectDraws=" + GdxOGLBackend.getRectDrawCount());
                    }
                    return;
                } catch (Throwable t) {
                    engineActive = false;
                    engineStatus = "Engine runtime error: " + t.getClass().getSimpleName() + ": " + t.getMessage();
                    Gdx.app.error("ZombieGdx", engineStatus, t);
                }
            }
        }

        uiCamera.update();
        uiBatch.setProjectionMatrix(uiCamera.combined);
        uiBatch.begin();
        font.draw(uiBatch, engineStatus, 40f, Gdx.graphics.getHeight() / 2f);
        uiBatch.end();
    }

    @Override
    public void pause() {
        try {
            GameEngine engine = GameEngine.getInstance();
            if (engine != null && loadingComplete) {
                engine.pauseGame();
            }
        } catch (Throwable ignored) {
        }
    }

    @Override
    public void resume() {
        try {
            GameEngine engine = GameEngine.getInstance();
            if (engine != null && loadingComplete) {
                engine.resumeGame();
            }
        } catch (Throwable ignored) {
        }
    }

    @Override
    public void dispose() {
        GdxOGLBackend.dispose();
        if (font != null) {
            font.dispose();
        }
        if (uiBatch != null) {
            uiBatch.dispose();
        }
    }
}
