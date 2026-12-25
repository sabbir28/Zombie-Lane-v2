package com.dchoc.imagefont;

import com.dchoc.opengl.OGL;
import com.dchoc.opengl.OGLRegion;
import com.dchoc.spriteobject.SpriteObject;
import com.dchoc.toolkit.IByteArray;
import java.io.IOException;
import javax.microedition.lcdui.Graphics;

/* JADX INFO: loaded from: classes.dex */
public class ImageFont {
    public static final int BORDER_DISABLED = -1;
    private static final int CHARACTER_NOT_FOUND = -1;
    public static final String LINE_CHANGE_SYMBOL = "\\n";
    private byte[] mCharacterAscents;
    private byte[] mCharacterHeights;
    private int mCharacterSpacing;
    private byte[] mCharacterWidths;
    private int[] mCharacterXs;
    private int[] mCharacterYs;
    private SpriteObject mFontAnimation;
    private int mFontAscent;
    private int mFontDescent;
    private OGLRegion mFontTexture;
    private int[] mHashTableEntries;

    public ImageFont(int i, IByteArray iByteArray) throws IOException {
        int i2 = 1;
        this.mFontAnimation = new SpriteObject(i, true, 0);
        OGLRegion[] oGLRegionArr = new OGLRegion[1];
        this.mFontAnimation.getCurrentAnimationData().getFrame(0).getTextures(oGLRegionArr);
        this.mFontTexture = oGLRegionArr[0];
        int i3 = iByteArray.readShort();
        this.mCharacterSpacing = (int) (iByteArray.readByte() * 1.0f);
        this.mFontAscent = (int) (iByteArray.readByte() * 1.0f);
        this.mFontDescent = (int) (iByteArray.readByte() * 1.0f);
        while (i2 < i3) {
            i2 <<= 1;
        }
        hashTableCreate(i2);
        this.mCharacterXs = new int[i3];
        this.mCharacterYs = new int[i3];
        this.mCharacterWidths = new byte[i3];
        this.mCharacterHeights = new byte[i3];
        this.mCharacterAscents = new byte[i3];
        int regionX = this.mFontTexture.getRegionX();
        int regionY = this.mFontTexture.getRegionY();
        while (i3 > 0) {
            int unsignedByte = iByteArray.readUnsignedByte();
            char c = (char) ((iByteArray.readByte() << 8) | iByteArray.readUnsignedByte());
            int i4 = i3;
            while (true) {
                int i5 = unsignedByte - 1;
                if (unsignedByte > 0) {
                    int i6 = i4 - 1;
                    this.mCharacterXs[i6] = (int) ((iByteArray.readInt() * 1.0f) + regionX);
                    this.mCharacterYs[i6] = (int) ((iByteArray.readInt() * 1.0f) + regionY);
                    this.mCharacterWidths[i6] = (byte) (iByteArray.readByte() * 1.0f);
                    this.mCharacterHeights[i6] = (byte) (iByteArray.readByte() * 1.0f);
                    this.mCharacterAscents[i6] = (byte) (iByteArray.readByte() * 1.0f);
                    hashTablePut(c, i6);
                    c = (char) (c + 1);
                    i4 = i6;
                    unsignedByte = i5;
                }
            }
            i3 = i4;
        }
    }

    private int getCharIndex(char c) {
        int iHashTableGet = hashTableGet(c);
        return iHashTableGet == -1 ? hashTableGet(' ') : iHashTableGet;
    }

    private void hashTableCreate(int i) {
        this.mHashTableEntries = new int[i];
    }

    private int hashTableGet(char c) {
        int length = this.mHashTableEntries.length - 1;
        int i = c;
        for (int i2 = length; i2 >= 0; i2--) {
            int i3 = this.mHashTableEntries[i & length];
            if ((i3 >>> 16) == c) {
                return 65535 & i3;
            }
            if (i3 == 0) {
                break;
            }
            i++;
        }
        return -1;
    }

    private void hashTablePut(char c, int i) {
        int length = this.mHashTableEntries.length - 1;
        int i2 = c;
        for (int i3 = length; i3 >= 0; i3--) {
            int i4 = i2 & length;
            if (this.mHashTableEntries[i4] == 0) {
                this.mHashTableEntries[i4] = (c << 16) | i;
                return;
            }
            i2 = i4 + 1;
        }
    }

    public int charWidth(char c) {
        return this.mCharacterWidths[getCharIndex(c)] + this.mCharacterSpacing;
    }

    public void drawChar(char c, int i, int i2, int i3) {
        if (c == ' ') {
            return;
        }
        if ((i3 & 1) != 0) {
            i -= charWidth(c) >> 1;
        } else if ((i3 & 8) != 0) {
            i -= charWidth(c);
        }
        if ((i3 & 16) != 0) {
            i2 += this.mFontAscent;
        } else if ((i3 & 32) != 0) {
            i2 -= this.mFontDescent;
        }
        if ((i3 & 2) == 0) {
            int charIndex = getCharIndex(c);
            byte b = this.mCharacterWidths[charIndex];
            byte b2 = this.mCharacterAscents[charIndex];
            this.mFontTexture.setRegion(this.mCharacterXs[charIndex], this.mCharacterYs[charIndex], b, this.mCharacterHeights[charIndex], false);
            OGL.drawTexture(this.mFontTexture, i, i2 - b2, 0, 20);
        }
    }

    public void drawChar(Graphics graphics, char c, int i, int i2, int i3) {
        drawChar(c, i, i2, i3);
    }

    public void drawMultiline(String str, int i, int i2, int i3) {
        int length = str.length();
        int length2 = 0;
        int i4 = i2;
        while (length2 < length) {
            int iIndexOf = str.indexOf(LINE_CHANGE_SYMBOL, length2);
            drawSubstring(str, length2, iIndexOf != -1 ? iIndexOf : length, i, i4, i3);
            i4 += this.mFontAscent + this.mFontDescent;
            length2 = iIndexOf != -1 ? LINE_CHANGE_SYMBOL.length() + iIndexOf : length;
        }
    }

    public void drawString(String str, int i, int i2, int i3) {
        drawString(str, i, i2, i3, false);
    }

    public void drawString(String str, int i, int i2, int i3, float f) {
        OGL.pushParameters();
        OGL.setScale(f, f);
        OGL.setPivot(i - (i * f), i2 - (i2 * f));
        drawString(str, i, i2, i3);
        OGL.popParameters();
    }

    public void drawString(String str, int i, int i2, int i3, boolean z) {
        float fStringWidth = 0.0f;
        float scaleY = 0.0f;
        if ((i3 & 1) != 0) {
            fStringWidth = 0.0f - (stringWidth(str) >> 1);
        } else if ((i3 & 8) != 0) {
            fStringWidth = 0.0f - stringWidth(str);
        }
        if ((i3 & 16) != 0) {
            scaleY = 0.0f + this.mFontAscent;
        } else if ((i3 & 32) != 0) {
            scaleY = 0.0f - this.mFontDescent;
        }
        if ((i3 & 2) != 0) {
            return;
        }
        if (z) {
            fStringWidth *= OGL.getScaleX();
            scaleY *= OGL.getScaleY();
        }
        OGL.pushParameters();
        OGL.setPivot(fStringWidth + i, scaleY + i2);
        int length = str.length();
        int i4 = 0;
        float f = 0.0f;
        while (i4 < length) {
            char cCharAt = str.charAt(i4);
            int charIndex = getCharIndex(cCharAt);
            byte b = this.mCharacterWidths[charIndex];
            if (cCharAt != ' ' && cCharAt != 160) {
                float f2 = this.mCharacterAscents[charIndex];
                this.mFontTexture.setRegion(this.mCharacterXs[charIndex], this.mCharacterYs[charIndex], b, this.mCharacterHeights[charIndex], false);
                OGL.drawTexture(this.mFontTexture, f, 0.0f - f2, 0, 20);
            }
            i4++;
            f += this.mCharacterSpacing + b;
        }
        OGL.popParameters();
    }

    public void drawString(Graphics graphics, String str, int i, int i2, int i3) {
        drawString(str, i, i2, i3);
    }

    public void drawSubstring(String str, int i, int i2, int i3, int i4, int i5) {
        int iSubstringWidth;
        if ((i5 & 1) != 0) {
            iSubstringWidth = i3 - (substringWidth(str, i, i2) >> 1);
        } else {
            iSubstringWidth = (i5 & 8) != 0 ? i3 - substringWidth(str, i, i2) : i3;
        }
        if ((i5 & 16) != 0) {
            i4 += this.mFontAscent;
        } else if ((i5 & 32) != 0) {
            i4 -= this.mFontDescent;
        }
        if ((i5 & 2) != 0) {
            return;
        }
        int i6 = iSubstringWidth;
        while (i < i2) {
            char cCharAt = str.charAt(i);
            int charIndex = getCharIndex(cCharAt);
            byte b = this.mCharacterWidths[charIndex];
            if (cCharAt != ' ' && cCharAt != 160) {
                byte b2 = this.mCharacterAscents[charIndex];
                this.mFontTexture.setRegion(this.mCharacterXs[charIndex], this.mCharacterYs[charIndex], b, this.mCharacterHeights[charIndex], false);
                OGL.drawTexture(this.mFontTexture, i6, i4 - b2, 0, 20);
            }
            i++;
            i6 = this.mCharacterSpacing + b + i6;
        }
    }

    public void freeResources() {
        if (this.mFontAnimation != null) {
            this.mFontAnimation.freeResources();
        }
    }

    public int getBaselinePosition() {
        return this.mFontAscent;
    }

    public int getEmptyStringWidth() {
        return 0;
    }

    public final int getHeight() {
        return this.mFontAscent + this.mFontDescent;
    }

    public boolean isCharacterSupported(char c) {
        return hashTableGet(c) != -1;
    }

    public final int stringWidth(String str) {
        int i = 0;
        int length = str.length();
        while (true) {
            length--;
            if (length < 0) {
                break;
            }
            i += this.mCharacterWidths[getCharIndex(str.charAt(length))] + this.mCharacterSpacing;
        }
        return this.mCharacterSpacing < 0 ? i - this.mCharacterSpacing : i;
    }

    public final int substringWidth(String str, int i, int i2) {
        int i3 = 0;
        while (i < i2) {
            i3 += this.mCharacterWidths[getCharIndex(str.charAt(i))] + this.mCharacterSpacing;
            i++;
        }
        return this.mCharacterSpacing < 0 ? i3 - this.mCharacterSpacing : i3;
    }
}
