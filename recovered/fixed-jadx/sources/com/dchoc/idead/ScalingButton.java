package com.dchoc.idead;

import com.dchoc.imagefont.ImageFont;
import com.dchoc.spriteobject.CollisionBox;
import com.dchoc.spriteobject.SpriteObject;
import com.dchoc.toolkit.IButton;
import com.dchoc.toolkit.Toolkit;
import javax.microedition.lcdui.Graphics;

/* JADX INFO: loaded from: classes.dex */
public class ScalingButton implements IButton {
    public static final int ALIGNMENT_BOTTOM = 32;
    public static final int ALIGNMENT_CENTER = 67;
    public static final int ALIGNMENT_HCENTER = 1;
    public static final int ALIGNMENT_LEFT = 4;
    public static final int ALIGNMENT_RIGHT = 8;
    public static final int ALIGNMENT_TOP = 16;
    public static final int ALIGNMENT_VCENTER = 66;
    public static final int BUTTON_DISPATCH_EVENT = 6;
    public static final int BUTTON_HIGHLIGHTED = 1;
    public static final int BUTTON_IDLE = 0;
    public static final int BUTTON_LOCKED_HIGHLIGHTED = 4;
    public static final int BUTTON_LOCKED_IDLE = 3;
    public static final int BUTTON_LOCKED_SELECTED = 5;
    public static final int BUTTON_SELECTED = 2;
    private static final int COLLISION_BOX_AREA_LEFT = 0;
    private static final int COLLISION_BOX_AREA_RIGHT = 1;
    private static final int COLLISION_BOX_MARGIN = 2;
    public static final int EVENT_DATA_EVENT_ID = 0;
    public static final int EVENT_DATA_EVENT_TYPE = 1;
    private static final int INDEX_TILE_WIDTH = 5;
    private static final int INDEX_TILE_X = 4;
    private static final int INDEX_X_LEFT = 0;
    private static final int INDEX_X_RIGHT = 2;
    private static final int INDEX_Y_LEFT = 1;
    private static final int INDEX_Y_RIGHT = 3;
    private static final int PRESSED_SIZE_INCREASE = 10;
    public static final int SHRINK_TO_FIT = -1;
    public static final int STATE_NONE = -1;
    private static final int SWITCH_MARGIN = 30;
    public static final int SWITCH_NOT_USED = -1;
    private static final int TEXT_XMARGIN = 3;
    private static final int TEXT_YMARGIN = 3;
    private int mAlignment;
    private int mButtonCollisionXOffset;
    private int mButtonCollisionYOffset;
    private int mButtonHeight;
    private SpriteObject mButtonIcon;
    private int mButtonTextAreaHeight;
    private int mButtonTextAreaWidth;
    private SpriteObject mButtonTiles;
    private int mButtonWidth;
    private int mButtonX;
    private int mButtonY;
    private ImageFont[] mFonts;
    private String mLabel;
    private int mLeftTileStart;
    private int mMiddleTileStart;
    private int mMiddleTileWidth;
    private int mRightTileWidth;
    private int mState;
    private SpriteObject mSwitchGraphics;
    private int mSwitchState;
    private String[] mSwitchTexts;
    private int mSwitchValueCount;
    private int mTextAlignment;
    private int[] mEvent = new int[2];
    private int mNextState = -1;
    private int[][] mButtonTextPosition = {new int[]{3, 3, 3, 3, -1, -1}, new int[]{3, 3, 3, 3, -1, -1}, new int[]{3, 3, 3, 3, -1, -1}, new int[]{3, 3, 3, 3, -1, -1}, new int[]{3, 3, 3, 3, -1, -1}, new int[]{3, 3, 3, 3, -1, -1}};
    private boolean mVisible = true;

    public ScalingButton(int i, int i2, int i3, int i4, int i5, int i6, String str, int[] iArr, int i7, int i8, int i9, ImageFont[] imageFontArr, int i10, String[] strArr) {
        this.mSwitchState = -1;
        this.mButtonX = i;
        this.mButtonY = i2;
        this.mAlignment = i5;
        this.mTextAlignment = i6;
        this.mLabel = str;
        if (i10 != -1) {
            this.mSwitchGraphics = new SpriteObject(i10);
            this.mSwitchState = 0;
            this.mSwitchValueCount = this.mSwitchGraphics.getAnimationCount();
        } else if (strArr != null) {
            this.mSwitchTexts = strArr;
            this.mSwitchState = 0;
            this.mSwitchValueCount = this.mSwitchTexts.length;
        }
        this.mEvent[0] = i7;
        this.mEvent[1] = i8;
        this.mState = i9;
        this.mFonts = imageFontArr;
        this.mButtonTiles = new SpriteObject(iArr);
        CollisionBox collisionBox = this.mButtonTiles.getCollisionBox(0);
        this.mMiddleTileStart = collisionBox.getWidth() + collisionBox.getX();
        this.mLeftTileStart = collisionBox.getX();
        this.mButtonCollisionXOffset = collisionBox.getX();
        this.mButtonCollisionYOffset = collisionBox.getY();
        CollisionBox collisionBox2 = this.mButtonTiles.getCollisionBox(1);
        this.mMiddleTileWidth = collisionBox2.getX() - this.mMiddleTileStart;
        this.mRightTileWidth = collisionBox2.getWidth();
        for (int i11 = 0; i11 < this.mButtonTiles.getAnimationCount(); i11++) {
            this.mButtonTiles.setAnimation(i11, 0, false);
            CollisionBox collisionBox3 = this.mButtonTiles.getCollisionBox(2);
            this.mButtonTextPosition[i11][0] = collisionBox3.getX();
            this.mButtonTextPosition[i11][1] = collisionBox3.getY();
            this.mButtonTextPosition[i11][2] = ((this.mButtonTiles.getCollisionBox(1).getX() + this.mRightTileWidth) - this.mButtonTextPosition[i11][0]) - collisionBox3.getWidth();
        }
        this.mButtonTiles.setAnimation(this.mState, -2, false);
        setSize(i3, i4);
    }

    @Override // com.dchoc.toolkit.IButton
    public void destroy() {
        if (this.mButtonTiles != null) {
            this.mButtonTiles.freeResources();
            this.mButtonTiles = null;
        }
        if (this.mButtonIcon != null) {
            this.mButtonIcon.freeResources();
            this.mButtonIcon = null;
        }
        if (this.mSwitchGraphics != null) {
            this.mSwitchGraphics.freeResources();
            this.mSwitchGraphics = null;
        }
    }

    @Override // com.dchoc.toolkit.IButton
    public void doDraw(Graphics graphics) {
        if (this.mVisible) {
            int i = this.mButtonX + this.mMiddleTileStart;
            graphics.setClip(this.mButtonX - this.mButtonTiles.getPivotX(), 0, (i - this.mButtonX) + this.mButtonTiles.getPivotX(), Toolkit.getScreenHeight());
            this.mButtonTiles.draw(this.mButtonX, this.mButtonY);
            while (i < (this.mButtonX + this.mButtonWidth) - this.mRightTileWidth) {
                graphics.setClip(i, 0, Math.min(this.mMiddleTileWidth, ((this.mButtonX + this.mButtonWidth) - this.mRightTileWidth) - i), Toolkit.getScreenHeight());
                this.mButtonTiles.draw(i - this.mMiddleTileStart, this.mButtonY);
                if (this.mMiddleTileWidth < 1) {
                    this.mMiddleTileWidth = 1;
                }
                i += this.mMiddleTileWidth;
            }
            graphics.setClip((this.mButtonX + this.mButtonWidth) - this.mRightTileWidth, 0, Toolkit.getScreenWidth(), Toolkit.getScreenHeight());
            this.mButtonTiles.draw((((this.mButtonX + this.mButtonWidth) - this.mRightTileWidth) - this.mMiddleTileStart) - this.mMiddleTileWidth, this.mButtonY);
            graphics.setClip(0, 0, Toolkit.getScreenWidth(), Toolkit.getScreenHeight());
            int i2 = this.mButtonTextPosition[this.mState][0] + this.mButtonX;
            int i3 = 4;
            if ((this.mTextAlignment & 1) != 0) {
                i2 = (this.mButtonTextAreaWidth >> 1) + i2;
                i3 = 1;
            }
            int height = this.mButtonTextPosition[this.mState][1] + this.mButtonY + ((this.mButtonTextAreaHeight - this.mFonts[this.mState].getHeight()) >> 1);
            this.mFonts[this.mState].drawString(this.mLabel, i2, height, i3 | 16);
            if (this.mSwitchValueCount > 0) {
                if (this.mSwitchGraphics != null) {
                    this.mSwitchGraphics.draw(this.mButtonX + this.mButtonTextAreaWidth, height);
                } else {
                    this.mFonts[this.mState].drawString(this.mSwitchTexts[this.mSwitchState], i2 + this.mButtonTextAreaWidth, height, 24);
                }
            }
        }
    }

    @Override // com.dchoc.toolkit.IButton
    public int getHeight() {
        return this.mButtonHeight;
    }

    @Override // com.dchoc.toolkit.IButton
    public int getPivotX() {
        return 0;
    }

    @Override // com.dchoc.toolkit.IButton
    public int getPivotY() {
        return 0;
    }

    public int getSwitchValue() {
        return this.mSwitchState;
    }

    public boolean getVisible() {
        return this.mVisible;
    }

    @Override // com.dchoc.toolkit.IButton
    public int getWidth() {
        return this.mButtonWidth;
    }

    @Override // com.dchoc.toolkit.IButton
    public int getX() {
        return this.mButtonX;
    }

    @Override // com.dchoc.toolkit.IButton
    public int getY() {
        return this.mButtonY;
    }

    @Override // com.dchoc.toolkit.IButton
    public int[] logicUpdate(int i) {
        if (this.mNextState != -1) {
            this.mState = this.mNextState;
            if (this.mButtonTiles.getAnimationCount() > this.mNextState) {
                this.mButtonTiles.setAnimation(this.mNextState, -1, false);
                CollisionBox collisionBox = this.mButtonTiles.getCollisionBox(0);
                this.mMiddleTileStart = collisionBox.getX() + collisionBox.getWidth();
                CollisionBox collisionBox2 = this.mButtonTiles.getCollisionBox(1);
                this.mMiddleTileWidth = collisionBox2.getX() - this.mMiddleTileStart;
                this.mRightTileWidth = collisionBox2.getWidth();
            }
            this.mNextState = -1;
        }
        if (this.mState != 2) {
            this.mButtonTiles.logicUpdate(i);
            return null;
        }
        this.mState = 0;
        this.mButtonTiles.setAnimation(this.mState, -2, false);
        if (this.mSwitchValueCount > 0) {
            this.mSwitchState++;
            if (this.mSwitchState >= this.mSwitchValueCount) {
                this.mSwitchState = 0;
            }
        }
        return this.mEvent;
    }

    @Override // com.dchoc.toolkit.IButton
    public boolean pointerEventOccurred(int i, int i2, int i3) {
        if (!this.mVisible) {
            return false;
        }
        int i4 = this.mState == 1 ? 10 : 0;
        int i5 = this.mButtonX - i4;
        int i6 = this.mButtonY - i4;
        boolean z = i >= i5 && i <= i5 + (this.mButtonWidth + (i4 << 1)) && i2 >= i6 && i2 <= ((i4 << 1) + this.mButtonHeight) + i6;
        if (i3 == 1 && z) {
            this.mNextState = 2;
        } else if (i3 != 1 && z) {
            if (i3 == 0) {
            }
            if (this.mState != 1) {
                this.mNextState = 1;
            }
        } else if (this.mState != 0) {
            this.mNextState = 0;
        }
        return z;
    }

    @Override // com.dchoc.toolkit.IButton
    public void resetState() {
        this.mState = 0;
        this.mButtonTiles.setAnimation(this.mState, -2, false);
    }

    public void setAlignment(int i) {
        this.mAlignment = i;
        setPosition(this.mButtonX, this.mButtonY);
    }

    public void setFonts(ImageFont[] imageFontArr) {
        this.mFonts = imageFontArr;
        setSize(this.mButtonWidth, this.mButtonHeight);
    }

    public void setLabel(String str) {
        this.mLabel = str;
    }

    @Override // com.dchoc.toolkit.IButton
    public void setPosition(int i, int i2) {
        this.mButtonX = i;
        this.mButtonY = i2;
        if ((this.mAlignment & 32) != 0) {
            this.mButtonY -= this.mButtonHeight;
        } else if ((this.mAlignment & 66) != 0) {
            this.mButtonY -= this.mButtonHeight >> 1;
        }
        if ((this.mAlignment & 8) != 0) {
            this.mButtonX -= this.mButtonWidth;
        } else if ((this.mAlignment & 1) != 0) {
            this.mButtonX -= this.mButtonWidth >> 1;
        }
    }

    @Override // com.dchoc.toolkit.IButton
    public void setSize(int i, int i2) {
        int iMax;
        int iMax2;
        CollisionBox collisionBox = this.mButtonTiles.getCollisionBox(0);
        int height = collisionBox.getHeight();
        int width = collisionBox.getWidth() + this.mButtonTiles.getCollisionBox(1).getWidth();
        int i3 = this.mButtonTextPosition[0][0] + this.mButtonTextPosition[0][2];
        if (this.mSwitchGraphics != null) {
            iMax = 0;
            iMax2 = 0;
            for (int i4 = 0; i4 < this.mSwitchValueCount; i4++) {
                this.mSwitchGraphics.setAnimation(i4, -1, false);
                iMax = Math.max(iMax, this.mSwitchGraphics.getHeight());
                iMax2 = Math.max(iMax2, this.mSwitchGraphics.getWidth() + 30);
            }
        } else {
            iMax = 0;
            iMax2 = 0;
        }
        for (int i5 = 0; i5 < this.mFonts.length; i5++) {
            if (this.mSwitchGraphics == null) {
                int iMax3 = iMax2;
                for (int i6 = 0; i6 < this.mSwitchValueCount; i6++) {
                    iMax3 = Math.max(iMax3, this.mFonts[i5].stringWidth(this.mSwitchTexts[i6]) + 30);
                }
                iMax2 = iMax3;
            }
            width = Math.max(width, this.mFonts[i5].stringWidth(this.mLabel) + i3);
        }
        this.mButtonWidth = width + iMax2;
        this.mButtonHeight = height + iMax;
        if (i != -1) {
            this.mButtonWidth = Math.max(width, i);
        }
        if (i2 != -1) {
            this.mButtonHeight = Math.max(height, i2);
        }
        this.mButtonTextAreaWidth = (this.mButtonWidth - this.mButtonTextPosition[this.mState][0]) - this.mButtonTextPosition[this.mState][2];
        this.mButtonTextAreaHeight = this.mButtonTiles.getCollisionBox(2).getHeight();
        setPosition(this.mButtonX, this.mButtonY);
    }

    public void setSwitchValue(int i) {
        if (this.mSwitchGraphics != null && i >= 0 && i < this.mSwitchGraphics.getAnimationCount()) {
            this.mSwitchState = i;
        } else {
            if (this.mSwitchGraphics != null || this.mSwitchTexts == null || i < 0 || i >= this.mSwitchTexts.length) {
                return;
            }
            this.mSwitchState = i;
        }
    }

    public void setVisible(boolean z) {
        this.mVisible = z;
    }
}
