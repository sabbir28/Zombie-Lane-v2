package com.dchoc.spriteobject;

import android.support.v4.view.ViewCompat;
import com.dchoc.opengl.OGL;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class SpriteObject {
    public static final boolean CACHE_GRAPHICS_BUFFERS = false;
    public static final int LOOP_ANIMATION_PREFERENCE = -2;
    public static final int LOOP_FOREVER = -1;
    private static Vector smFrameCacheFree;
    private static Vector smFrameCacheUsed;
    private int mAnimationSpeed;
    private Animation[] mAnimations;
    private Animation mCurrentAnimation;
    private int mCurrentFrameIndex;
    private int mElapsedTime;
    private boolean mForceEachFrame;
    private int mLoopCount;
    private int mLoopCounter;
    private int mLoopedCount;
    private boolean mReversed;
    private static boolean smFrameBufferCaching = false;
    public static int TIME_ACCURACY = 10;
    public static int ANIMATION_SPEED_X1 = 1 << TIME_ACCURACY;
    public static boolean smEnableTexturePurging = true;

    public SpriteObject() {
        this.mAnimationSpeed = ANIMATION_SPEED_X1;
    }

    public SpriteObject(int i) {
        this(DavinciUtilities.loadAnimation(i));
    }

    public SpriteObject(int i, boolean z, int i2) {
        this(DavinciUtilities.loadAnimation(i, z, i2));
    }

    public SpriteObject(Animation animation) {
        this.mAnimationSpeed = ANIMATION_SPEED_X1;
        set(null, animation, -2);
    }

    public SpriteObject(Animation animation, boolean z) {
        this.mAnimationSpeed = ANIMATION_SPEED_X1;
        set(null, animation, z ? -1 : 1);
    }

    public SpriteObject(int[] iArr) {
        this(DavinciUtilities.loadAnimations(iArr));
    }

    public SpriteObject(Animation[] animationArr) {
        this.mAnimationSpeed = ANIMATION_SPEED_X1;
        if (animationArr.length == 1) {
            set(null, animationArr[0], -2);
        } else {
            set(animationArr, null, -2);
        }
    }

    public SpriteObject(Animation[] animationArr, boolean z) {
        this.mAnimationSpeed = ANIMATION_SPEED_X1;
        if (animationArr.length == 1) {
            set(null, animationArr[0], z ? -1 : 1);
        } else {
            set(animationArr, null, z ? -1 : 1);
        }
    }

    public SpriteObject(Object[] objArr, boolean z) {
        this.mAnimationSpeed = ANIMATION_SPEED_X1;
        Animation[] animationArr = new Animation[objArr.length];
        int length = objArr.length;
        while (true) {
            int i = length - 1;
            if (i < 0) {
                break;
            }
            animationArr[i] = (Animation) objArr[i];
            length = i;
        }
        set(animationArr, null, z ? -1 : 1);
    }

    private boolean checkHD() {
        int iCheckHD;
        Animation[] animationArr;
        Animation animation = null;
        if (this.mCurrentAnimation == null || (iCheckHD = this.mCurrentAnimation.checkHD()) == -1) {
            return false;
        }
        try {
            Animation animation2 = new Animation(iCheckHD, true, 0);
            DavinciUtilities.modRefCounters(animation2, 1);
            int currentAnimationIndex = getCurrentAnimationIndex();
            if (this.mAnimations != null) {
                animationArr = this.mAnimations;
                this.mAnimations[currentAnimationIndex] = animation2;
            } else {
                animationArr = null;
                animation = animation2;
            }
            set(animationArr, animation, this.mLoopCount);
            if (currentAnimationIndex != 0) {
                setAnimation(currentAnimationIndex, this.mLoopCount, this.mForceEachFrame);
            }
            DavinciUtilities.modRefCounters(animation, -1);
        } catch (Exception e) {
        }
        return true;
    }

    public static void disableTexturePurging() {
        smEnableTexturePurging = false;
    }

    public static void enableTexturePurging() {
        smEnableTexturePurging = true;
    }

    private static int getPow2(int i) {
        int i2 = 4;
        while (i2 < i) {
            i2 <<= 1;
        }
        return i2;
    }

    public static boolean isFrameBufferCachingEnabled() {
        return smFrameBufferCaching;
    }

    private void set(Animation[] animationArr, Animation animation, int i) {
        if (this.mAnimations != null) {
            freeResources();
        } else if (this.mCurrentAnimation != null) {
            this.mCurrentAnimation.freeResources();
        }
        this.mAnimations = animationArr;
        if (animationArr != null) {
            int length = animationArr.length;
            while (true) {
                length--;
                if (length < 0) {
                    break;
                } else {
                    DavinciUtilities.modRefCounters(animationArr[length], 1);
                }
            }
        } else {
            DavinciUtilities.modRefCounters(animation, 1);
            this.mCurrentAnimation = animation;
        }
        setAnimation(0, i, true);
    }

    public static void setFrameBufferCaching(boolean z) {
        if (smFrameBufferCaching && !z) {
            smFrameCacheUsed = null;
            smFrameCacheFree = null;
        }
        smFrameBufferCaching = z;
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public SpriteObject m7clone() {
        if (this.mLoopCount == -2) {
            return this.mAnimations == null ? new SpriteObject(this.mCurrentAnimation) : new SpriteObject(this.mAnimations);
        }
        if (this.mAnimations == null) {
            return new SpriteObject(this.mCurrentAnimation, this.mLoopCount == -1);
        }
        return new SpriteObject(this.mAnimations, this.mLoopCount == -1);
    }

    public void copyTo(SpriteObject spriteObject) {
        spriteObject.set(this.mAnimations, this.mCurrentAnimation, this.mLoopCount);
    }

    public void draw(float f, float f2) {
        draw(f, f2, 0);
    }

    public void draw(float f, float f2, int i) {
        if (checkHD()) {
            return;
        }
        int elapsedTime = getElapsedTime();
        boolean zIsLooping = isLooping();
        boolean zHasAnimationTimeline = hasAnimationTimeline();
        Animation animation = this.mCurrentAnimation;
        if (this.mCurrentAnimation != null) {
            int timelineValue = zHasAnimationTimeline ? animation.getTimelineValue(0, elapsedTime, zIsLooping) : -8355712;
            int i2 = (timelineValue & ViewCompat.MEASURED_STATE_MASK) >>> 24;
            if (i2 != 0) {
                if (this.mCurrentAnimation.isCustomScale()) {
                    float scaleX = OGL.getScaleX();
                    float scaleY = OGL.getScaleY();
                    float customScaleValue = this.mCurrentAnimation.getCustomScaleValue();
                    OGL.pushParameters();
                    OGL.setScale(scaleX * customScaleValue, scaleY * customScaleValue);
                }
                if (zHasAnimationTimeline) {
                    OGL.pushParameters();
                    f += getTimelineX();
                    f2 += getTimelineY();
                    int timelineValue2 = animation.getTimelineValue(5, elapsedTime, zIsLooping);
                    int timelineValue3 = animation.getTimelineValue(3, elapsedTime, zIsLooping);
                    int timelineValue4 = animation.getTimelineValue(4, elapsedTime, zIsLooping);
                    int iMax = (timelineValue & 16777215) + (Math.max(i2 + ((OGL.getParameters().getColorModification() & ViewCompat.MEASURED_STATE_MASK) >>> 24), 255) << 24);
                    OGL.setPivot(f, f2);
                    OGL.setAngleInt(timelineValue2);
                    OGL.setScaleInt(timelineValue3, timelineValue4);
                    OGL.setColorModification(iMax);
                }
                animation.doDraw(f, f2, i, elapsedTime);
                if (zHasAnimationTimeline) {
                    OGL.popParameters();
                }
                if (this.mCurrentAnimation.isCustomScale()) {
                    OGL.popParameters();
                }
            }
        }
    }

    public void draw(int i, int i2) {
        draw(i, i2, 0);
    }

    public void drawAligned(int i, int i2, int i3, int i4) {
        int alignment = this.mCurrentAnimation != null ? this.mCurrentAnimation.getAlignment() : 0;
        if ((alignment & 8) != 0) {
            i2 += i4;
        } else if ((alignment & 4) != 0) {
            i2 += i4 >> 1;
        }
        if ((alignment & 32) != 0) {
            i += i3;
        } else if ((alignment & 16) != 0) {
            i += i3 >> 1;
        }
        draw(i, i2);
    }

    public void freeResources() {
        if (this.mAnimations != null) {
            int length = this.mAnimations.length;
            while (true) {
                length--;
                if (length < 0) {
                    break;
                } else {
                    this.mAnimations[length].freeResources();
                }
            }
            if (smEnableTexturePurging) {
                DavinciUtilities.releaseUnreferencedImages();
            }
            this.mAnimations = null;
        } else if (this.mCurrentAnimation != null) {
            this.mCurrentAnimation.freeResources();
            if (smEnableTexturePurging) {
                DavinciUtilities.releaseUnreferencedImages();
            }
        }
        this.mCurrentAnimation = null;
    }

    public int getAnimationCount() {
        if (this.mAnimations == null) {
            return this.mCurrentAnimation != null ? 1 : 0;
        }
        return this.mAnimations.length;
    }

    public int getAnimationLength() {
        if (this.mCurrentAnimation == null) {
            return 0;
        }
        return this.mCurrentAnimation.getDuration();
    }

    public int[] getBundleDependencies() {
        return this.mCurrentAnimation.getBundleDependencies();
    }

    public CollisionBox getCollisionBox(int i) {
        AnimationFrame currentAnimationFrame = getCurrentAnimationFrame(this.mCurrentFrameIndex);
        if (currentAnimationFrame == null) {
            return null;
        }
        return currentAnimationFrame.getCollisionBox(i);
    }

    public CollisionBox[] getCollisionBoxes() {
        AnimationFrame currentAnimationFrame = getCurrentAnimationFrame(this.mCurrentFrameIndex);
        if (currentAnimationFrame == null) {
            return null;
        }
        return currentAnimationFrame.getCollisionBoxes();
    }

    public float[] getCollisionPolygon() {
        AnimationFrame currentAnimationFrame = getCurrentAnimationFrame(this.mCurrentFrameIndex);
        if (currentAnimationFrame == null) {
            return null;
        }
        return currentAnimationFrame.getCollisionPolygon();
    }

    public Animation getCurrentAnimationData() {
        return this.mCurrentAnimation;
    }

    public AnimationFrame getCurrentAnimationFrame(int i) {
        if (this.mCurrentAnimation != null && i + 1 <= this.mCurrentAnimation.getFrameCount()) {
            return this.mCurrentAnimation.getFrame(i);
        }
        return null;
    }

    public int getCurrentAnimationIndex() {
        int i = 0;
        if (this.mAnimations != null && this.mCurrentAnimation != null) {
            while (this.mCurrentAnimation != this.mAnimations[i]) {
                i++;
            }
        }
        return i;
    }

    public int getCurrentAnimationResourceID() {
        if (this.mCurrentAnimation == null) {
            return -1;
        }
        return this.mCurrentAnimation.getResourceID();
    }

    public int getCurrentFrameAlpha() {
        return getCurrentFrameColorModification() >>> 24;
    }

    public int getCurrentFrameColorModification() {
        if (!hasAnimationTimeline()) {
            return -8355712;
        }
        return this.mCurrentAnimation.getTimelineValue(0, getElapsedTime(), isLooping());
    }

    public int getCurrentFrameIndex() {
        return this.mCurrentFrameIndex;
    }

    public int getElapsedTime() {
        if (this.mCurrentAnimation == null) {
            return 0;
        }
        return this.mCurrentAnimation.getFrameStartTime(this.mCurrentFrameIndex) + (this.mElapsedTime >> TIME_ACCURACY);
    }

    public int getFrameCount() {
        if (this.mCurrentAnimation == null) {
            return 0;
        }
        return this.mCurrentAnimation.getFrameCount();
    }

    public int getFrameHeight() {
        if (this.mCurrentFrameIndex >= 0) {
            return getFrameHeight(this.mCurrentFrameIndex);
        }
        return 0;
    }

    public int getFrameHeight(int i) {
        AnimationFrame currentAnimationFrame = getCurrentAnimationFrame(i);
        if (currentAnimationFrame == null) {
            return 0;
        }
        return currentAnimationFrame.getHeight();
    }

    public int getFrameWidth() {
        if (this.mCurrentFrameIndex >= 0) {
            return getFrameWidth(this.mCurrentFrameIndex);
        }
        return 0;
    }

    public int getFrameWidth(int i) {
        AnimationFrame currentAnimationFrame = getCurrentAnimationFrame(i);
        if (currentAnimationFrame == null) {
            return 0;
        }
        return currentAnimationFrame.getWidth();
    }

    public int getHeight() {
        if (this.mCurrentAnimation == null) {
            return 0;
        }
        return this.mCurrentAnimation.getHeight();
    }

    public int getLoopedCount() {
        return this.mLoopedCount;
    }

    public int getPivotX() {
        if (this.mCurrentAnimation == null) {
            return 0;
        }
        return this.mCurrentAnimation.getX();
    }

    public int getPivotY() {
        if (this.mCurrentAnimation == null) {
            return 0;
        }
        return this.mCurrentAnimation.getY();
    }

    public float[][] getPolygons() {
        AnimationFrame currentAnimationFrame = getCurrentAnimationFrame(this.mCurrentFrameIndex);
        return currentAnimationFrame == null ? (float[][]) null : currentAnimationFrame.getPolygons();
    }

    public int getTimelineX() {
        if (hasAnimationTimeline()) {
            return this.mCurrentAnimation.getTimelineValue(1, getElapsedTime(), isLooping());
        }
        return 0;
    }

    public int getTimelineY() {
        if (hasAnimationTimeline()) {
            return this.mCurrentAnimation.getTimelineValue(2, getElapsedTime(), isLooping());
        }
        return 0;
    }

    public int getWidth() {
        if (this.mCurrentAnimation == null) {
            return 0;
        }
        return this.mCurrentAnimation.getWidth();
    }

    public boolean hasAnimationTimeline() {
        if (this.mCurrentAnimation != null) {
            return this.mCurrentAnimation.hasTimeline();
        }
        return false;
    }

    public boolean isFinishedAnimation() {
        return this.mLoopCounter == 0;
    }

    public boolean isLooping() {
        return this.mLoopCounter == -1 || this.mLoopCounter > 1;
    }

    public boolean isLoopingPreferenced() {
        if (this.mCurrentAnimation == null) {
            return false;
        }
        return this.mCurrentAnimation.isLoopingPreferenced();
    }

    public void logicUpdate(int i) {
        if (this.mLoopCounter == 0) {
            return;
        }
        if (i > 0 && (i = i * this.mAnimationSpeed) == 0 && this.mAnimationSpeed > 0) {
            i = 1;
        }
        if (this.mCurrentAnimation != null) {
            if (this.mReversed) {
                this.mElapsedTime -= i;
                while (this.mElapsedTime < 0) {
                    this.mCurrentFrameIndex--;
                    if (this.mCurrentFrameIndex == -1) {
                        if (this.mLoopCounter > 0) {
                            this.mLoopCounter--;
                        }
                        if (this.mLoopCounter == 0) {
                            this.mCurrentFrameIndex = 0;
                            this.mElapsedTime = 0;
                            return;
                        } else {
                            this.mCurrentFrameIndex = this.mCurrentAnimation.getFrameCount() - 1;
                            this.mLoopedCount++;
                        }
                    }
                    int frameDuration = this.mCurrentAnimation.getFrameDuration(this.mCurrentFrameIndex);
                    if (frameDuration != Integer.MAX_VALUE) {
                        frameDuration <<= TIME_ACCURACY;
                    }
                    this.mElapsedTime += frameDuration;
                    if (this.mForceEachFrame) {
                        this.mElapsedTime = frameDuration - 1;
                    }
                }
                return;
            }
            int frameDuration2 = this.mCurrentAnimation.getFrameDuration(this.mCurrentFrameIndex);
            this.mElapsedTime += i;
            if (this.mElapsedTime < 0) {
                this.mElapsedTime -= Integer.MIN_VALUE;
            }
            while ((this.mElapsedTime >> TIME_ACCURACY) >= frameDuration2) {
                int i2 = frameDuration2 << TIME_ACCURACY;
                this.mElapsedTime -= i2;
                if (this.mForceEachFrame) {
                    this.mElapsedTime = 0;
                }
                int frameCount = this.mCurrentAnimation.getFrameCount();
                this.mCurrentFrameIndex++;
                if (this.mCurrentFrameIndex >= frameCount) {
                    if (this.mLoopCounter > 0) {
                        this.mLoopCounter--;
                    }
                    if (this.mLoopCounter == 0) {
                        this.mCurrentFrameIndex = frameCount - 1;
                        this.mElapsedTime = i2 - 1;
                        return;
                    } else {
                        this.mCurrentFrameIndex = 0;
                        this.mLoopedCount++;
                    }
                }
                frameDuration2 = this.mCurrentAnimation.getFrameDuration(this.mCurrentFrameIndex);
                int i3 = frameDuration2 << TIME_ACCURACY;
            }
        }
    }

    public void setAnimation(int i, int i2, boolean z) {
        if (this.mAnimations != null) {
            this.mCurrentAnimation = this.mAnimations[i];
        }
        this.mLoopCount = i2;
        this.mForceEachFrame = z;
        if (this.mReversed) {
            setAnimationFrame(getFrameCount() - 1);
        } else {
            setAnimationFrame(0);
        }
    }

    public void setAnimationFrame(int i) {
        this.mCurrentFrameIndex = i;
        this.mLoopedCount = 0;
        if (this.mLoopCount != -2) {
            this.mLoopCounter = this.mLoopCount;
        } else if (isLoopingPreferenced()) {
            this.mLoopCounter = -1;
        } else {
            this.mLoopCounter = 1;
        }
        if (this.mReversed) {
            this.mElapsedTime = (this.mCurrentAnimation.getFrameDuration(i) << TIME_ACCURACY) - 1;
        } else {
            this.mElapsedTime = 0;
        }
    }

    public void setAnimationSpeed(int i) {
        this.mAnimationSpeed = i;
    }

    public void setElapsedTime(int i) {
        int i2;
        if (i < 0) {
            return;
        }
        int animationLength = getAnimationLength();
        if (animationLength == 0) {
            animationLength = 1;
        }
        boolean zIsLooping = isLooping();
        if (zIsLooping) {
            i2 = i % animationLength;
        } else {
            i2 = i > animationLength ? animationLength : i;
        }
        setAnimationFrame(0);
        boolean z = this.mForceEachFrame;
        int i3 = this.mAnimationSpeed;
        this.mForceEachFrame = false;
        this.mAnimationSpeed = ANIMATION_SPEED_X1;
        logicUpdate(i2);
        this.mAnimationSpeed = i3;
        this.mForceEachFrame = z;
        if (zIsLooping) {
            this.mLoopedCount = i / animationLength;
        }
    }

    public void setLooping(int i) {
        int elapsedTime = getElapsedTime();
        setAnimation(getCurrentAnimationIndex(), i, this.mForceEachFrame);
        setElapsedTime(elapsedTime);
    }

    public void setReversedPlayback(boolean z) {
        this.mReversed = z;
    }
}
