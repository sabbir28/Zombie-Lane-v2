package com.dchoc.spriteobject;

import com.dchoc.hud.WindowManager;
import com.dchoc.opengl.OGL;
import com.dchoc.opengl.OGLRegion;
import com.dchoc.toolkit.DChocImage;
import com.dchoc.toolkit.IByteArray;
import com.dchoc.toolkit.ResourceIDs;
import java.io.IOException;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class AnimationFrame {
    private static final int COLLISION_POLYGON_COUNT_0 = -1;
    public static final int MAX_DURATION = Integer.MAX_VALUE;
    private static Vector smFrameBufferCacheFree;
    private CollisionBox[] mCollisionBox;
    private int mCollisionPolygon;
    private DChocImage mFrameBuffer;
    private int mHeight;
    private short mNestingsIndex;
    private int mParentAnimRid;
    private Animation mParentAnimation;
    private ParticleEmitter[] mParticleEmitter;
    private float[][] mPolygon;
    private int[][] mRenderable;
    private int mWidth;
    private static final int[] SCALED_NESTINGS = {ResourceIDs.ANM_ICONS_BUILDINGS_DOG_HOUSE_IPHONE, ResourceIDs.ANM_ICONS_BUILDINGS_GARAGE_IPHONE, ResourceIDs.ANM_ICONS_BUILDINGS_GARDEN_SHED_IPHONE, ResourceIDs.ANM_ICONS_BUILDINGS_OLD_CAR_IPHONE, ResourceIDs.ANM_ICONS_BUILDINGS_TOOL_SHED_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_APPLE_TREE_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_ATM_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_BASKETBALL_HOOPL_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_BBQ_GRILL01_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_BBQ_GRILL02_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_CACTUS_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_CLOTH_LINE_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_DEAD_OFF_MY_LAWN_SIGN_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_DECK_CHAIR_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_DECK_TABLE_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_FIRE_BARREL_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_FLOWER_BED_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_MAILBOX_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_NO_TRESPASSING_SIGN_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_PAVEMENT_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_SHOPPING_CART_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_SIDEWALK_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_SQUARE_BUSH_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_SWIMMING_POOL_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_TOMBSTONE_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_TREE_IN_A_POT_IPHONE, ResourceIDs.ANM_ICONS_DECORATIONS_ZOMBIE_GARDEN_GNOME_IPHONE};
    private static final CollisionBox[] COLLISION_BOX_COUNT_0 = new CollisionBox[0];
    private static final ParticleEmitter[] PARTICLE_EMITTER_COUNT_0 = new ParticleEmitter[0];
    private static final int[][] RENDERABLE_COUNT_0 = new int[0][];
    private static final float[][] POLYGON_COUNT_0 = new float[0][];
    private static int[] smImageCacheReturnValue = new int[2];

    private AnimationFrame() {
    }

    public AnimationFrame(boolean z, Animation animation) {
        if (z) {
            this.mCollisionBox = COLLISION_BOX_COUNT_0;
            this.mParticleEmitter = PARTICLE_EMITTER_COUNT_0;
            this.mRenderable = RENDERABLE_COUNT_0;
            this.mPolygon = POLYGON_COUNT_0;
        }
        this.mCollisionPolygon = -1;
        this.mParentAnimation = animation;
    }

    private int getParticleEmitterCount() {
        if (this.mParticleEmitter == null) {
            return 0;
        }
        int i = 0;
        for (int i2 = 0; i2 < this.mParticleEmitter.length; i2++) {
            if (this.mParticleEmitter[i2] != null) {
                i++;
            }
        }
        return i;
    }

    public AnimationFrame clone(Animation animation) {
        AnimationFrame animationFrame = new AnimationFrame();
        animationFrame.mParentAnimation = animation;
        animationFrame.mFrameBuffer = this.mFrameBuffer;
        animationFrame.mRenderable = this.mRenderable;
        animationFrame.mPolygon = this.mPolygon;
        animationFrame.mCollisionPolygon = this.mCollisionPolygon;
        animationFrame.mCollisionBox = this.mCollisionBox;
        animationFrame.mWidth = this.mWidth;
        animationFrame.mHeight = this.mHeight;
        if (this.mParticleEmitter != null) {
            int particleEmitterCount = getParticleEmitterCount();
            animationFrame.mParticleEmitter = new ParticleEmitter[particleEmitterCount];
            for (int i = 0; i < particleEmitterCount; i++) {
                animationFrame.mParticleEmitter[i] = this.mParticleEmitter[i].m6clone();
            }
        }
        return animationFrame;
    }

    public void doDraw(float f, float f2, int i, int i2) {
        int clipHeight;
        int clipWidth;
        int clipY;
        int clipX;
        boolean z;
        boolean z2 = false;
        int i3 = 0;
        int i4 = 0;
        int i5 = 0;
        int i6 = 0;
        float pivotX = OGL.getPivotX();
        float pivotY = OGL.getPivotY();
        OGL.setPivot(f, f2);
        int length = this.mRenderable.length;
        int i7 = 0;
        while (true) {
            int i8 = i7;
            if (i8 >= length) {
                break;
            }
            int[] iArr = this.mRenderable[i8];
            float[] fArr = this.mPolygon[i8];
            int i9 = iArr[0];
            if (i9 == 1) {
                int i10 = iArr[1];
                int i11 = iArr[2];
                int i12 = iArr[3];
                if (i12 == DavinciUtilities.TRACK_IMAGEINDEX) {
                }
                OGLRegion imageFromCache = DavinciUtilities.getImageFromCache(i12);
                if (i12 == DavinciUtilities.TRACK_IMAGEINDEX) {
                }
                int i13 = iArr[4];
                int i14 = (i13 & 1) != 0 ? 1 : 0;
                if ((i13 & 2) != 0) {
                    i14 |= 2;
                }
                OGL.drawTexture(imageFromCache, i10, i11, i14, i, 20);
            } else if (i9 == 7) {
                if (z2) {
                    OGL.setClip(i3, i4, i5, i6);
                    clipHeight = i6;
                    clipWidth = i5;
                    clipY = i4;
                    clipX = i3;
                    z = z2;
                } else {
                    z = true;
                    clipX = OGL.getClipX();
                    clipY = OGL.getClipY();
                    clipWidth = OGL.getClipWidth();
                    clipHeight = OGL.getClipHeight();
                }
                OGL.clipRect(iArr[1] + ((int) f), iArr[2] + ((int) f2), iArr[3], iArr[4]);
                i6 = clipHeight;
                i5 = clipWidth;
                i4 = clipY;
                i3 = clipX;
                z2 = z;
            } else if (i9 == 9) {
                float customScaleValue = this.mParentAnimation.getCustomScaleValue() * iArr[1];
                float customScaleValue2 = iArr[2] * this.mParentAnimation.getCustomScaleValue();
                int i15 = iArr[4];
                if ((i & 1) != 0) {
                    customScaleValue *= -1.0f;
                }
                if ((i & 2) != 0) {
                    customScaleValue2 *= -1.0f;
                }
                float x = customScaleValue + f;
                float y = customScaleValue2 + f2;
                SpriteObject spriteObjectFromCache = DavinciUtilities.getSpriteObjectFromCache(i15);
                if (spriteObjectFromCache != null) {
                    float customScaleValue3 = this.mParentAnimation.isCustomScale() ? this.mParentAnimation.getCustomScaleValue() : 1.0f;
                    if (!WindowManager.isEmpty()) {
                        for (int i16 = 0; i16 < SCALED_NESTINGS.length; i16++) {
                            if (this.mParentAnimRid == SCALED_NESTINGS[i16]) {
                                CollisionBox collisionBox = spriteObjectFromCache.getCollisionBox(0);
                                CollisionBox collisionBox2 = this.mCollisionBox[this.mNestingsIndex];
                                this.mNestingsIndex = (short) (this.mNestingsIndex + 1);
                                if (collisionBox != null && collisionBox2 != null) {
                                    x += (((int) (collisionBox.getX() * customScaleValue3)) - collisionBox2.getX()) / 2;
                                    y += (((int) (collisionBox.getY() * customScaleValue3)) - collisionBox2.getY()) / 2;
                                }
                            }
                        }
                    }
                    spriteObjectFromCache.setElapsedTime(i2);
                    if (this.mParentAnimation.isCustomScale()) {
                        float scaleX = OGL.getScaleX();
                        float scaleY = OGL.getScaleY();
                        OGL.pushParameters();
                        OGL.setScale(scaleX / customScaleValue3, scaleY / customScaleValue3);
                    }
                    spriteObjectFromCache.draw(x, y, i);
                    if (this.mParentAnimation.isCustomScale()) {
                        OGL.popParameters();
                    }
                }
            } else if (i9 == 10) {
                ParticleEmitter particleEmitter = this.mParticleEmitter[iArr[1]];
                if (particleEmitter.isDynamicEmitterPosition()) {
                    particleEmitter.setElapsedTime(i2, (int) f, (int) f2);
                    particleEmitter.render(0, 0);
                } else {
                    particleEmitter.setElapsedTime(i2, 0, 0);
                    particleEmitter.render((int) f, (int) f2);
                }
            } else {
                if (this.mParentAnimation.isCustomScale()) {
                    float scaleX2 = OGL.getScaleX();
                    float scaleY2 = OGL.getScaleY();
                    OGL.pushParameters();
                    OGL.setScale(scaleX2 / this.mParentAnimation.getCustomScaleValue(), scaleY2 / this.mParentAnimation.getCustomScaleValue());
                }
                OGL.setColorRGB(iArr[1]);
                if (i9 == 4) {
                    OGL.drawLine(iArr[2], iArr[3], iArr[4], iArr[5]);
                } else if (i9 == 3 || i9 == 2 || i9 == 5) {
                    int i17 = iArr[2];
                    int i18 = iArr[3];
                    int i19 = iArr[4];
                    int i20 = iArr[5];
                    if (i == 1 && i17 != 0) {
                        i17 = (-i17) - i19;
                    }
                    if (i9 == 3) {
                        OGL.drawRect(i17, i18, i19, i20);
                    } else if (i9 == 2) {
                        OGL.fillRect(i17, i18, i19, i20);
                    } else if (i9 == 5) {
                        OGL.fillEllipse(i17, i18, i19, i20);
                    }
                } else if (i9 == 6) {
                    OGL.fillPolygon(iArr[2], fArr, i);
                } else {
                    OGL.fillBezier(iArr[2], fArr, i);
                }
                if (this.mParentAnimation.isCustomScale()) {
                    OGL.popParameters();
                }
            }
            i7 = i8 + 1;
        }
        if (z2) {
            OGL.setClip(i3, i4, i5, i6);
        }
        OGL.setPivot(pivotX, pivotY);
    }

    public void freeFrameBufferResources() {
        if (this.mFrameBuffer != null) {
            this.mFrameBuffer = null;
        }
    }

    public CollisionBox getCollisionBox(int i) {
        int length = this.mCollisionBox.length;
        do {
            length--;
            if (length < 0) {
                return null;
            }
        } while (this.mCollisionBox[length].getId() != i);
        return this.mCollisionBox[length];
    }

    public CollisionBox[] getCollisionBoxes() {
        return this.mCollisionBox;
    }

    public float[] getCollisionPolygon() {
        if (this.mCollisionPolygon == -1) {
            return null;
        }
        return this.mPolygon[this.mCollisionPolygon];
    }

    public int getHeight() {
        return this.mHeight;
    }

    public ParticleEmitter getParticleEmitter(int i) {
        int length = this.mParticleEmitter.length;
        do {
            length--;
            if (length < 0) {
                return null;
            }
        } while (this.mParticleEmitter[length].getId() != i);
        return this.mParticleEmitter[length];
    }

    public ParticleEmitter[] getParticleEmitters() {
        return this.mParticleEmitter;
    }

    public float[][] getPolygons() {
        return this.mPolygon;
    }

    public int[][] getRenderables() {
        return this.mRenderable;
    }

    public int getTextures(OGLRegion[] oGLRegionArr) {
        int length = oGLRegionArr != null ? oGLRegionArr.length : 0;
        int length2 = this.mRenderable.length;
        int i = 0;
        for (int i2 = 0; i2 < length2; i2++) {
            int[] iArr = this.mRenderable[i2];
            if (iArr[0] == 1) {
                if (i < length) {
                    oGLRegionArr[i] = DavinciUtilities.getImageFromCache(iArr[3]);
                }
                i++;
            }
        }
        return i;
    }

    public int getWidth() {
        return this.mWidth;
    }

    public boolean hasNestedAnimations() {
        int[][] renderables = getRenderables();
        int length = renderables.length;
        do {
            length--;
            if (length < 0) {
                return false;
            }
        } while (renderables[length][0] != 9);
        return true;
    }

    public boolean loadFrameData(IByteArray iByteArray, boolean z, boolean z2, float f) throws IOException {
        short s;
        short s2;
        int unsignedByte;
        int unsignedByte2;
        int[] iArr;
        boolean z3;
        int[] iArr2;
        float[] fArr;
        boolean z4;
        boolean z5 = true;
        if (z) {
            this.mWidth = iByteArray.readUnsignedByte();
            this.mHeight = iByteArray.readUnsignedByte();
        } else {
            this.mWidth = iByteArray.readShort();
            this.mHeight = iByteArray.readShort();
        }
        this.mWidth = (int) (this.mWidth * f);
        this.mHeight = (int) (this.mHeight * f);
        int unsignedByte3 = iByteArray.readUnsignedByte();
        if (unsignedByte3 == 0) {
            this.mCollisionBox = COLLISION_BOX_COUNT_0;
        } else {
            this.mCollisionBox = new CollisionBox[unsignedByte3];
            for (int i = 0; i < unsignedByte3; i++) {
                int unsignedByte4 = iByteArray.readUnsignedByte();
                if (z) {
                    s = iByteArray.readByte();
                    s2 = iByteArray.readByte();
                    unsignedByte = iByteArray.readUnsignedByte();
                    unsignedByte2 = iByteArray.readUnsignedByte();
                } else {
                    s = iByteArray.readShort();
                    s2 = iByteArray.readShort();
                    unsignedByte = iByteArray.readShort();
                    unsignedByte2 = iByteArray.readShort();
                }
                this.mCollisionBox[i] = new CollisionBox((int) (s * f), (int) (s2 * f), (int) (unsignedByte * f), (int) (unsignedByte2 * f), unsignedByte4);
            }
        }
        int i2 = iByteArray.readShort();
        if (i2 == 0) {
            this.mRenderable = RENDERABLE_COUNT_0;
            this.mPolygon = POLYGON_COUNT_0;
        } else {
            this.mRenderable = new int[i2][];
            this.mPolygon = new float[i2][];
        }
        for (int i3 = 0; i3 < i2; i3++) {
            float[] fArr2 = null;
            int unsignedByte5 = iByteArray.readUnsignedByte();
            if (unsignedByte5 == 1) {
                int[] iArr3 = new int[5];
                if (z) {
                    iArr3[1] = iByteArray.readByte();
                    iArr3[2] = iByteArray.readByte();
                } else {
                    iArr3[1] = iByteArray.readShort();
                    iArr3[2] = iByteArray.readShort();
                }
                int unsignedByte6 = iByteArray.readUnsignedByte();
                if (DavinciUtilities.loadImageIntoCache(iByteArray.readInt(), iByteArray.readUnsignedByte(), unsignedByte6 & 15, (unsignedByte6 >> 4) + 1, z2, smImageCacheReturnValue)) {
                    iArr3[3] = smImageCacheReturnValue[0];
                    iArr3[4] = smImageCacheReturnValue[1];
                    z4 = z5;
                } else {
                    z4 = false;
                }
                iArr2 = iArr3;
                z5 = z4;
            } else if (unsignedByte5 == 9) {
                iArr2 = new int[5];
                if (z) {
                    iArr2[1] = iByteArray.readByte();
                    iArr2[2] = iByteArray.readByte();
                } else {
                    iArr2[1] = iByteArray.readShort();
                    iArr2[2] = iByteArray.readShort();
                }
                iByteArray.readUnsignedByte();
                iArr2[4] = DavinciUtilities.loadAnimationIntoCache(iByteArray.readInt(), z2, this.mParentAnimation.getGfxProfile(), this.mParentAnimation.getCustomScaleValue());
                this.mParentAnimation.addAsBundleListener(DavinciUtilities.getSpriteObjectFromCache(iArr2[4]).getBundleDependencies());
            } else if (unsignedByte5 == 7) {
                iArr2 = new int[5];
                if (z) {
                    iArr2[1] = iByteArray.readByte();
                    iArr2[2] = iByteArray.readByte();
                    iArr2[3] = iByteArray.readUnsignedByte();
                    iArr2[4] = iByteArray.readUnsignedByte();
                } else {
                    iArr2[1] = iByteArray.readShort();
                    iArr2[2] = iByteArray.readShort();
                    iArr2[3] = iByteArray.readShort();
                    iArr2[4] = iByteArray.readShort();
                }
            } else if (unsignedByte5 == 10) {
                int i4 = iByteArray.readShort();
                int[] iArr4 = new int[i4 + 3];
                iArr4[2] = i4;
                SpriteObject[] spriteObjectArr = new SpriteObject[i4];
                for (int i5 = 0; i5 < i4; i5++) {
                    int iLoadAnimationIntoCache = DavinciUtilities.loadAnimationIntoCache(iByteArray.readInt(), z2, this.mParentAnimation.getGfxProfile(), this.mParentAnimation.getCustomScaleValue());
                    iArr4[i5 + 3] = iLoadAnimationIntoCache;
                    spriteObjectArr[i5] = DavinciUtilities.getSpriteObjectFromCache(iLoadAnimationIntoCache);
                }
                ParticleEmitter particleEmitter = z ? new ParticleEmitter(iByteArray.readByte(), iByteArray.readByte(), iByteArray.readUnsignedByte(), iByteArray.readUnsignedByte()) : new ParticleEmitter(iByteArray.readShort(), iByteArray.readShort(), iByteArray.readShort(), iByteArray.readShort());
                particleEmitter.setAnimations(spriteObjectArr);
                particleEmitter.setRandomizeAnimationSelection(iByteArray.readByte() == 1);
                particleEmitter.setDrawNewestParticleFirst(iByteArray.readByte() == 1);
                particleEmitter.setRandomizeParticleSpread(iByteArray.readByte() == 1);
                particleEmitter.setDynamicEmitterPosition(iByteArray.readByte() == 1);
                particleEmitter.setFixedParticleLife(iByteArray.readByte() == 1);
                particleEmitter.setId(iByteArray.readShort());
                particleEmitter.setMaxParticleCount(iByteArray.readShort());
                particleEmitter.setGravityX(iByteArray.readShort());
                particleEmitter.setGravityY(iByteArray.readShort());
                particleEmitter.setParticleMinAcceleration(iByteArray.readShort());
                particleEmitter.setParticleMaxAcceleration(iByteArray.readShort());
                particleEmitter.setParticleMinAngle(iByteArray.readShort());
                particleEmitter.setParticleMaxAngle(iByteArray.readShort());
                particleEmitter.setParticleSpreadStep(iByteArray.readShort());
                particleEmitter.setParticleMinStartVelocity(iByteArray.readShort());
                particleEmitter.setParticleMaxStartVelocity(iByteArray.readShort());
                particleEmitter.setParticleMinEndVelocity(iByteArray.readShort());
                particleEmitter.setParticleMaxEndVelocity(iByteArray.readShort());
                particleEmitter.setParticleMinLife(iByteArray.readInt());
                particleEmitter.setParticleMaxLife(iByteArray.readInt());
                particleEmitter.setDuration(iByteArray.readInt());
                particleEmitter.setEmissionInterval(iByteArray.readInt());
                if (this.mParticleEmitter == null) {
                    this.mParticleEmitter = new ParticleEmitter[i2 - i3];
                }
                for (int i6 = 0; i6 < this.mParticleEmitter.length; i6++) {
                    if (this.mParticleEmitter[i6] == null) {
                        this.mParticleEmitter[i6] = particleEmitter;
                        iArr4[1] = i6;
                        break;
                    }
                }
                iArr2 = iArr4;
            } else {
                int i7 = iByteArray.readInt();
                if (unsignedByte5 == 8 || unsignedByte5 == 6) {
                    iArr = null;
                    z3 = true;
                } else {
                    iArr = new int[6];
                    z3 = false;
                }
                if (z) {
                    if (z3) {
                        int unsignedByte7 = iByteArray.readUnsignedByte();
                        iArr2 = new int[]{0, 0, unsignedByte7};
                        int i8 = unsignedByte7 * 2;
                        fArr = new float[i8];
                        for (int i9 = 0; i9 < i8; i9++) {
                            fArr[i9] = iByteArray.readByte() * this.mParentAnimation.getCustomScaleValue();
                        }
                    } else {
                        iArr[2] = (int) (iByteArray.readByte() * this.mParentAnimation.getCustomScaleValue());
                        iArr[3] = (int) (iByteArray.readByte() * this.mParentAnimation.getCustomScaleValue());
                        if (unsignedByte5 == 4) {
                            iArr[4] = (int) (iByteArray.readByte() * this.mParentAnimation.getCustomScaleValue());
                            iArr[5] = (int) (iByteArray.readByte() * this.mParentAnimation.getCustomScaleValue());
                            iArr2 = iArr;
                            fArr = null;
                        } else {
                            iArr[4] = (int) (iByteArray.readUnsignedByte() * this.mParentAnimation.getCustomScaleValue());
                            iArr[5] = (int) (iByteArray.readUnsignedByte() * this.mParentAnimation.getCustomScaleValue());
                            iArr2 = iArr;
                            fArr = null;
                        }
                    }
                } else if (z3) {
                    int unsignedByte8 = iByteArray.readUnsignedByte();
                    iArr2 = new int[]{0, 0, unsignedByte8};
                    int i10 = unsignedByte8 * 2;
                    fArr = new float[i10];
                    for (int i11 = 0; i11 < i10; i11++) {
                        fArr[i11] = iByteArray.readShort() * this.mParentAnimation.getCustomScaleValue();
                    }
                } else {
                    for (int i12 = 0; i12 < 4; i12++) {
                        iArr[2 + i12] = (int) (iByteArray.readShort() * this.mParentAnimation.getCustomScaleValue());
                    }
                    iArr2 = iArr;
                    fArr = null;
                }
                iArr2[1] = i7;
                fArr2 = fArr;
            }
            iArr2[0] = unsignedByte5;
            this.mRenderable[i3] = iArr2;
            this.mPolygon[i3] = fArr2;
            if (fArr2 != null) {
                this.mCollisionPolygon = i3;
            }
        }
        return z5;
    }

    public void resetNestingsIndex() {
        this.mNestingsIndex = (short) 0;
    }

    public void setHeight(int i) {
        this.mHeight = i;
    }

    public void setParentAnimRid(int i) {
        this.mParentAnimRid = i;
    }

    public void setWidth(int i) {
        this.mWidth = i;
    }
}
