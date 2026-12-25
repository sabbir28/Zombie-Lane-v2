package javax.microedition.media.control;

import android.media.AudioManager;
import javax.microedition.midlet.MIDlet;

/* JADX INFO: loaded from: classes.dex */
public class BasicVolumeControl implements VolumeControl {
    private static final double MMAPI_MAX_VOLUME = 100.0d;
    private static final int MMAPI_MIN_VOLUME = 0;
    private int level;
    private double scale;
    private AudioManager audioManager = (AudioManager) MIDlet.getMIDletInstance().getSystemService("audio");
    private int androidMaxVolume = this.audioManager.getStreamMaxVolume(3);

    public BasicVolumeControl() {
        this.audioManager.setStreamVolume(3, this.androidMaxVolume, 0);
        this.scale = MMAPI_MAX_VOLUME / ((double) this.androidMaxVolume);
    }

    @Override // javax.microedition.media.control.VolumeControl
    public int getLevel() {
        return this.level;
    }

    @Override // javax.microedition.media.control.VolumeControl
    public boolean isMuted() {
        return this.audioManager.getStreamVolume(3) == 0;
    }

    @Override // javax.microedition.media.control.VolumeControl
    public int setLevel(int i) {
        if (i >= 0 && i <= MMAPI_MAX_VOLUME) {
            this.audioManager.setStreamVolume(3, (int) Math.round(((double) i) / this.scale), 0);
            this.level = i;
        }
        return this.level;
    }

    @Override // javax.microedition.media.control.VolumeControl
    public void setMute(boolean z) {
        this.audioManager.setStreamVolume(3, z ? 0 : this.level, 0);
    }
}
