package com.dchoc.gdx;

import com.badlogic.gdx.Gdx;
import com.dchoc.idead.ApplicationControl;

/**
 * Lightweight ApplicationControl implementation for libGDX,
 * decoupling Game/GameEngine initialization from DCiDead (DChocMIDlet Activity).
 */
public class GdxApplicationControl implements ApplicationControl {
    private int currentLanguage = 0;

    @Override
    public void setLanguage(int language) {
        this.currentLanguage = language;
        Gdx.app.log("ZombieGdx", "ApplicationControl.setLanguage(" + language + ")");
    }

    @Override
    public void switchFlowProcessor(int processorId) {
        Gdx.app.log("ZombieGdx", "ApplicationControl.switchFlowProcessor(" + processorId + ")");
    }

    public int getCurrentLanguage() {
        return currentLanguage;
    }
}
