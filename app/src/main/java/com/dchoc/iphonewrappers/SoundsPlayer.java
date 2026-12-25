package com.dchoc.iphonewrappers;

import com.dchoc.toolkit.Toolkit;
import javax.microedition.media.Player;

/* JADX INFO: loaded from: classes.dex */
public class SoundsPlayer {
    private static final int MAX_SOUNDS = 40;
    private static final boolean USE_FRAMEWORK_SOUND_IMPLEMENTATION = false;
    private static Player smCurrentMusic;
    private static int smMusicVolume;
    private static Player[] smSoundCache;
    private static int smSoundEffectVolume;
    private static int[] smSoundRidCache;

    private static Player createPlayer(int i) {
        return Toolkit.createPlayer(i);
    }

    public static int getMusicVolume() {
        return Toolkit.getMusicVolume();
    }

    public static int getSoundEffectVolume() {
        return Toolkit.getSoundEffectVolume();
    }

    private static Player playMidi(int i, int i2, int i3, int i4) {
        Player playerCreatePlayer = null;
        for (int i5 = 0; i5 < 40; i5++) {
            try {
                if (smSoundRidCache[i5] == i) {
                    playerCreatePlayer = smSoundCache[i5];
                    break;
                }
            } catch (Exception e) {
            }
        }
        if (playerCreatePlayer == null) {
            playerCreatePlayer = createPlayer(i);
            if (i4 == 0) {
            }
        }
        if (playerCreatePlayer != null) {
            playerCreatePlayer.setLoopCount(i2);
            try {
                playerCreatePlayer.start();
            } catch (Exception ignored) {
            }
        }
        if (i4 == 1) {
            smCurrentMusic = playerCreatePlayer;
        }
        return playerCreatePlayer;
    }

    public static void playMusic(int i, int i2) {
        Toolkit.playMusic(i, i2);
    }

    public static void playSoundEffect(int i, int i2) {
        Toolkit.playSoundEffect(i, i2);
    }

    public static void preloadSound(int i) {
        Toolkit.preloadSound(i);
    }

    public static void setMusicVolume(int i) {
        Toolkit.setMusicVolume(i);
    }

    public static void setSoundEffectVolume(int i) {
        Toolkit.setSoundEffectVolume(i);
    }

    public static void stopCurrentMusic() {
        Toolkit.stopCurrentMusic();
    }

    private static void stopMidi(Player player) {
    }

    public static void stopMusic() {
        Toolkit.stopMusic();
    }

    public static void stopSoundEffect() {
        Toolkit.stopSoundEffect();
    }
}
