package com.dchoc.toolkit;

import android.content.Context;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.media.SoundPool;
import com.dchoc.DCiDead;
import com.dchoc.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class AndroidAudioManager {
    private static final boolean DEBUG_SOUND = false;
    public static boolean PLAY_SOUND_EFFECTS = true;
    private static AudioManager mAudioManager;
    private static Context mContext;
    private static MediaPlayer mMediaPlayer;
    private static SoundPool mSoundPool;
    private static HashMap<Integer, Integer> mSoundPoolMap;

    public static void cleanup() {
        if (mSoundPool != null) {
            mSoundPool.release();
            mSoundPool = null;
        }
        if (mSoundPoolMap != null) {
            mSoundPoolMap.clear();
        }
        if (mAudioManager != null) {
            mAudioManager.unloadSoundEffects();
        }
        if (mMediaPlayer != null) {
            mMediaPlayer.release();
        }
    }

    public static void initSounds(Context context) {
        mContext = context;
        if (DCiDead.HVGA) {
            mSoundPool = new SoundPool(3, 3, 0);
        } else {
            mSoundPool = new SoundPool(20, 3, 0);
        }
        mSoundPoolMap = new HashMap<>();
        mAudioManager = (AudioManager) mContext.getSystemService("audio");
    }

    public static void loadSounds() {
        if (DCiDead.HVGA) {
            mSoundPoolMap.put(Integer.valueOf(R.raw.sound_file_bg), Integer.valueOf(mSoundPool.load(mContext, R.raw.sound_file_bg, 1)));
            return;
        }
        for (int i = 0; i < 49; i++) {
            mSoundPoolMap.put(Integer.valueOf(R.raw.sound_file_10 + i), Integer.valueOf(mSoundPool.load(mContext, R.raw.sound_file_10 + i, 1)));
        }
    }

    public static void playLoopingmusic(int i) {
        if (mSoundPoolMap == null || mSoundPoolMap.get(Integer.valueOf(i)) == null) {
            return;
        }
        if (mMediaPlayer == null) {
            float streamVolume = mAudioManager.getStreamVolume(3);
            mMediaPlayer = MediaPlayer.create(mContext, i);
            mMediaPlayer.setLooping(false);
            mMediaPlayer.setVolume(streamVolume, streamVolume);
            mMediaPlayer.start();
            return;
        }
        if (mMediaPlayer.isPlaying()) {
            return;
        }
        float streamVolume2 = mAudioManager.getStreamVolume(3);
        mMediaPlayer.setLooping(false);
        mMediaPlayer.setVolume(streamVolume2 - 0.3f, streamVolume2 - 0.3f);
        mMediaPlayer.start();
    }

    public static void playSoundEffect(int i, int i2) {
        if (mSoundPoolMap.get(Integer.valueOf(i)) != null && PLAY_SOUND_EFFECTS) {
            float streamVolume = mAudioManager.getStreamVolume(3) / mAudioManager.getStreamMaxVolume(3);
            mSoundPool.play(mSoundPoolMap.get(Integer.valueOf(i)).intValue(), streamVolume + 0.2f, streamVolume + 0.2f, 1, i2 - 1, 1);
        }
    }

    public static void stopAllSounds() {
    }

    public static void stopLoopingMusic() {
        if (mMediaPlayer != null) {
            mMediaPlayer.stop();
            mMediaPlayer.release();
            mMediaPlayer = null;
        }
    }

    public static void stopSound(int i) {
        if (mSoundPool == null || mSoundPoolMap.get(Integer.valueOf(i)) == null) {
            return;
        }
        mSoundPool.stop(mSoundPoolMap.get(Integer.valueOf(i)).intValue());
    }
}
