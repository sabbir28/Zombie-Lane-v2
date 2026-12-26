package com.dchoc.hud;

import com.dchoc.DCiDead;
import com.dchoc.idead.touch.TouchEvent;
import com.dchoc.imagefont.ImageFont;
import com.dchoc.opengl.OGL;
import com.dchoc.spriteobject.CollisionBox;
import com.dchoc.toolkit.Toolkit;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class HUDAutoTextField extends HUDObject {
    public static final int INITIALI_LINES_CAPACITY = 16;
    public static final float SEMI_TRANSPARENT = 0.2f;
    protected boolean mCenterHorizontally;
    protected boolean mCenterVertically;
    protected ImageFont mFont;
    protected byte mLanguageIndex;
    protected int mOffsetX;
    protected int mOffsetY;
    private ReplaceParameters mReplaceParameters;
    private float mScale;
    protected boolean mScaleToFit;
    protected boolean mSearchScale;
    protected boolean mSemiTransparent;
    private boolean mSplitUsingWidth;
    protected String[] mSplittedText;
    protected String mText;
    protected short mTextHeight;
    protected short mTextId;
    protected short mTextWidth;
    public static String LINE_CHANGE_SYMBOL = ImageFont.LINE_CHANGE_SYMBOL;
    private static Vector smLines = new Vector(16);

    public HUDAutoTextField(int i, int i2, int i3, int i4) {
        super((byte) 5);
        init(i, i2, i3, i4);
    }

    public HUDAutoTextField(CollisionBox collisionBox) {
        super((byte) 5);
        init(collisionBox.getX(), collisionBox.getY(), collisionBox.getWidth(), collisionBox.getHeight());
    }

    public HUDAutoTextField(CollisionBox collisionBox, int i, int i2, boolean z, boolean z2, HUDObject hUDObject) {
        super((byte) 5);
        init(collisionBox.getX(), collisionBox.getY(), collisionBox.getWidth(), collisionBox.getHeight());
        setText(i, i2);
        setCentered(z, z2);
        setParent(hUDObject);
    }

    /**
     * Splits {@code str} into lines stored in {@link #mSplittedText} and computes
     * {@link #mTextWidth} and {@link #mTextHeight}.
     *
     * Note: Fixed a JADX decompilation bug where {@code lineStart} and {@code currentPos}
     * were merged into a single index variable ({@code str.substring(i, i)}), which caused
     * every HUDAutoTextField (window titles, button labels, dialogs) to render empty text.
     */
    private void splitText(String str) {
        if (str == null || this.mFont == null) {
            return;
        }
        int length = str.length();
        this.mTextHeight = (short) 0;
        if (length == 0) {
            smLines.removeAllElements();
            smLines.addElement(str);
        } else {
            boolean keepSearchingScale = this.mSearchScale;
            this.mScale = 1.0f;
            do {
                smLines.removeAllElements();
                int lineStart = 0;
                int paragraphEnd = 0;
                this.mTextWidth = (short) 0;
                while (paragraphEnd < length && lineStart <= length) {
                    paragraphEnd = str.indexOf(LINE_CHANGE_SYMBOL, lineStart);
                    if (paragraphEnd == -1) {
                        paragraphEnd = length;
                    }
                    boolean reachedParagraphEnd = false;
                    while (!reachedParagraphEnd) {
                        int scannedWidth = 0;
                        int lastSpaceAfterIdx = -1;
                        int widthAtLastSpace = 0;
                        int maxLineWidth = (this.mSplitUsingWidth && this.mWidth > 0) ? this.mWidth : Integer.MAX_VALUE;
                        int currentPos = lineStart;

                        // Scan characters until we reach the explicit line break or exceed maxLineWidth.
                        while (scannedWidth <= maxLineWidth && currentPos < paragraphEnd) {
                            char ch = str.charAt(currentPos);
                            scannedWidth += (int) Math.floor(this.mFont.charWidth(ch) * this.mScale);
                            int nextPos = currentPos + 1;
                            if (ch == ' ') {
                                widthAtLastSpace = scannedWidth;
                                lastSpaceAfterIdx = nextPos;
                            }
                            currentPos = nextPos;
                        }

                        int lineEnd;
                        int finalLineWidth;
                        int nextLineStart;

                        if (currentPos == paragraphEnd && scannedWidth <= maxLineWidth) {
                            // Entire remaining paragraph fits on this line.
                            reachedParagraphEnd = true;
                            lineEnd = currentPos;
                            finalLineWidth = scannedWidth;
                            nextLineStart = (currentPos < length)
                                    ? currentPos + LINE_CHANGE_SYMBOL.length()
                                    : currentPos;
                        } else if (lastSpaceAfterIdx != -1) {
                            // Wrap cleanly at the last space before exceeding maxLineWidth.
                            lineEnd = lastSpaceAfterIdx - 1;
                            finalLineWidth = widthAtLastSpace;
                            nextLineStart = lastSpaceAfterIdx;
                        } else {
                            // Single token exceeds maxLineWidth: check if we can wrap after '.' or '/'.
                            int breakAfterDelimiter = -1;
                            int widthUpToDelimiter = scannedWidth;
                            for (int k = currentPos - 1; k > lineStart; k--) {
                                char ch = str.charAt(k);
                                if (ch == '.' || ch == '/') {
                                    breakAfterDelimiter = k + 1;
                                    break;
                                }
                                widthUpToDelimiter -= (int) Math.floor(this.mFont.charWidth(ch) * this.mScale);
                            }

                            if (breakAfterDelimiter != -1) {
                                lineEnd = breakAfterDelimiter;
                                finalLineWidth = widthUpToDelimiter;
                                nextLineStart = breakAfterDelimiter;
                            } else {
                                // Keep an unbreakable word intact on one line (scaleToFit/searchScale will shrink it)
                                // and advance to the next space or paragraph boundary.
                                finalLineWidth = scannedWidth;
                                while (currentPos < paragraphEnd && str.charAt(currentPos) != ' ') {
                                    finalLineWidth += (int) Math.floor(this.mFont.charWidth(str.charAt(currentPos)) * this.mScale);
                                    currentPos++;
                                }
                                lineEnd = currentPos;
                                if (currentPos >= paragraphEnd) {
                                    reachedParagraphEnd = true;
                                    nextLineStart = (currentPos < length)
                                            ? currentPos + LINE_CHANGE_SYMBOL.length()
                                            : currentPos;
                                } else {
                                    // Stopped at ' '; skip the space and continue wrapping remaining words.
                                    nextLineStart = currentPos + 1;
                                }
                            }
                        }

                        smLines.addElement(str.substring(lineStart, lineEnd));
                        this.mTextWidth = (short) Math.max((int) this.mTextWidth, finalLineWidth);

                        // Guarantee forward progress to prevent any infinite loop on malformed strings.
                        if (!reachedParagraphEnd && nextLineStart <= lineStart) {
                            nextLineStart = Math.min(paragraphEnd, lineStart + 1);
                            if (nextLineStart >= paragraphEnd) {
                                reachedParagraphEnd = true;
                            }
                        }
                        lineStart = nextLineStart;
                    }
                }
                this.mTextHeight = (short) (smLines.size() * this.mFont.getHeight() * this.mScale);
                if (keepSearchingScale) {
                    if (this.mTextHeight <= this.mHeight || this.mScale - 0.2f < 0.2f) {
                        keepSearchingScale = false;
                    } else {
                        this.mScale -= 0.2f;
                    }
                }
            } while (keepSearchingScale);
        }
        this.mSplittedText = new String[smLines.size()];
        for (int idx = 0; idx < smLines.size(); idx++) {
            this.mSplittedText[idx] = (String) smLines.elementAt(idx);
        }
    }

    protected void applyText(String str, int i, ImageFont imageFont, boolean z) {
        if (this.mFont == imageFont && this.mText == str) {
            return;
        }
        this.mText = str;
        this.mTextId = (short) i;
        this.mFont = imageFont;
        this.mReplaceParameters = z ? this.mReplaceParameters : null;
        constructText(false);
    }

    @Override // com.dchoc.hud.HUDObject
    public void callback(int i) {
    }

    protected void constructText(boolean z) {
        this.mLanguageIndex = (byte) Toolkit.getSelectedLanguageIndex();
        if (z && this.mTextId != -1) {
            if (this.mReplaceParameters != null) {
                this.mText = this.mReplaceParameters.constructText(this.mTextId);
            } else {
                this.mText = Toolkit.getText(this.mTextId);
            }
        }
        splitText(this.mText);
    }

    @Override // com.dchoc.hud.HUDObject
    public void draw() {
        float f;
        boolean z;
        int i;
        if (isVisible()) {
            if (this.mSemiTransparent) {
                OGL.pushParameters();
                OGL.setAlpha(0.2f);
            }
            int x = getX() + this.mOffsetX;
            int y = getY() + this.mOffsetY;
            if (this.mText != null && this.mFont != null) {
                if (this.mScaleToFit) {
                    float fMin;
                    if (this.mSearchScale) {
                        fMin = this.mScale;
                    } else if (this.mTextWidth > 0 && this.mTextHeight > 0) {
                        fMin = Math.min(((float) this.mWidth) / ((float) this.mTextWidth), ((float) this.mHeight) / ((float) this.mTextHeight));
                    } else {
                        fMin = 1.0f;
                    }
                    if (fMin > 0.0f && fMin < 1.0f) {
                        OGL.pushParameters();
                        OGL.setScale(fMin, fMin);
                        z = true;
                        f = fMin;
                    } else {
                        f = fMin;
                        z = false;
                    }
                } else {
                    f = 1.0f;
                    z = false;
                }
                for (int i2 = 0; i2 < this.mSplittedText.length; i2++) {
                    int iFloor = i2 * ((int) Math.floor(this.mFont.getHeight() * f));
                    int i3 = 20;
                    if (this.mCenterHorizontally) {
                        i3 = 17;
                        i = (this.mWidth >> 1) + 0;
                    } else {
                        i = 0;
                    }
                    this.mFont.drawString(this.mSplittedText[i2], i + x, (this.mCenterVertically ? z ? ((int) Math.floor((this.mHeight - (this.mTextHeight * f)) * 0.5f)) + iFloor : ((this.mHeight - this.mTextHeight) >> 1) + iFloor : z ? (int) Math.floor(iFloor * f) : iFloor) + y, i3, z);
                }
                if (z) {
                    OGL.popParameters();
                }
            }
            if (this.mSemiTransparent) {
                OGL.popParameters();
            }
            if (HUD.DEBUG) {
                OGL.setColorRGB(255);
                OGL.drawRect(x, y, this.mWidth, this.mHeight);
            }
        }
    }

    public ImageFont getFont() {
        return this.mFont;
    }

    public int getOffsetX() {
        return this.mOffsetX;
    }

    public int getOffsetY() {
        return this.mOffsetY;
    }

    public String[] getSplittedText() {
        return this.mSplittedText;
    }

    public String getText() {
        return this.mText;
    }

    public int getTextHeight() {
        return this.mTextHeight;
    }

    public int getTextWidth() {
        return this.mTextWidth;
    }

    protected void init(int i, int i2, int i3, int i4) {
        setPosition(i, i2);
        setSize(i3, i4);
        this.mText = null;
        this.mTextId = (short) -1;
        this.mLanguageIndex = (byte) Toolkit.getSelectedLanguageIndex();
        this.mReplaceParameters = null;
        this.mSplitUsingWidth = false;
        this.mCenterHorizontally = false;
        this.mCenterVertically = false;
        this.mSemiTransparent = false;
        this.mScaleToFit = false;
        this.mSearchScale = false;
        this.mScale = 1.0f;
    }

    @Override // com.dchoc.hud.HUDObject
    public void logicUpdate(int i) {
        if (this.mTextId == -1 || this.mLanguageIndex == Toolkit.getSelectedLanguageIndex()) {
            return;
        }
        constructText(true);
    }

    @Override // com.dchoc.hud.HUDObject
    public void pointerEvent(TouchEvent touchEvent) {
    }

    public void resizeToFit() {
        setSize(this.mTextWidth, this.mTextHeight);
    }

    public void searchScale(boolean z) {
        this.mSearchScale = z;
    }

    public void setCentered(boolean z, boolean z2) {
        this.mCenterHorizontally = z;
        this.mCenterVertically = z2;
    }

    public void setFont(int i) {
        if (this.mTextId != -1) {
            setText(this.mTextId, i);
        } else {
            setText(this.mText, i);
        }
    }

    public void setOffsetX(int i) {
        this.mOffsetX = i;
    }

    public void setOffsetY(int i) {
        this.mOffsetY = i;
    }

    public void setScaleToFit(boolean z) {
        this.mScaleToFit = z;
    }

    public void setSemitransparent(boolean z) {
        this.mSemiTransparent = z;
    }

    public void setSplitUsingWidth(boolean z) {
        this.mSplitUsingWidth = z;
    }

    public void setText(int i, int i2) {
        setText(i, DCiDead.getFont(i2));
    }

    public void setText(int i, int i2, String str, int i3) {
        if (this.mReplaceParameters == null) {
            this.mReplaceParameters = new ReplaceParameters();
        }
        this.mReplaceParameters.init(str, i3);
        applyText(this.mReplaceParameters.constructText(i), i, DCiDead.getFont(i2), true);
    }

    public void setText(int i, int i2, String str, int i3, String str2, int i4) {
        if (this.mReplaceParameters == null) {
            this.mReplaceParameters = new ReplaceParameters();
        }
        this.mReplaceParameters.init(str, i3, str2, i4);
        applyText(this.mReplaceParameters.constructText(i), i, DCiDead.getFont(i2), true);
    }

    public void setText(int i, int i2, String str, int i3, String str2, int i4, String str3, int i5) {
        if (this.mReplaceParameters == null) {
            this.mReplaceParameters = new ReplaceParameters();
        }
        this.mReplaceParameters.init(str, i3, str2, i4, str3, i5);
        applyText(this.mReplaceParameters.constructText(i), i, DCiDead.getFont(i2), true);
    }

    public void setText(int i, ImageFont imageFont) {
        applyText(Toolkit.getText(i), i, imageFont, false);
    }

    public void setText(String str, int i) {
        setText(str, DCiDead.getFont(i));
    }

    public void setText(String str, int i, ImageFont imageFont) {
        applyText(str, i, imageFont, false);
    }

    public void setText(String str, ImageFont imageFont) {
        applyText(str, -1, imageFont, false);
    }
}
