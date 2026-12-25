package com.dchoc.hud;

import com.dchoc.DCiDead;
import com.dchoc.idead.touch.TouchEvent;
import com.dchoc.imagefont.ImageFont;
import com.dchoc.opengl.OGL;
import com.dchoc.spriteobject.CollisionBox;
import com.dchoc.toolkit.Toolkit;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class HUDTextField extends HUDObject {
    public static final float INITIAL_SCALE = 1.0f;
    public static final float SEMI_TRANSPARENT = 0.2f;
    private CollisionBox boundingBox;
    private boolean mCenterScale;
    private String mCurrentText;
    private String[] mExtraText;
    private ImageFont mFont;
    private boolean mIsCenteredHorizontally;
    private boolean mIsCenteredVertically;
    private int mMaxHeight;
    private int mMaxWidth;
    private float mScaleFactor;
    private boolean mScaleToFit;
    private boolean mSemiTransparent;
    private String[] mText;
    public static String LINE_CHANGE_SYMBOL = ImageFont.LINE_CHANGE_SYMBOL;
    private static Vector smLines = new Vector();

    public HUDTextField(int i, int i2, int i3, int i4, int i5, boolean z) {
        super((byte) 5);
        this.mFont = DCiDead.getFont(i);
        this.mMaxWidth = i4;
        this.mMaxHeight = i5;
        this.mScaleToFit = z;
        this.mScaleFactor = 1.0f;
        this.mIsCenteredHorizontally = false;
        this.mIsCenteredVertically = false;
        setPosition(i2, i3);
        setVisible(true);
    }

    public HUDTextField(int i, int i2, int i3, boolean z) {
        super((byte) 5);
        this.mFont = DCiDead.getFont(i);
        this.mMaxWidth = i2;
        this.mMaxHeight = i3;
        this.mScaleToFit = z;
        this.mScaleFactor = 1.0f;
        this.mIsCenteredHorizontally = false;
        this.mIsCenteredVertically = false;
        setVisible(true);
    }

    public HUDTextField(int i, CollisionBox collisionBox, boolean z) {
        super((byte) 5);
        this.mFont = DCiDead.getFont(i);
        this.mMaxWidth = collisionBox.getWidth();
        this.mMaxHeight = collisionBox.getHeight();
        this.mScaleToFit = z;
        this.mScaleFactor = 1.0f;
        this.mIsCenteredHorizontally = false;
        this.mIsCenteredVertically = false;
        this.boundingBox = collisionBox;
        this.mExtraText = null;
        setVisible(true);
        setPosition(collisionBox.getX(), collisionBox.getY());
    }

    private void setLines(String str) {
        boolean z;
        int i = 0;
        int iIndexOf = 0;
        int i2 = 0;
        int length = str.length();
        if (str.length() == 0) {
            smLines.addElement(str);
        }
        while (iIndexOf < length) {
            iIndexOf = str.indexOf(LINE_CHANGE_SYMBOL, i);
            if (iIndexOf == -1) {
                iIndexOf = length;
            }
            boolean z2 = false;
            int i3 = i2;
            while (!z2) {
                int i4 = -1;
                int i5 = this.mMaxWidth;
                if (i5 == 0) {
                    i5 = Integer.MAX_VALUE;
                }
                int i6 = 0;
                int i7 = i;
                while (i6 <= i5 && i7 < iIndexOf) {
                    char cCharAt = str.charAt(i7);
                    int iCharWidth = this.mFont.charWidth(cCharAt) + i6;
                    i7++;
                    if (cCharAt == ' ') {
                        i4 = i7;
                    }
                    i6 = iCharWidth;
                }
                if (i7 == iIndexOf && i6 <= i5) {
                    z = true;
                } else if (i4 != -1) {
                    i7 = i4 - 1;
                    z = z2;
                } else {
                    int i8 = i7 - 1;
                    i7 = i8;
                    boolean z3 = false;
                    for (int i9 = i8; i9 > i && !z3; i9--) {
                        char cCharAt2 = str.charAt(i9);
                        if (cCharAt2 == '.' || cCharAt2 == '/') {
                            i7 = i9 + 1;
                            z3 = true;
                        }
                    }
                    z = z2;
                }
                smLines.addElement(str.substring(i, i7));
                int i10 = i3 + 1;
                if (z && i7 < length) {
                    i7 += 2;
                } else if (i4 != -1) {
                    i7++;
                }
                if (i6 > this.mWidth) {
                    this.mWidth = i6;
                }
                i3 = i10;
                i = i7;
                z2 = z;
            }
            i2 = i3;
        }
    }

    private void splitString(String str) {
        boolean z;
        this.mWidth = 0;
        this.mHeight = 0;
        this.mText = null;
        if (str == null) {
            if (this.mExtraText == null) {
                return;
            }
            int i = 0;
            while (true) {
                if (i >= this.mExtraText.length) {
                    z = true;
                    break;
                } else {
                    if (this.mExtraText[i] != null) {
                        z = false;
                        break;
                    }
                    i++;
                }
            }
            if (z) {
                return;
            }
        }
        smLines.removeAllElements();
        if (this.mExtraText != null) {
            for (int i2 = 0; i2 < this.mExtraText.length; i2++) {
                if (this.mExtraText[i2] != null) {
                    setLines(this.mExtraText[i2]);
                }
            }
        }
        if (str != null) {
            setLines(str);
        }
        this.mHeight = smLines.size() * this.mFont.getHeight();
        this.mText = new String[smLines.size()];
        for (int i3 = 0; i3 < this.mText.length; i3++) {
            this.mText[i3] = (String) smLines.elementAt(i3);
        }
    }

    public void addExtraText(String[] strArr) {
        this.mExtraText = strArr;
    }

    @Override // com.dchoc.hud.HUDObject
    public void callback(int i) {
    }

    @Override // com.dchoc.hud.HUDObject
    public void draw() {
        int y;
        int i;
        if (this.mText == null || !this.mIsVisible) {
            return;
        }
        if (this.mCenterScale && this.mScaleFactor == 0.0f) {
            return;
        }
        if (this.mParent != null) {
            int x = this.mParent.getX();
            y = this.mParent.getY();
            i = x;
        } else {
            y = 0;
            i = 0;
        }
        if (this.mSemiTransparent) {
            OGL.pushParameters();
            OGL.getParameters().setAlpha(0.2f);
        }
        if (this.mCenterScale) {
            OGL.pushParameters();
            OGL.setScale(this.mScaleFactor, this.mScaleFactor);
            int width = getWidth();
            int height = getHeight();
            int i2 = (int) ((width * this.mScaleFactor) / 1.0f);
            int i3 = (int) ((height * this.mScaleFactor) / 1.0f);
            int i4 = i + this.mPosX;
            int i5 = ((this.mPosY + y) + (height >> 1)) - (i3 >> 1);
            int height2 = (int) ((this.mFont.getHeight() * this.mScaleFactor) / 1.0f);
            int height3 = this.mIsCenteredVertically ? (this.boundingBox.getHeight() - (this.mText.length * this.mFont.getHeight())) / 2 : 0;
            int i6 = 0;
            while (true) {
                int i7 = i6;
                if (i7 >= this.mText.length) {
                    break;
                }
                if (!this.mIsCenteredHorizontally) {
                    this.mFont.drawString(this.mText[i7], i4 - (i2 >> 1), y + height3 + i5 + (i7 * height2), 20, this.mScaleFactor);
                } else if (this.boundingBox != null) {
                    this.mFont.drawString(this.mText[i7], ((this.boundingBox.getWidth() - this.mFont.stringWidth(this.mText[i7])) / 2) + i4, y + height3 + i5 + (i7 * height2), 17, this.mScaleFactor);
                } else {
                    this.mFont.drawString(this.mText[i7], i4, (i7 * height2) + y + height3 + i5, 17, this.mScaleFactor);
                }
                i6 = i7 + 1;
            }
            OGL.popParameters();
        } else {
            int height4 = this.mIsCenteredVertically ? this.boundingBox != null ? (this.boundingBox.getHeight() - (this.mText.length * this.mFont.getHeight())) / 2 : (-(this.mMaxHeight - (this.mText.length * this.mFont.getHeight()))) / 2 : 0;
            for (int i8 = 0; i8 < this.mText.length; i8++) {
                if (!this.mIsCenteredHorizontally) {
                    this.mFont.drawString(this.mText[i8], this.mPosX + i, y + height4 + this.mPosY + (this.mFont.getHeight() * i8), 20);
                } else if (this.boundingBox != null) {
                    this.mFont.drawString(this.mText[i8], this.mPosX + i + ((this.boundingBox.getWidth() - this.mFont.stringWidth(this.mText[i8])) / 2), y + height4 + this.mPosY + (this.mFont.getHeight() * i8), 20);
                } else {
                    this.mFont.drawString(this.mText[i8], this.mPosX + i, y + height4 + this.mPosY + (this.mFont.getHeight() * i8), 17);
                }
            }
        }
        if (this.mSemiTransparent) {
            OGL.popParameters();
        }
        drawDebug();
    }

    public void enableCenterScale(boolean z) {
        this.mCenterScale = z;
    }

    public String getCurrentText() {
        return this.mCurrentText;
    }

    public ImageFont getFont() {
        return this.mFont;
    }

    public int getMaxLineWidth() {
        int iStringWidth = 0;
        int i = 0;
        while (true) {
            int i2 = iStringWidth;
            if (i >= smLines.size()) {
                return i2;
            }
            iStringWidth = this.mFont.stringWidth((String) smLines.elementAt(i));
            if (i2 >= iStringWidth) {
                iStringWidth = i2;
            }
            i++;
        }
    }

    public String[] getText() {
        return this.mText;
    }

    @Override // com.dchoc.hud.HUDObject
    public void logicUpdate(int i) {
    }

    @Override // com.dchoc.hud.HUDObject
    public void pointerEvent(TouchEvent touchEvent) {
    }

    public void setCentered(boolean z) {
        this.mIsCenteredHorizontally = z;
    }

    public void setCentered(boolean z, boolean z2) {
        this.mIsCenteredHorizontally = z;
        this.mIsCenteredVertically = z2;
    }

    public void setMaxWidth(int i) {
        this.mMaxWidth = i;
    }

    public void setScaleFactor(float f) {
        this.mScaleFactor = f;
    }

    public void setSemitransparent(boolean z) {
        this.mSemiTransparent = z;
    }

    public void setText(int i) {
        setText(Toolkit.getText(i));
    }

    public void setText(String str) {
        boolean z = (this.mCurrentText == str && this.mExtraText == null) ? false : true;
        this.mCurrentText = str;
        if (z) {
            splitString(str);
        }
        this.mScaleFactor = 1.0f;
    }
}
