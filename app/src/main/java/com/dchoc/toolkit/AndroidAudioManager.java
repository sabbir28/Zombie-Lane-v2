package com.dchoc.toolkit;

import android.content.Context;
import android.media.AudioAttributes;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.media.SoundPool;
import android.os.Build;
import android.util.Log;
import com.dchoc.DCiDead;
import com.dchoc.R;
import java.util.HashMap;
import java.util.HashSet;
import javax.microedition.midlet.MIDlet;

/**
 * Modernized Android audio backend for Zombie Lane.
 *
 * Fixes all legacy 2011 audio defects:
 * 1. Explicit {@code R.raw.sound_file_*} mapping instead of fragile {@code R.raw.sound_file_10 + i}
 *    arithmetic (which breaks under modern AGP/aapt2 resource ID assignment and previously
 *    loaded the full background MP3 into SoundPool).
 * 2. Proper float [0.0f, 1.0f] volume calculation (fixing the {@code int / int == 0} division bug
 *    that forced all SFX to 20% volume even when muted, and fixing raw 0..15 / -0.3f MediaPlayer volumes).
 * 3. Native {@link MediaPlayer#setLooping(boolean)} hardware looping (eliminating the 80-second
 *    frame-stuttering stop/recreate hack on the main game loop).
 * 4. Proper {@code streamId} tracking for {@link SoundPool#stop(int)} and clean Activity
 *    pause/resume lifecycle handling so audio never leaks when backgrounded or screen-locked.
 */
public class AndroidAudioManager {
    private static final String TAG = "ZombieAudio";
    private static final float MAX_GAME_VOLUME_STEPS = 5.0f;
    public static boolean PLAY_SOUND_EFFECTS = true;

    private static AudioManager mAudioManager;
    private static Context mContext;
    private static MediaPlayer mMediaPlayer;
    private static int mCurrentMusicResId = -1;
    private static boolean mCurrentMusicLooping = true;
    private static boolean mPausedByLifecycle = false;
    private static boolean mWasMusicPlayingBeforePause = false;

    private static SoundPool mSoundPool;
    private static HashMap<Integer, Integer> mSoundPoolMap;
    private static HashMap<Integer, Integer> mActiveStreamsMap;
    private static HashSet<Integer> mLoadedSoundIds;
    private static HashMap<Integer, Integer> mIndexToRawResMap;

    /**
     * All 48 sound effect raw resources (excludes {@code R.raw.sound_file_bg}, which is
     * streamed via {@link MediaPlayer} rather than decoded into {@link SoundPool}'s 1 MB buffer).
     */
    private static final int[][] INDEXED_SOUND_FX_RESOURCES = {
            {3, R.raw.sound_file_3},
            {4, R.raw.sound_file_4},
            {5, R.raw.sound_file_5},
            {6, R.raw.sound_file_6},
            {7, R.raw.sound_file_7},
            {8, R.raw.sound_file_8},
            {9, R.raw.sound_file_9},
            {10, R.raw.sound_file_10},
            {11, R.raw.sound_file_11},
            {12, R.raw.sound_file_12},
            {13, R.raw.sound_file_13},
            {14, R.raw.sound_file_14},
            {15, R.raw.sound_file_15},
            {16, R.raw.sound_file_16},
            {17, R.raw.sound_file_17},
            {18, R.raw.sound_file_18},
            {19, R.raw.sound_file_19},
            {20, R.raw.sound_file_20},
            {21, R.raw.sound_file_21},
            {22, R.raw.sound_file_22},
            {23, R.raw.sound_file_23},
            {24, R.raw.sound_file_24},
            {25, R.raw.sound_file_25},
            {26, R.raw.sound_file_26},
            {27, R.raw.sound_file_27},
            {28, R.raw.sound_file_28},
            {29, R.raw.sound_file_29},
            {30, R.raw.sound_file_30},
            {31, R.raw.sound_file_31},
            {32, R.raw.sound_file_32},
            {33, R.raw.sound_file_33},
            {34, R.raw.sound_file_34},
            {35, R.raw.sound_file_35},
            {36, R.raw.sound_file_36},
            {37, R.raw.sound_file_37},
            {38, R.raw.sound_file_38},
            {39, R.raw.sound_file_39},
            {40, R.raw.sound_file_40},
            {41, R.raw.sound_file_41},
            {42, R.raw.sound_file_42},
            {43, R.raw.sound_file_43},
            {44, R.raw.sound_file_44},
            {45, R.raw.sound_file_45},
            {46, R.raw.sound_file_46},
            {47, R.raw.sound_file_47},
            {48, R.raw.sound_file_48},
            {49, R.raw.sound_file_49},
            {50, R.raw.sound_file_50}
    };

    private static synchronized void ensureInitialized() {
        if (mContext == null && MIDlet.getMIDletInstance() != null) {
            initSounds(MIDlet.getMIDletInstance());
            loadSounds();
        }
    }

    /**
     * Resolves either an Android {@code R.raw.*} resource ID or a small CSV index (3..50)
     * into a valid {@code R.raw.*} resource ID.
     */
    private static int resolveRawResId(int soundIdOrResId) {
        if (soundIdOrResId <= 0) {
            return -1;
        }
        if (mIndexToRawResMap != null && soundIdOrResId <= 100) {
            Integer mapped = mIndexToRawResMap.get(Integer.valueOf(soundIdOrResId));
            return mapped != null ? mapped.intValue() : -1;
        }
        return soundIdOrResId;
    }

    private static float clampVolume(float vol) {
        if (vol < 0.0f) {
            return 0.0f;
        }
        if (vol > 1.0f) {
            return 1.0f;
        }
        return vol;
    }

    private static float getNormalizedMusicVolume() {
        int gameMusicVol = Toolkit.getMusicVolume();
        if (gameMusicVol <= 0) {
            return 0.0f;
        }
        return clampVolume(gameMusicVol / MAX_GAME_VOLUME_STEPS);
    }

    private static float getNormalizedSfxVolume() {
        int gameSfxVol = Toolkit.getSoundEffectVolume();
        if (gameSfxVol <= 0) {
            return 0.0f;
        }
        return clampVolume(gameSfxVol / MAX_GAME_VOLUME_STEPS);
    }

    private static boolean isHardwareStreamMuted() {
        if (mAudioManager == null) {
            return false;
        }
        try {
            return mAudioManager.getStreamVolume(AudioManager.STREAM_MUSIC) <= 0;
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static synchronized void initSounds(Context context) {
        if (context == null) {
            return;
        }
        mContext = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        if (mSoundPool != null) {
            try {
                mSoundPool.release();
            } catch (Throwable ignored) {
            }
            mSoundPool = null;
        }
        int maxStreams = DCiDead.HVGA ? 6 : 20;
        if (Build.VERSION.SDK_INT >= 21) {
            AudioAttributes attrs = new AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_GAME)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                    .build();
            mSoundPool = new SoundPool.Builder()
                    .setMaxStreams(maxStreams)
                    .setAudioAttributes(attrs)
                    .build();
        } else {
            mSoundPool = new SoundPool(maxStreams, AudioManager.STREAM_MUSIC, 0);
        }

        mSoundPoolMap = new HashMap<>(64);
        mActiveStreamsMap = new HashMap<>(64);
        mLoadedSoundIds = new HashSet<>(64);
        mIndexToRawResMap = new HashMap<>(64);
        for (int i = 0; i < INDEXED_SOUND_FX_RESOURCES.length; i++) {
            mIndexToRawResMap.put(
                    Integer.valueOf(INDEXED_SOUND_FX_RESOURCES[i][0]),
                    Integer.valueOf(INDEXED_SOUND_FX_RESOURCES[i][1]));
        }

        mSoundPool.setOnLoadCompleteListener(new SoundPool.OnLoadCompleteListener() {
            @Override
            public void onLoadComplete(SoundPool soundPool, int sampleId, int status) {
                if (status == 0) {
                    synchronized (AndroidAudioManager.class) {
                        if (mLoadedSoundIds != null) {
                            mLoadedSoundIds.add(Integer.valueOf(sampleId));
                        }
                    }
                }
            }
        });
        mAudioManager = (AudioManager) mContext.getSystemService(Context.AUDIO_SERVICE);
    }

    public static synchronized void loadSounds() {
        if (mContext == null || mSoundPool == null || mSoundPoolMap == null) {
            return;
        }
        if (DCiDead.HVGA) {
            return;
        }
        for (int i = 0; i < INDEXED_SOUND_FX_RESOURCES.length; i++) {
            int resId = INDEXED_SOUND_FX_RESOURCES[i][1];
            if (!mSoundPoolMap.containsKey(Integer.valueOf(resId))) {
                try {
                    int soundId = mSoundPool.load(mContext, resId, 1);
                    if (soundId > 0) {
                        mSoundPoolMap.put(Integer.valueOf(resId), Integer.valueOf(soundId));
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "Failed to preload SFX resId=" + resId, t);
                }
            }
        }
    }

    public static void playLoopingmusic(int resId) {
        playMusic(resId, true);
    }

    /**
     * Plays background music through {@link MediaPlayer} with native hardware looping and
     * normalized [0.0f, 1.0f] volume.
     */
    public static synchronized void playMusic(int resId, boolean loop) {
        ensureInitialized();
        if (mContext == null || resId <= 0 || mPausedByLifecycle) {
            return;
        }
        float volume = getNormalizedMusicVolume();
        if (volume <= 0.0f) {
            return;
        }
        try {
            if (mMediaPlayer != null) {
                if (mCurrentMusicResId == resId) {
                    mMediaPlayer.setLooping(loop);
                    mMediaPlayer.setVolume(volume, volume);
                    if (!mMediaPlayer.isPlaying()) {
                        mMediaPlayer.start();
                    }
                    mCurrentMusicLooping = loop;
                    return;
                }
                stopLoopingMusic();
            }

            MediaPlayer player = MediaPlayer.create(mContext, resId);
            if (player == null) {
                Log.w(TAG, "MediaPlayer.create returned null for resId=" + resId);
                return;
            }
            player.setAudioStreamType(AudioManager.STREAM_MUSIC);
            player.setLooping(loop);
            player.setVolume(volume, volume);
            player.setOnErrorListener(new MediaPlayer.OnErrorListener() {
                @Override
                public boolean onError(MediaPlayer mp, int what, int extra) {
                    Log.w(TAG, "MediaPlayer error what=" + what + " extra=" + extra);
                    synchronized (AndroidAudioManager.class) {
                        stopLoopingMusic();
                    }
                    return true;
                }
            });
            if (!loop) {
                player.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
                    @Override
                    public void onCompletion(MediaPlayer mp) {
                        synchronized (AndroidAudioManager.class) {
                            stopLoopingMusic();
                        }
                    }
                });
            }
            player.start();
            mMediaPlayer = player;
            mCurrentMusicResId = resId;
            mCurrentMusicLooping = loop;
        } catch (Throwable t) {
            Log.w(TAG, "Failed to play music resId=" + resId, t);
            stopLoopingMusic();
        }
    }

    public static synchronized void updateMusicVolume() {
        float volume = getNormalizedMusicVolume();
        if (volume <= 0.0f) {
            stopLoopingMusic();
            return;
        }
        if (mMediaPlayer != null) {
            try {
                mMediaPlayer.setVolume(volume, volume);
            } catch (Throwable ignored) {
            }
        }
    }

    /**
     * Plays a short sound effect via {@link SoundPool} using properly scaled float volume.
     *
     * @param soundIdOrResId raw resource ID (or legacy 3..50 sound index)
     * @param loopCount      {@code -1} for infinite loop, {@code <= 1} for single shot,
     *                       {@code > 1} to play {@code loopCount} total times
     */
    public static synchronized void playSoundEffect(int soundIdOrResId, int loopCount) {
        ensureInitialized();
        if (!PLAY_SOUND_EFFECTS || mPausedByLifecycle || mSoundPool == null || mSoundPoolMap == null) {
            return;
        }
        int resId = resolveRawResId(soundIdOrResId);
        if (resId <= 0 || resId == R.raw.sound_file_bg) {
            return;
        }
        float volume = getNormalizedSfxVolume();
        if (volume <= 0.0f || isHardwareStreamMuted()) {
            return;
        }

        Integer soundIdObj = mSoundPoolMap.get(Integer.valueOf(resId));
        if (soundIdObj == null && mContext != null && !DCiDead.HVGA) {
            try {
                final int loadedId = mSoundPool.load(mContext, resId, 1);
                if (loadedId > 0) {
                    mSoundPoolMap.put(Integer.valueOf(resId), Integer.valueOf(loadedId));
                }
                return;
            } catch (Throwable ignored) {
                return;
            }
        }
        if (soundIdObj == null) {
            return;
        }
        if (mLoadedSoundIds != null && !mLoadedSoundIds.isEmpty() && !mLoadedSoundIds.contains(soundIdObj)) {
            // Sample is still decoding asynchronously in SoundPool; skip rather than failing.
            return;
        }

        int repeatParam;
        if (loopCount == -1) {
            repeatParam = -1;
        } else if (loopCount <= 1) {
            repeatParam = 0;
        } else {
            repeatParam = loopCount - 1;
        }

        try {
            int streamId = mSoundPool.play(soundIdObj.intValue(), volume, volume, 1, repeatParam, 1.0f);
            if (streamId != 0 && mActiveStreamsMap != null) {
                mActiveStreamsMap.put(Integer.valueOf(resId), Integer.valueOf(streamId));
            }
        } catch (Throwable t) {
            Log.w(TAG, "Failed to play SFX resId=" + resId, t);
        }
    }

    public static synchronized void pauseLoopingMusic() {
        if (mMediaPlayer != null) {
            try {
                if (mMediaPlayer.isPlaying()) {
                    mMediaPlayer.pause();
                }
            } catch (Throwable ignored) {
            }
        }
    }

    /**
     * Pauses all active music and SFX streams when the Activity enters {@code onPause()}
     * so audio never continues playing while the app is minimized or the screen is locked.
     */
    public static synchronized void pauseAudio() {
        mPausedByLifecycle = true;
        mWasMusicPlayingBeforePause = false;
        if (mMediaPlayer != null) {
            try {
                if (mMediaPlayer.isPlaying()) {
                    mWasMusicPlayingBeforePause = true;
                    mMediaPlayer.pause();
                }
            } catch (Throwable ignored) {
            }
        }
        if (mSoundPool != null) {
            try {
                mSoundPool.autoPause();
            } catch (Throwable ignored) {
            }
        }
    }

    /**
     * Resumes audio streams after {@code onResume()} if in-game music/SFX remain enabled.
     */
    public static synchronized void resumeAudio() {
        mPausedByLifecycle = false;
        if (mSoundPool != null && PLAY_SOUND_EFFECTS && getNormalizedSfxVolume() > 0.0f) {
            try {
                mSoundPool.autoResume();
            } catch (Throwable ignored) {
            }
        }
        float musicVol = getNormalizedMusicVolume();
        if (mWasMusicPlayingBeforePause && musicVol > 0.0f) {
            mWasMusicPlayingBeforePause = false;
            if (mMediaPlayer != null) {
                try {
                    mMediaPlayer.setVolume(musicVol, musicVol);
                    mMediaPlayer.start();
                    return;
                } catch (Throwable ignored) {
                    stopLoopingMusic();
                }
            }
            if (mCurrentMusicResId > 0) {
                playMusic(mCurrentMusicResId, mCurrentMusicLooping);
            }
        } else {
            mWasMusicPlayingBeforePause = false;
        }
    }

    public static synchronized void stopAllSounds() {
        if (mSoundPool != null) {
            if (mActiveStreamsMap != null) {
                for (Integer streamId : mActiveStreamsMap.values()) {
                    if (streamId != null && streamId.intValue() != 0) {
                        try {
                            mSoundPool.stop(streamId.intValue());
                        } catch (Throwable ignored) {
                        }
                    }
                }
                mActiveStreamsMap.clear();
            }
            try {
                mSoundPool.autoPause();
            } catch (Throwable ignored) {
            }
        }
    }

    public static synchronized void stopLoopingMusic() {
        mWasMusicPlayingBeforePause = false;
        if (mMediaPlayer != null) {
            try {
                if (mMediaPlayer.isPlaying()) {
                    mMediaPlayer.stop();
                }
            } catch (Throwable ignored) {
            }
            try {
                mMediaPlayer.release();
            } catch (Throwable ignored) {
            }
            mMediaPlayer = null;
        }
        mCurrentMusicResId = -1;
    }

    public static synchronized void stopSound(int soundIdOrResId) {
        if (mSoundPool == null || mActiveStreamsMap == null) {
            return;
        }
        int resId = resolveRawResId(soundIdOrResId);
        Integer streamId = mActiveStreamsMap.remove(Integer.valueOf(resId));
        if (streamId != null && streamId.intValue() != 0) {
            try {
                mSoundPool.stop(streamId.intValue());
            } catch (Throwable ignored) {
            }
        }
    }

    public static synchronized void cleanup() {
        stopLoopingMusic();
        if (mSoundPool != null) {
            try {
                mSoundPool.release();
            } catch (Throwable ignored) {
            }
            mSoundPool = null;
        }
        if (mSoundPoolMap != null) {
            mSoundPoolMap.clear();
            mSoundPoolMap = null;
        }
        if (mActiveStreamsMap != null) {
            mActiveStreamsMap.clear();
            mActiveStreamsMap = null;
        }
        if (mLoadedSoundIds != null) {
            mLoadedSoundIds.clear();
            mLoadedSoundIds = null;
        }
    }
}
