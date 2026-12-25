package com.dchoc.spriteobject;

import android.util.Log;
import com.dchoc.idead.Profiler;
import com.dchoc.iphonewrappers.DeviceWrapper;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.IByteArray;
import com.dchoc.toolkit.Toolkit;
import java.io.IOException;
import org.alljoyn.bus.SessionOpts;

/* JADX INFO: loaded from: classes.dex */
public class Animation implements ServerAssetListener {
    public static final int ALIGNMENT_BOTTOM = 8;
    public static final int ALIGNMENT_HCENTER = 16;
    public static final int ALIGNMENT_LEFT = 2;
    public static final int ALIGNMENT_RIGHT = 32;
    public static final int ALIGNMENT_TOP = 1;
    public static final int ALIGNMENT_VCENTER = 4;
    private static final int[] INT_ARRAY_SIZE_1 = new int[1];
    private static final int[] MAX_DURATION_FOR_FRAME = {Integer.MAX_VALUE};
    private static AnimationFrame[] smEmptyFrame;
    private int mAlignment;
    private int mAnimationDuration;
    private int[] mBundleDependencies;
    private boolean mContinuousNestedAnimations;
    private boolean mCustomScale;
    private float mCustomScaleValue;
    private int mDebugRid;
    private AnimationFrame[] mFrame;
    private boolean mFrameBufferCaching;
    private int[] mFrameDuration;
    private int[] mFrameReference;
    private int[] mFrameStartTime;
    private int mGfxProfile;
    private Animation mHDAnimation;
    private int mHDRid;
    private int mHeight;
    private boolean mLoopPreference;
    private int mResourceID;
    private boolean mSwapAnimation;
    private TimelineChannel[] mTimeline;
    private int mTimelineHeight;
    private int mTimelineWidth;
    private int mTimelineX;
    private int mTimelineY;
    private int mWidth;
    private int mX;
    private int mY;

    private Animation() {
        this.mAnimationDuration = Integer.MAX_VALUE;
        this.mFrameBufferCaching = false;
        this.mCustomScaleValue = 1.0f;
        this.mHDRid = -1;
        this.mBundleDependencies = new int[10];
    }

    public Animation(int i, boolean z, int i2) throws IOException {
        this.mAnimationDuration = Integer.MAX_VALUE;
        this.mFrameBufferCaching = false;
        this.mCustomScaleValue = 1.0f;
        this.mHDRid = -1;
        this.mBundleDependencies = new int[10];
        createAnimation(i, z, i2, true);
    }

    public Animation(int i, boolean z, int i2, boolean z2) throws IOException {
        this.mAnimationDuration = Integer.MAX_VALUE;
        this.mFrameBufferCaching = false;
        this.mCustomScaleValue = 1.0f;
        this.mHDRid = -1;
        this.mBundleDependencies = new int[10];
        createAnimation(i, z, i2, z2);
    }

    private void createAnimation(int i, boolean z, int i2, boolean z2) throws IOException {
        boolean z3;
        DChocByteArray resourceByteArray;
        int i3;
        Profiler.startTimer(0);
        this.mGfxProfile = i2;
        if (i == -1) {
            createEmptyAnimation();
            Profiler.stopTimer(0);
            return;
        }
        if (!z) {
            DavinciUtilities.resetLoading();
        }
        DChocByteArray resourceByteArray2 = Toolkit.getResourceByteArray(i);
        int i4 = -1;
        int i5 = -1;
        if (resourceByteArray2.readByte() == 1) {
            int i6 = resourceByteArray2.readInt();
            int i7 = 0;
            int i8 = -1;
            while (i7 < i6) {
                int i9 = resourceByteArray2.readInt();
                int i10 = resourceByteArray2.readInt();
                switch (i9) {
                    case 0:
                        int i11 = i5;
                        i3 = i10;
                        i10 = i11;
                        break;
                    case 1:
                        i3 = i4;
                        break;
                    case 2:
                        i8 = i10;
                        i10 = i5;
                        i3 = i4;
                        break;
                    default:
                        i10 = i5;
                        i3 = i4;
                        break;
                }
                i7++;
                i4 = i3;
                i5 = i10;
            }
            this.mHDRid = i8;
            if (DeviceWrapper.isVGA()) {
                if (i5 == -1) {
                    z3 = false;
                    i5 = i4;
                } else {
                    z3 = false;
                }
            } else if (i2 == 1 || !(DeviceWrapper.useHDGraphics() || i2 == 2)) {
                if (Toolkit.getScreenWidth() > 480 || !(i4 == 81339 || i4 == 81343 || i4 == 81335 || i4 == 81323 || i4 == 81327 || i4 == 81331 || i4 == 81319 || i4 == 81311 || i4 == 81315 || i4 == 81307 || i4 == 65558 || i4 == 65559)) {
                    z3 = false;
                    i5 = i4;
                } else {
                    this.mCustomScale = true;
                    this.mCustomScaleValue = 0.6f;
                    z3 = false;
                    i5 = i4;
                }
            } else if (i8 == -1) {
                this.mCustomScale = true;
                this.mCustomScaleValue = 2.0f;
                z3 = true;
                i5 = i4;
            } else {
                i5 = i8;
                z3 = true;
            }
            resourceByteArray = Toolkit.getResourceByteArray(i5);
            resourceByteArray.readByte();
        } else {
            z3 = false;
            i5 = i;
            resourceByteArray = resourceByteArray2;
        }
        int i12 = resourceByteArray.readInt();
        for (int i13 = 0; i13 < this.mBundleDependencies.length; i13++) {
            this.mBundleDependencies[i13] = -1;
        }
        if (DavinciUtilities.getBundleState(i12) == 0) {
            if (z2) {
                addAsBundleListener(i12);
            } else {
                ServerAssetLoader.requestBundle(i12, null);
            }
            resourceByteArray = Toolkit.getResourceByteArray(i4);
            resourceByteArray.readByte();
            resourceByteArray.readInt();
            if (z3 && i4 != 81339 && i4 != 81343 && i4 != 81335 && i4 != 81323 && i4 != 81327 && i4 != 81331 && i4 != 81319 && i4 != 81311 && i4 != 81315 && i4 != 81307) {
                this.mCustomScale = true;
                this.mCustomScaleValue = 2.0f;
            }
        } else {
            i4 = i5;
        }
        initAnimation(resourceByteArray, z, i4);
        Profiler.stopTimer(0);
    }

    private void createEmptyAnimation() {
        if (smEmptyFrame == null) {
            smEmptyFrame = new AnimationFrame[1];
            smEmptyFrame[0] = new AnimationFrame(true, this);
        }
        this.mFrame = smEmptyFrame;
        this.mFrameDuration = MAX_DURATION_FOR_FRAME;
        this.mFrameReference = INT_ARRAY_SIZE_1;
        this.mFrameStartTime = INT_ARRAY_SIZE_1;
    }

    private boolean initAnimation(IByteArray iByteArray, boolean z, int i) throws IOException {
        int unsignedByte = iByteArray.readUnsignedByte();
        boolean z2 = (unsignedByte & 1) == 0;
        boolean z3 = (unsignedByte & 2) == 0;
        int unsignedByte2 = iByteArray.readUnsignedByte();
        this.mFrameDuration = new int[unsignedByte2];
        this.mFrameStartTime = new int[unsignedByte2];
        if (unsignedByte2 > 1) {
            this.mFrameReference = new int[unsignedByte2];
        }
        this.mFrame = new AnimationFrame[unsignedByte2];
        this.mLoopPreference = iByteArray.readBoolean();
        this.mContinuousNestedAnimations = iByteArray.readBoolean();
        if (z2) {
            this.mX = iByteArray.readByte();
            this.mY = iByteArray.readByte();
            this.mWidth = iByteArray.readUnsignedByte();
            this.mHeight = iByteArray.readUnsignedByte();
        } else {
            this.mX = iByteArray.readShort();
            this.mY = iByteArray.readShort();
            this.mWidth = iByteArray.readShort();
            this.mHeight = iByteArray.readShort();
        }
        this.mAlignment = iByteArray.readUnsignedByte();
        for (int i2 = 0; i2 < unsignedByte2; i2++) {
            int unsignedByte3 = iByteArray.readUnsignedByte();
            if (unsignedByte2 > 1) {
                this.mFrameReference[i2] = unsignedByte3;
            }
            if (!isFrameReference(i2)) {
                this.mFrame[i2] = new AnimationFrame(false, this);
            }
        }
        int i3 = 0;
        boolean z4 = false;
        for (int i4 = 0; i4 < unsignedByte2; i4++) {
            int unsignedByte4 = z3 ? iByteArray.readUnsignedByte() : iByteArray.readShort() & SessionOpts.TRANSPORT_ANY;
            if (unsignedByte4 == 0) {
                unsignedByte4 = Integer.MAX_VALUE;
                z4 = true;
            }
            this.mFrameDuration[i4] = unsignedByte4;
            this.mFrameStartTime[i4] = i3;
            i3 += unsignedByte4;
        }
        if (!z4) {
            if (unsignedByte2 > 0) {
                this.mAnimationDuration = this.mFrameStartTime[unsignedByte2 - 1] + this.mFrameDuration[unsignedByte2 - 1];
            } else {
                this.mAnimationDuration = 0;
            }
        }
        boolean z5 = iByteArray.readBoolean();
        this.mTimelineX = this.mX;
        this.mTimelineY = this.mY;
        this.mTimelineWidth = this.mWidth;
        this.mTimelineHeight = this.mHeight;
        if (z5) {
            if (z2) {
                this.mTimelineX = iByteArray.readByte();
                this.mTimelineY = iByteArray.readByte();
                this.mTimelineWidth = iByteArray.readUnsignedByte();
                this.mTimelineHeight = iByteArray.readUnsignedByte();
            } else {
                this.mTimelineX = iByteArray.readShort();
                this.mTimelineY = iByteArray.readShort();
                this.mTimelineWidth = iByteArray.readShort();
                this.mTimelineHeight = iByteArray.readShort();
            }
            this.mTimeline = new TimelineChannel[6];
            for (int i5 = 0; i5 < 6; i5++) {
                this.mTimeline[i5] = new TimelineChannel(i5, getDuration());
                this.mTimeline[i5].load(iByteArray, z2);
            }
        }
        boolean z6 = true;
        for (int i6 = 0; i6 < unsignedByte2; i6++) {
            if (!isFrameReference(i6)) {
                this.mFrame[i6].setParentAnimRid(i);
                if (!this.mFrame[i6].loadFrameData(iByteArray, z2, z, this.mCustomScaleValue)) {
                    z6 = false;
                }
            }
        }
        if (unsignedByte2 > 1) {
            for (int i7 = 0; i7 < unsignedByte2; i7++) {
                int i8 = this.mFrameReference[i7];
                if (isFrameReference(i7)) {
                    this.mFrame[i7] = this.mFrame[i8];
                }
            }
        }
        return z6;
    }

    private void swapToHD(Animation animation) {
        this.mFrameDuration = animation.mFrameDuration;
        this.mFrameStartTime = animation.mFrameStartTime;
        this.mFrameReference = animation.mFrameReference;
        this.mLoopPreference = animation.mLoopPreference;
        this.mAnimationDuration = animation.mAnimationDuration;
        this.mContinuousNestedAnimations = animation.mContinuousNestedAnimations;
        this.mX = animation.mX;
        this.mY = animation.mY;
        this.mWidth = animation.mWidth;
        this.mHeight = animation.mHeight;
        this.mAlignment = animation.mAlignment;
        this.mCustomScale = animation.mCustomScale;
        this.mCustomScaleValue = animation.mCustomScaleValue;
        this.mTimelineX = animation.mTimelineX;
        this.mTimelineY = animation.mTimelineY;
        this.mTimelineWidth = animation.mTimelineWidth;
        this.mTimelineHeight = animation.mTimelineHeight;
        this.mTimeline = animation.mTimeline;
        this.mFrameBufferCaching = animation.mFrameBufferCaching;
        int length = animation.mFrame.length;
        this.mFrame = new AnimationFrame[length];
        for (int i = 0; i < length; i++) {
            if (!isFrameReference(i)) {
                this.mFrame[i] = animation.mFrame[i].clone(this);
            }
        }
        if (length > 1) {
            for (int i2 = 0; i2 < length; i2++) {
                int i3 = this.mFrameReference[i2];
                if (isFrameReference(i2)) {
                    this.mFrame[i2] = this.mFrame[i3];
                }
            }
        }
        this.mHDRid = -1;
    }

    public void addAsBundleListener(int i) {
        boolean z;
        int i2 = 0;
        while (true) {
            if (i2 >= this.mBundleDependencies.length) {
                z = false;
                break;
            } else {
                if (this.mBundleDependencies[i2] == -1) {
                    this.mBundleDependencies[i2] = i;
                    z = true;
                    break;
                }
                i2++;
            }
        }
        if (!z) {
            int[] iArr = new int[this.mBundleDependencies.length * 2];
            for (int i3 = 0; i3 < this.mBundleDependencies.length; i3++) {
                iArr[i3] = this.mBundleDependencies[i3];
            }
            iArr[this.mBundleDependencies.length] = i;
            int length = this.mBundleDependencies.length;
            while (true) {
                length++;
                if (length >= iArr.length) {
                    break;
                } else {
                    iArr[length] = -1;
                }
            }
        }
        ServerAssetLoader.requestBundle(i, this);
    }

    public void addAsBundleListener(int[] iArr) {
        if (iArr == null) {
            return;
        }
        for (int i = 0; i < iArr.length; i++) {
            if (iArr[i] != -1) {
                addAsBundleListener(iArr[i]);
            }
        }
    }

    @Override // com.dchoc.spriteobject.ServerAssetListener
    public void assetBundleLoaded(int i, boolean z) {
        if (z) {
            boolean z2 = true;
            for (int i2 = 0; i2 < this.mBundleDependencies.length; i2++) {
                if (this.mBundleDependencies[i2] == i) {
                    this.mBundleDependencies[i2] = -1;
                } else if (this.mBundleDependencies[i2] != -1) {
                    z2 = false;
                }
            }
            if (z2) {
                this.mSwapAnimation = true;
            }
        }
    }

    public int checkHD() {
        if (this.mSwapAnimation) {
            return this.mHDRid;
        }
        return -1;
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public Animation m5clone() {
        Animation animation = new Animation();
        animation.mFrameDuration = this.mFrameDuration;
        animation.mFrameStartTime = this.mFrameStartTime;
        animation.mFrameReference = this.mFrameReference;
        animation.mLoopPreference = this.mLoopPreference;
        animation.mAnimationDuration = this.mAnimationDuration;
        animation.mContinuousNestedAnimations = this.mContinuousNestedAnimations;
        animation.mX = this.mX;
        animation.mY = this.mY;
        animation.mWidth = this.mWidth;
        animation.mHeight = this.mHeight;
        animation.mAlignment = this.mAlignment;
        animation.mCustomScale = this.mCustomScale;
        animation.mCustomScaleValue = this.mCustomScaleValue;
        animation.mHDRid = this.mHDRid;
        animation.mSwapAnimation = this.mSwapAnimation;
        animation.mResourceID = this.mResourceID;
        animation.mTimelineX = this.mTimelineX;
        animation.mTimelineY = this.mTimelineY;
        animation.mTimelineWidth = this.mTimelineWidth;
        animation.mTimelineHeight = this.mTimelineHeight;
        animation.mTimeline = this.mTimeline;
        animation.mFrameBufferCaching = this.mFrameBufferCaching;
        int length = this.mFrame.length;
        animation.mFrame = new AnimationFrame[length];
        for (int i = 0; i < length; i++) {
            if (!isFrameReference(i)) {
                animation.mFrame[i] = this.mFrame[i].clone(animation);
            }
        }
        if (length > 1) {
            for (int i2 = 0; i2 < length; i2++) {
                int i3 = this.mFrameReference[i2];
                if (isFrameReference(i2)) {
                    animation.mFrame[i2] = animation.mFrame[i3];
                }
            }
        }
        animation.mBundleDependencies = new int[this.mBundleDependencies.length];
        for (int i4 = 0; i4 < this.mBundleDependencies.length; i4++) {
            animation.mBundleDependencies[i4] = this.mBundleDependencies[i4];
        }
        return animation;
    }

    public boolean continuousNestedAnimations() {
        return this.mContinuousNestedAnimations;
    }

    public void doDraw(float f, float f2, int i, int i2) {
        int duration = getDuration();
        int i3 = i2 >= duration ? i2 % duration : i2;
        int frameInTime = getFrameInTime(i3);
        if (!continuousNestedAnimations()) {
            i2 = i3 - getFrameStartTime(frameInTime);
        }
        AnimationFrame frame = getFrame(frameInTime);
        if (frame == null) {
            Log.i("Animation", "Invalid frame index " + frameInTime + " for " + this.mResourceID);
        } else {
            frame.resetNestingsIndex();
            frame.doDraw(f, f2, i, i2);
        }
    }

    public void freeResources() {
        DavinciUtilities.modRefCounters(this, -1);
    }

    public int getAlignment() {
        return this.mAlignment;
    }

    public int[] getBundleDependencies() {
        return this.mBundleDependencies;
    }

    public float getCustomScaleValue() {
        return this.mCustomScaleValue;
    }

    public int getDuration() {
        return this.mAnimationDuration;
    }

    public AnimationFrame getFrame(int i) {
        if (this.mFrame == null || i < 0 || i >= this.mFrame.length) {
            return null;
        }
        return this.mFrame[i];
    }

    public int getFrameColorModification(int i) {
        if (hasTimeline()) {
            return getTimelineValue(0, getFrameStartTime(i), isLoopingPreferenced());
        }
        return -8355712;
    }

    public int getFrameCount() {
        return this.mFrame.length;
    }

    public int getFrameDuration(int i) {
        if (i < 0 || i >= this.mFrameDuration.length) {
            return 0;
        }
        return this.mFrameDuration[i];
    }

    public int getFrameInTime(int i) {
        int length = this.mFrameDuration.length;
        do {
            length--;
            if (length < 0) {
                return -1;
            }
        } while (i < this.mFrameStartTime[length]);
        return length;
    }

    public int getFrameStartTime(int i) {
        if (i < 0 || i >= this.mFrameStartTime.length) {
            return 0;
        }
        return this.mFrameStartTime[i];
    }

    public int getGfxProfile() {
        return this.mGfxProfile;
    }

    public int getHeight() {
        return (int) (this.mTimelineHeight * this.mCustomScaleValue);
    }

    public int getResourceID() {
        return this.mResourceID;
    }

    public int getTimelineValue(int i, int i2, boolean z) {
        int i3;
        int duration = getDuration();
        if (i2 >= duration) {
            i3 = z ? i2 % duration : duration - 1;
        } else {
            i3 = i2;
        }
        int value = this.mTimeline[i].getValue(i3, z);
        if (this.mCustomScale) {
            return (i == 4 || i == 3 || i == 1 || i == 2) ? (int) (value * this.mCustomScaleValue) : value;
        }
        return value;
    }

    public int getWidth() {
        return (int) (this.mTimelineWidth * this.mCustomScaleValue);
    }

    public int getWithoutTimelineHeight() {
        return this.mHeight;
    }

    public int getWithoutTimelineWidth() {
        return this.mWidth;
    }

    public int getWithoutTimelineX() {
        return this.mX;
    }

    public int getWithoutTimelineY() {
        return this.mY;
    }

    public int getX() {
        return (int) (this.mTimelineX * this.mCustomScaleValue);
    }

    public int getY() {
        return (int) (this.mTimelineY * this.mCustomScaleValue);
    }

    public boolean hasNestedAnimations(int i) {
        return getFrame(i).hasNestedAnimations();
    }

    public boolean hasTimeline() {
        if (this.mTimeline != null) {
            int i = 6;
            do {
                i--;
                if (i >= 0) {
                }
            } while (this.mTimeline[i].getEventCount() <= 0);
            return true;
        }
        return false;
    }

    public boolean isCustomScale() {
        return this.mCustomScale;
    }

    public boolean isFrameBufferCachingEnabled() {
        return this.mFrameBufferCaching;
    }

    public boolean isFrameReference(int i) {
        return getFrameCount() > 1 && this.mFrameReference[i] != 255;
    }

    public boolean isLoopingPreferenced() {
        return this.mLoopPreference;
    }

    public void setCustomScaleValue(float f) {
        this.mCustomScale = f != 1.0f;
        this.mCustomScaleValue = f;
    }

    public void setFrameBufferCaching(boolean z) {
        this.mFrameBufferCaching = z;
    }
}
