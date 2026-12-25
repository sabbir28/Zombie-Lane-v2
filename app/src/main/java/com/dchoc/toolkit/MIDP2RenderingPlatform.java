package com.dchoc.toolkit;

import android.support.v4.view.GravityCompat;
import android.support.v4.view.MotionEventCompat;
import android.support.v4.view.ViewCompat;
import com.nokia.mid.ui.DirectGraphics;
import java.util.Vector;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/* JADX INFO: loaded from: classes.dex */
public class MIDP2RenderingPlatform implements IRenderingPlatform {
    private static final int BEZIER_POINT_PER_PIXELS = 8;
    private static final int BEZIER_STEP_FP = 15;
    private static final int BILINEAR_ACCURACY = 8;
    private static final int BUFFER_BLUR_CHANNEL = 4;
    private static final int BUFFER_BLUR_RESULT = 3;
    private static final int BUFFER_COLOR = 1;
    private static final int BUFFER_COUNT = 5;
    private static final int BUFFER_EXTRA = 120;
    private static final int BUFFER_MODIFIED = 2;
    private static final int BUFFER_ORIGINAL = 0;
    private static final int PARAM_ANGLE = 2;
    private static final int PARAM_BLUR_HEIGHT = 11;
    private static final int PARAM_BLUR_WIDTH = 10;
    private static final int PARAM_COLOR_MODIFICATION = 0;
    private static final int PARAM_COUNT = 13;
    private static final int PARAM_DO_GET_RGB = 5;
    private static final int PARAM_FILTERS = 1;
    private static final int PARAM_PIVOT_X = 7;
    private static final int PARAM_PIVOT_Y = 8;
    private static final int PARAM_PRIMITIVE_COLOR = 12;
    private static final int PARAM_RENDER_MODE = 9;
    private static final int PARAM_SCALE_HEIGHT = 4;
    private static final int PARAM_SCALE_WIDTH = 3;
    private static final int PARAM_TRANSFORMATION = 6;
    private static final int TEMP_BUFFER_BG = 2;
    private static final int TEMP_BUFFER_GENERIC = 0;
    private static final int TEMP_BUFFER_GENERIC_2 = 1;
    private static final int TEMP_BUFFER_LINE = 3;
    private static final int TRANSPARENT_COLOR = -65281;
    private static int[] smBezierPolygon;
    private static int[] smColorKey;
    private static int[] smEdgeDeltaX;
    private static int[] smEdgeEndY;
    private static int[] smEdgeLastX;
    private static int[] smEdgeStartX;
    private static int[] smEdgeStartY;
    private static int[] smEllipseX;
    private static int[] smPolygonEdge;
    private static int[] smStopPoint;
    private static int[][] smTempBuffer = new int[4][];
    private static Graphics smTempColorKeyGraphics;
    private static Image smTempColorKeyImage;
    private static IRenderingPlatform sm_renderingPlatform;
    private int[] mEffectParam = new int[13];
    private Vector mEffectStack;
    private int mFrameHeight;
    private int mFrameWidth;
    private Graphics mGraphicsContext;
    private Vector mGraphicsStack;
    private int[] mPolygonX;
    private int[] mPolygonY;
    private DChocImage mRenderTarget;
    private Vector mRenderTargetStack;
    private int mRotatedHeight;
    private int mRotatedMinX;
    private int mRotatedMinY;
    private int mRotatedWidth;
    private int[] mRotatedX;
    private int[] mRotatedY;
    private Vector mUsableEffectStorage;

    public MIDP2RenderingPlatform() {
        disableAllEffects();
    }

    private void allocateBuffer(int i, int i2, boolean z, int[][] iArr) {
        if (iArr[i] == null || i2 > iArr[i].length) {
            if (z) {
                i2 = (i2 * 120) / 100;
            }
            iArr[i] = new int[i2];
        }
    }

    private int bezierPoint(int i, int i2, int i3, int i4, int i5) {
        int i6 = 32768 - i5;
        int i7 = (i6 * i6) >> 15;
        int i8 = (i5 * i5) >> 15;
        return (((((i6 * (i8 * 3)) >> 15) * i3) + ((((i7 * (i5 * 3)) >> 15) * i2) + (((i7 * i6) >> 15) * i))) + (((i8 * i5) >> 15) * i4)) >> 15;
    }

    private int bilinearFilter(int[] iArr, int i, int i2, int i3, int i4) {
        int i5;
        int i6;
        int i7;
        int i8;
        int i9 = i >> 8;
        int i10 = i2 >> 8;
        int i11 = (i10 * i3) + i9;
        if (i9 != -1 && i10 != -1) {
            i6 = iArr[i11];
            i5 = i9 < i3 + (-1) ? iArr[i11 + 1] : i6 & 16777215;
            int i12 = 16777215 & i5;
            int i13 = 16777215 & i6;
            if (i10 < i4 - 1) {
                int i14 = i11 + i3;
                if (i9 < i3 - 1) {
                    i12 = iArr[i14 + 1];
                }
                int i15 = iArr[i14];
                i7 = i12;
                i8 = i15;
            } else {
                i7 = i12;
                i8 = i13;
            }
        } else if (i9 == -1) {
            int i16 = i11 + 1;
            if (i10 == -1) {
                i7 = iArr[i16 + i3];
                i8 = 16777215 & i7;
                i5 = i8;
                i6 = i8;
            } else {
                int i17 = iArr[i16];
                int i18 = 16777215 & i17;
                int i19 = i10 < i4 + (-1) ? iArr[i16 + i3] : i18;
                i5 = i17;
                i6 = i18;
                i7 = i19;
                i8 = 16777215 & i19;
            }
        } else {
            int i20 = i11 + i3;
            int i21 = iArr[i20];
            int i22 = 16777215 & i21;
            int i23 = i9 < i3 + (-1) ? iArr[i20 + 1] : i22;
            i5 = 16777215 & i23;
            i6 = i22;
            i7 = i23;
            i8 = i21;
        }
        int i24 = i2 & 255;
        int i25 = i & 255;
        int i26 = i6 >>> 24;
        int i27 = i26 + ((((i8 >>> 24) - i26) * i24) >> 8);
        int i28 = i5 >>> 24;
        int i29 = (i27 + ((((i28 + ((((i7 >>> 24) - i28) * i24) >> 8)) - i27) * i25) >> 8)) << 24;
        int i30 = 16711935 & i6;
        int i31 = (i30 + ((((16711935 & i8) - i30) * i24) >> 8)) & 16711935;
        int i32 = 16711935 & i5;
        int i33 = i29 | ((i31 + (((((i32 + ((((16711935 & i7) - i32) * i24) >> 8)) & 16711935) - i31) * i25) >> 8)) & 16711935);
        int i34 = i6 & MotionEventCompat.ACTION_POINTER_INDEX_MASK;
        int i35 = ((((i8 & MotionEventCompat.ACTION_POINTER_INDEX_MASK) - i34) * i24) >> 8) + i34;
        int i36 = i5 & MotionEventCompat.ACTION_POINTER_INDEX_MASK;
        return ((i35 + ((((((((i7 & MotionEventCompat.ACTION_POINTER_INDEX_MASK) - i36) * i24) >> 8) + i36) - i35) * i25) >> 8)) & MotionEventCompat.ACTION_POINTER_INDEX_MASK) | i33;
    }

    private void calculateRotatedFrameSize(int i, int i2, int i3) {
        int iSin = MathUtils.sin(i);
        int iCos = MathUtils.cos(i);
        int i4 = this.mFrameWidth;
        int i5 = this.mFrameHeight;
        int i6 = ((-i4) * i2) >> 10;
        int i7 = (((i4 << 1) * i2) >> 10) + i6;
        int i8 = ((-i5) * i3) >> 10;
        int i9 = (((i5 << 1) * i3) >> 10) + i8;
        this.mRotatedX[0] = (i6 * iCos) - (i8 * iSin);
        this.mRotatedY[0] = (i8 * iCos) + (i6 * iSin);
        this.mRotatedX[1] = (i7 * iCos) - (i8 * iSin);
        this.mRotatedY[1] = (i8 * iCos) + (i7 * iSin);
        this.mRotatedX[2] = (i7 * iCos) - (i9 * iSin);
        this.mRotatedY[2] = (i7 * iSin) + (i9 * iCos);
        this.mRotatedX[3] = (i6 * iCos) - (i9 * iSin);
        this.mRotatedY[3] = (iSin * i6) + (iCos * i9);
        int i10 = Integer.MIN_VALUE;
        int i11 = Integer.MIN_VALUE;
        int i12 = 4;
        int i13 = Integer.MAX_VALUE;
        int i14 = Integer.MAX_VALUE;
        while (true) {
            i12--;
            if (i12 < 0) {
                break;
            }
            if (this.mRotatedX[i12] > i11) {
                i11 = this.mRotatedX[i12];
            }
            if (this.mRotatedX[i12] < i13) {
                i13 = this.mRotatedX[i12];
            }
            if (this.mRotatedY[i12] > i10) {
                i10 = this.mRotatedY[i12];
            }
            if (this.mRotatedY[i12] < i14) {
                i14 = this.mRotatedY[i12];
            }
        }
        int i15 = i13 >> 16;
        int i16 = i14 >> 16;
        int i17 = (i10 >> 16) + 1;
        this.mRotatedWidth = ((i11 >> 16) + 1) - i15;
        if (this.mRotatedWidth == 0) {
            this.mRotatedWidth = 1;
        }
        this.mRotatedHeight = i17 - i16;
        if (this.mRotatedHeight == 0) {
            this.mRotatedHeight = 1;
        }
        this.mRotatedMinX = i15;
        this.mRotatedMinY = i16;
    }

    private void createPixelBuffer(DChocImage dChocImage, int i) {
        int i2 = this.mFrameWidth * this.mFrameHeight;
        int[][] buffer = dChocImage.getBuffer();
        allocateBuffer(0, i2, false, buffer);
        dChocImage.getRGB(buffer[0], 0, this.mFrameWidth, 0, 0, this.mFrameWidth, this.mFrameHeight);
        if (dChocImage.isMutable()) {
            fixTransparentPixels(buffer[0], this.mFrameWidth, this.mFrameHeight);
        }
        transformBuffer(buffer[0], this.mFrameWidth, this.mFrameHeight, i);
    }

    private int[] doBlur(int[] iArr, int i, int i2, int i3, int i4, int[][] iArr2) {
        int i5;
        if (i3 < 1) {
            i3 = 1;
        }
        if (i4 < 1) {
            i4 = 1;
        }
        int i6 = i * i2;
        allocateBuffer(3, i6, true, iArr2);
        allocateBuffer(4, i6, true, iArr2);
        int[] iArr3 = iArr2[3];
        int[] iArr4 = iArr2[4];
        int i7 = 65536 / (((i3 << 1) + 1) * ((i4 << 1) + 1));
        while (true) {
            i6--;
            if (i6 < 0) {
                break;
            }
            iArr3[i6] = 0;
        }
        for (int i8 = 0; i8 <= 24; i8 += 8) {
            doBlurPreComputation(iArr, i, i2, iArr4, i8);
            int i9 = 0;
            int i10 = 0;
            while (i10 < i2) {
                int i11 = i10 - i4;
                int i12 = i11 < 0 ? 0 : i11;
                int i13 = i10 + i4;
                if (i13 >= i2) {
                    i13 = i2 - 1;
                }
                int i14 = i12 * i;
                int i15 = i13 * i;
                int i16 = 0;
                while (true) {
                    int i17 = i16;
                    i5 = i9;
                    if (i17 < i) {
                        int i18 = i17 - i3;
                        int i19 = i18 < 0 ? 0 : i18;
                        int i20 = i17 + i3;
                        if (i20 >= i) {
                            i20 = i - 1;
                        }
                        int i21 = ((iArr4[i20 + i15] + iArr4[i19 + i14]) - iArr4[i19 + i15]) - iArr4[i20 + i14];
                        i9 = i5 + 1;
                        iArr3[i5] = (((i21 * i7) >> 16) << i8) | iArr3[i5];
                        i16 = i17 + 1;
                    }
                }
                i10++;
                i9 = i5;
            }
        }
        return iArr3;
    }

    private void doBlurPreComputation(int[] iArr, int i, int i2, int[] iArr2, int i3) {
        iArr2[0] = (iArr[0] >>> i3) & 255;
        int i4 = (1 + i) - 1;
        int i5 = 1;
        while (i5 < i4) {
            iArr2[i5] = ((iArr[i5] >>> i3) & 255) + iArr2[i5 - 1];
            i5++;
        }
        while (true) {
            int i6 = i5;
            i2--;
            if (i2 < 1) {
                return;
            }
            i5 = i6 + 1;
            iArr2[i6] = ((iArr[i5] >>> i3) & 255) + iArr2[i5 - i];
            int i7 = (i5 + i) - 1;
            while (i5 < i7) {
                iArr2[i5] = ((((iArr[i5] >>> i3) & 255) + iArr2[i5 - 1]) - iArr2[(i5 - i) - 1]) + iArr2[i5 - i];
                i5++;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:53:0x0127 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:55:0x012c  */
    /* JADX WARN: Code duplicated, block: B:70:0x0184  */
    /* JADX WARN: Code duplicated, block: B:71:0x0187  */
    /* JADX WARN: Code duplicated, block: B:77:0x0129 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x012d A[SYNTHETIC] */
    private void doRotation(int i, int i2, int i3, int[][] iArr) {
        int i4;
        int i5;
        int i6;
        int i7;
        if (this.mRotatedY == null) {
            this.mRotatedX = new int[4];
            this.mRotatedY = new int[4];
        }
        int[] pixelBuffer = getPixelBuffer(iArr);
        int i8 = this.mFrameWidth;
        int i9 = this.mFrameHeight;
        calculateRotatedFrameSize(i, i2, i3);
        allocateBuffer(2, this.mRotatedWidth * this.mRotatedHeight, true, iArr);
        int[] iArr2 = iArr[2];
        int i10 = this.mRotatedWidth;
        int iSin = MathUtils.sin(-i);
        int iCos = MathUtils.cos(-i);
        int i11 = (iSin << 10) / i2;
        int i12 = (iSin << 10) / i3;
        int i13 = (iCos << 10) / i2;
        int i14 = (iCos << 10) / i3;
        int i15 = ((this.mRotatedMinX * i13) - (this.mRotatedMinY * i11)) + (i8 << 14);
        int i16 = (this.mRotatedMinY * i14) + (this.mRotatedMinX * i12) + (i9 << 14);
        boolean zIsFilterEnabled = isFilterEnabled(1);
        int i17 = zIsFilterEnabled ? -32768 : 0;
        int i18 = 0;
        int i19 = this.mRotatedHeight;
        while (true) {
            int i20 = i19 - 1;
            if (i20 < 0) {
                return;
            }
            int i21 = i15 - i11;
            int i22 = i16 + i14;
            int i23 = 0;
            int i24 = 0;
            int i25 = 0;
            while (true) {
                if (i25 >= 2) {
                    i4 = i24;
                    break;
                }
                int i26 = 0;
                int i27 = 0;
                if (i25 == 1) {
                    i5 = i9;
                    i6 = i12;
                    i7 = i16;
                } else {
                    i5 = i8;
                    i6 = i13;
                    i7 = i15;
                }
                int i28 = i5 << 15;
                if (i7 < i17) {
                    if (i6 > 0) {
                        i26 = (-(i7 - i17)) / i6;
                        if ((i26 * i6) + i7 < i17) {
                            i26++;
                        }
                    } else {
                        i26 = i10;
                    }
                } else if (i7 >= i28) {
                    if (i6 < 0) {
                        i26 = (i7 - i28) / (-i6);
                        if ((i26 * i6) + i7 >= i28) {
                            i26++;
                        }
                    } else {
                        i26 = i10;
                    }
                }
                int i29 = i7 + ((i10 * i6) - i6);
                if (i29 < i17) {
                    if (i6 < 0) {
                        i27 = (i29 - i17) / i6;
                        if (i29 - (i27 * i6) < i17) {
                            i27++;
                        }
                    } else {
                        i27 = i10;
                    }
                } else if (i29 >= i28) {
                    if (i6 > 0) {
                        i27 = (i29 - i28) / i6;
                        if (i29 - (i6 * i27) >= i28) {
                            i27++;
                        }
                    } else {
                        i27 = i10;
                    }
                }
                if (i27 <= i24) {
                    if (i26 > i23) {
                        i26 = i23;
                    } else if (i26 >= i10) {
                        i4 = i24;
                        i23 = i10;
                        break;
                    }
                    i25++;
                    i23 = i26;
                } else {
                    if (i27 >= i10) {
                        i4 = i10;
                        break;
                    }
                    i24 = i27;
                    if (i26 > i23) {
                        i26 = i23;
                    } else if (i26 >= i10) {
                        i4 = i24;
                        i23 = i10;
                        break;
                    }
                    i25++;
                    i23 = i26;
                }
            }
            if (i23 + i4 >= i10) {
                i23 = 0;
                i4 = i10;
            } else if (i23 != 0) {
                i15 += i23 * i13;
                i16 += i23 * i12;
            }
            int i30 = i18 + i10;
            int i31 = i23 + i18;
            int i32 = i30 - i4;
            int i33 = i18;
            while (i33 < i31) {
                iArr2[i33] = 0;
                i33++;
            }
            if (zIsFilterEnabled) {
                int i34 = i16;
                int i35 = i15;
                int i36 = i33;
                while (i36 < i32) {
                    iArr2[i36] = bilinearFilter(pixelBuffer, i35 >> 7, i34 >> 7, i8, i9);
                    i34 += i12;
                    i35 += i13;
                    i36++;
                }
                i33 = i36;
            } else {
                while (i33 < i32) {
                    iArr2[i33] = pixelBuffer[(i15 >> 15) + ((i16 >> 15) * i8)];
                    i15 += i13;
                    i16 += i12;
                    i33++;
                }
            }
            while (i33 < i30) {
                iArr2[i33] = 0;
                i33++;
            }
            i18 = i33;
            i16 = i22;
            i15 = i21;
            i19 = i20;
        }
    }

    private static void drawAlphaHLine(int[] iArr, int i, int i2, int i3, boolean z) {
        int i4;
        int i5 = 65535;
        int i6 = i3 & 16777215;
        if (i2 == 1) {
            iArr[i] = iArr[i] | Integer.MIN_VALUE | i6;
            return;
        }
        int i7 = 65535 / (i2 + 1);
        if (z) {
            i5 = 0;
            i4 = i7;
        } else {
            i4 = -i7;
        }
        int i8 = i5 + i4;
        int i9 = i2 + i;
        while (i < i9) {
            iArr[i] = iArr[i] | ((i8 >> 8) << 24) | i6;
            i8 += i4;
            i++;
        }
    }

    private void drawBuffer(int[] iArr, int i, int i2, int i3, int i4) {
        int clipX;
        int clipX2;
        int clipY;
        int clipY2;
        int i5;
        int i6;
        if (i3 <= 0 || i4 <= 0 || (clipX2 = (clipX = getClipX()) + getClipWidth()) <= 0 || (clipY2 = (clipY = getClipY()) + getClipHeight()) <= 0) {
            return;
        }
        if (clipY < 0) {
            clipY = 0;
        }
        if (clipX < 0) {
            clipX = 0;
        }
        if (i >= clipX2 || i2 >= clipY2 || i + i3 <= clipX || i2 + i4 <= clipY) {
            return;
        }
        int i7 = i + i3 > clipX2 ? i3 - ((i + i3) - clipX2) : i3;
        if (i < clipX) {
            i7 += i - clipX;
            i5 = 0 - (i - clipX);
        } else {
            i5 = 0;
            clipX = i;
        }
        int i8 = i2 + i4 > clipY2 ? i4 - ((i2 + i4) - clipY2) : i4;
        if (i2 < clipY) {
            i8 += i2 - clipY;
            i6 = 0 - (i2 - clipY);
        } else {
            i6 = 0;
            clipY = i2;
        }
        int renderMode = getRenderMode();
        if (renderMode == 0) {
            this.mGraphicsContext.drawRGB(iArr, (i6 * i3) + i5, i3, clipX, clipY, i7, i8, true);
            return;
        }
        if (this.mRenderTarget != null) {
            allocateBuffer(2, i3 * i4, true, smTempBuffer);
            int[] iArr2 = smTempBuffer[2];
            this.mRenderTarget.getRGB(iArr2, (i6 * i3) + i5, i3, clipX, clipY, i7, i8);
            if (renderMode != 1) {
                int i9 = i3 * i4;
                while (true) {
                    int i10 = i9 - 1;
                    if (i10 < 0) {
                        break;
                    }
                    int i11 = iArr2[i10];
                    int i12 = iArr[i10];
                    int i13 = i12 >>> 24;
                    int i14 = ((16711935 & i12) * i13) >> 8;
                    int i15 = (16711680 & i11) - (16711680 & i14);
                    int i16 = i15 < 0 ? 0 : i15;
                    int i17 = (65280 & i11) - ((((i12 & MotionEventCompat.ACTION_POINTER_INDEX_MASK) * i13) >> 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK);
                    int i18 = i17 < 0 ? 0 : i17;
                    int i19 = (i11 & 255) - (i14 & 255);
                    if (i19 < 0) {
                        i19 = 0;
                    }
                    iArr2[i10] = i19 | i18 | i16;
                    i9 = i10;
                }
            } else {
                int i20 = i3 * i4;
                while (true) {
                    int i21 = i20 - 1;
                    if (i21 < 0) {
                        break;
                    }
                    int i22 = iArr2[i21];
                    int i23 = iArr[i21];
                    int i24 = i23 >>> 24;
                    int i25 = ((16711935 & i23) * i24) >> 8;
                    int i26 = (16711680 & i22) + (16711680 & i25);
                    int i27 = i26 > 16711680 ? 16711680 : i26;
                    int i28 = (65280 & i22) + ((((i23 & MotionEventCompat.ACTION_POINTER_INDEX_MASK) * i24) >> 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK);
                    int i29 = i28 > 65280 ? 65280 : i28;
                    int i30 = (i22 & 255) + (i25 & 255);
                    if (i30 > 255) {
                        i30 = 255;
                    }
                    iArr2[i21] = i30 | i29 | i27;
                    i20 = i21;
                }
            }
            this.mGraphicsContext.drawRGB(iArr2, (i6 * i3) + i5, i3, clipX, clipY, i7, i8, false);
        }
    }

    private void drawImageWithoutEffects(DChocImage dChocImage, int i, int i2, int i3) {
        int regionHeight;
        int regionWidth;
        Image image = dChocImage.getImage();
        int pivotX = i + getPivotX();
        int pivotY = i2 + getPivotY();
        boolean zIsRegioned = dChocImage.isRegioned();
        if (i3 != 0) {
            int i4 = (i3 & 1) != 0 ? 2 : 0;
            if ((i3 & 2) != 0) {
                i4 |= 1;
            }
            if ((i3 & 4) != 0) {
                i4 |= 5;
            } else if ((i3 & 8) != 0) {
                i4 |= 3;
            } else if ((i3 & 16) != 0) {
                i4 |= 6;
            }
            if (zIsRegioned) {
                this.mGraphicsContext.drawRegion(image, dChocImage.getRegionX(), dChocImage.getRegionY(), dChocImage.getRegionWidth(), dChocImage.getRegionHeight(), i4, pivotX, pivotY, 20);
                return;
            } else {
                this.mGraphicsContext.drawRegion(image, 0, 0, dChocImage.getWidth(), dChocImage.getHeight(), i4, pivotX, pivotY, 20);
                return;
            }
        }
        int clipX = 0;
        int clipY = 0;
        int clipWidth = 0;
        int clipHeight = 0;
        if (zIsRegioned) {
            clipX = this.mGraphicsContext.getClipX();
            clipY = this.mGraphicsContext.getClipY();
            clipWidth = this.mGraphicsContext.getClipWidth();
            clipHeight = this.mGraphicsContext.getClipHeight();
            if ((i3 & 4) == 0 && (i3 & 16) == 0) {
                regionHeight = dChocImage.getRegionWidth();
                regionWidth = dChocImage.getRegionHeight();
            } else {
                regionHeight = dChocImage.getRegionHeight();
                regionWidth = dChocImage.getRegionWidth();
            }
            if (pivotX + regionHeight <= clipX || pivotY + regionWidth <= clipY || pivotX >= clipX + clipWidth || pivotY >= clipY + clipHeight) {
                return;
            } else {
                this.mGraphicsContext.clipRect(pivotX, pivotY, regionHeight, regionWidth);
            }
        }
        if (i3 == 0) {
            if (zIsRegioned) {
                pivotX -= dChocImage.getRegionX();
                pivotY -= dChocImage.getRegionY();
            }
            this.mGraphicsContext.drawImage(image, pivotX, pivotY, 20);
        }
        if (zIsRegioned) {
            this.mGraphicsContext.setClip(clipX, clipY, clipWidth, clipHeight);
        }
    }

    private void fixTransparentPixels(int[] iArr, int i, int i2) {
        int colorKey = getColorKey();
        int i3 = i * i2;
        while (true) {
            i3--;
            if (i3 < 0) {
                return;
            }
            if (iArr[i3] == colorKey) {
                iArr[i3] = 0;
            }
        }
    }

    private int getColorKey() {
        if (smColorKey == null) {
            setColorKey(TRANSPARENT_COLOR);
        }
        return smColorKey[0];
    }

    private int getColorModification(int[] iArr) {
        return iArr[0];
    }

    private DirectGraphics getDirectGraphics() {
        return null;
    }

    private int[] getPixelBuffer(int[][] iArr) {
        return this.mEffectParam[0] != -8355712 ? iArr[1] : iArr[0];
    }

    private int getRange(int i, int i2) {
        int iAbs = Math.abs(i2);
        int iAbs2 = Math.abs(i);
        return iAbs2 > iAbs ? ((iAbs * 106) >> 8) + iAbs2 : iAbs + ((iAbs2 * 106) >> 8);
    }

    public static IRenderingPlatform getRenderingPlatform() {
        if (sm_renderingPlatform == null) {
            sm_renderingPlatform = new MIDP2RenderingPlatform();
        }
        return sm_renderingPlatform;
    }

    private int getRotation(int[] iArr) {
        return iArr[2];
    }

    private int getScaleHeight(int[] iArr) {
        return iArr[4];
    }

    private int getScaleWidth(int[] iArr) {
        return iArr[3];
    }

    private boolean isAnyEffectEnabled() {
        return (getColorModification() == -8355712 && getScaleWidth() == 1024 && getScaleHeight() == 1024 && getRotation() == 0 && getRenderMode() == 0 && getBlurWidth() <= 1 && getBlurHeight() <= 1) ? false : true;
    }

    private boolean renderPrimitiveWithAPI() {
        return getColorModification() == -8355712 && !isFilterEnabled(2) && getRenderMode() == 0 && getBlurWidth() <= 1 && getBlurHeight() <= 1;
    }

    private void transformBuffer(int[] iArr, int i, int i2, int i3) {
        int i4 = 0;
        if (i3 == 0) {
            return;
        }
        if ((i3 & 3) == 3) {
            int i5 = i * i2;
            int i6 = i5 >> 1;
            int i7 = 0;
            for (int i8 = i5 - 1; i8 >= i6; i8--) {
                int i9 = iArr[i8];
                iArr[i8] = iArr[i7];
                iArr[i7] = i9;
                i7++;
            }
        } else if ((i3 & 1) != 0) {
            int i10 = i >> 1;
            int i11 = i2;
            int i12 = 0;
            while (true) {
                int i13 = i11 - 1;
                if (i13 < 0) {
                    break;
                }
                int i14 = (i12 + i) - 1;
                int i15 = i12 + i10;
                while (i12 < i15) {
                    int i16 = iArr[i12];
                    iArr[i12] = iArr[i14];
                    iArr[i14] = i16;
                    i14--;
                    i12++;
                }
                i12 += i - i10;
                i11 = i13;
            }
        } else if ((i3 & 2) != 0) {
            int i17 = (i2 - 1) * i;
            int i18 = (i2 >> 1) * i;
            int i19 = i;
            while (true) {
                i19--;
                if (i19 < 0) {
                    break;
                }
                int i20 = i17 + i19;
                int i21 = i19 + i18;
                int i22 = i19;
                while (i22 < i21) {
                    int i23 = iArr[i22];
                    iArr[i22] = iArr[i20];
                    iArr[i20] = i23;
                    i22 += i;
                    i20 -= i;
                }
            }
        }
        if ((i3 & 8) != 0) {
            int i24 = i * i2;
            int i25 = i24 >> 1;
            int i26 = 0;
            for (int i27 = i24 - 1; i27 >= i25; i27--) {
                int i28 = iArr[i27];
                iArr[i27] = iArr[i26];
                iArr[i26] = i28;
                i26++;
            }
            return;
        }
        if ((i3 & 4) == 0 && (i3 & 16) == 0) {
            return;
        }
        allocateBuffer(0, i * i2, true, smTempBuffer);
        int[] iArr2 = smTempBuffer[0];
        int i29 = i * i2;
        while (true) {
            i29--;
            if (i29 < 0) {
                break;
            } else {
                iArr2[i29] = iArr[i29];
            }
        }
        if ((i3 & 4) != 0) {
            int i30 = 0;
            int i31 = 0;
            while (i30 < i) {
                int i32 = i31;
                int i33 = ((i2 - 1) * i) + i30;
                int i34 = i2;
                while (true) {
                    i34--;
                    if (i34 >= 0) {
                        iArr[i32] = iArr2[i33];
                        i33 -= i;
                        i32++;
                    }
                }
                i30++;
                i31 = i32;
            }
            return;
        }
        int i35 = i;
        while (true) {
            i35--;
            if (i35 < 0) {
                return;
            }
            int i36 = i35;
            int i37 = i4;
            int i38 = i2;
            while (true) {
                i38--;
                if (i38 >= 0) {
                    iArr[i37] = iArr2[i36];
                    i36 += i;
                    i37++;
                }
            }
            i4 = i37;
        }
    }

    private void updateBufferARGB(int i, DChocImage dChocImage) {
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        if (i == -8355712) {
            return;
        }
        int[][] buffer = dChocImage.getBuffer();
        int[] iArr = buffer[0];
        allocateBuffer(1, this.mFrameWidth * this.mFrameHeight, false, buffer);
        int[] iArr2 = buffer[1];
        int i8 = i & ViewCompat.MEASURED_STATE_MASK;
        int i9 = ((16711680 & i) - GravityCompat.RELATIVE_LAYOUT_DIRECTION) << 1;
        int i10 = i9 == 16646144 ? 16711680 : i9;
        int i11 = ((65280 & i) - 32768) << 1;
        int i12 = i11 == 65024 ? 65280 : i11;
        int i13 = ((i & 255) - 128) << 1;
        if (i13 == 254) {
            i13 = 255;
        }
        if (dChocImage.isMutable()) {
            if (i10 == 0 && i12 == 0 && i13 == 0) {
                int i14 = this.mFrameWidth * this.mFrameHeight;
                while (true) {
                    i14--;
                    if (i14 < 0) {
                        return;
                    }
                    int i15 = iArr[i14];
                    if (((-16777216) & i15) == 0) {
                        iArr2[i14] = 0;
                    } else {
                        iArr2[i14] = (i15 & 16777215) | i8;
                    }
                }
            } else {
                int i16 = this.mFrameWidth * this.mFrameHeight;
                while (true) {
                    i16--;
                    if (i16 < 0) {
                        return;
                    }
                    int i17 = iArr[i16];
                    if (((-16777216) & i17) == 0) {
                        iArr2[i16] = 0;
                    } else {
                        int i18 = (16711680 & i17) + i10;
                        if (i18 > 16711680) {
                            i6 = 16711680;
                        } else {
                            i6 = i18 < 0 ? 0 : i18;
                        }
                        int i19 = (65280 & i17) + i12;
                        if (i19 > 65280) {
                            i7 = 65280;
                        } else {
                            i7 = i19 < 0 ? 0 : i19;
                        }
                        int i20 = (i17 & 255) + i13;
                        if (i20 > 255) {
                            i20 = 255;
                        } else if (i20 < 0) {
                            i20 = 0;
                        }
                        iArr2[i16] = i20 | i7 | i6 | i8;
                    }
                }
            }
        } else if (i8 == 255) {
            int i21 = this.mFrameWidth * this.mFrameHeight;
            while (true) {
                int i22 = i21 - 1;
                if (i22 < 0) {
                    return;
                }
                int i23 = iArr[i22];
                int i24 = (16711680 & i23) + i10;
                if (i24 > 16711680) {
                    i4 = 16711680;
                } else {
                    i4 = i24 < 0 ? 0 : i24;
                }
                int i25 = (65280 & i23) + i12;
                if (i25 > 65280) {
                    i5 = 65280;
                } else {
                    i5 = i25 < 0 ? 0 : i25;
                }
                int i26 = (i23 & 255) + i13;
                if (i26 > 255) {
                    i26 = 255;
                } else if (i26 < 0) {
                    i26 = 0;
                }
                iArr2[i22] = i26 | i5 | i4 | (i23 & ViewCompat.MEASURED_STATE_MASK);
                i21 = i22;
            }
        } else {
            int i27 = i8 >>> 8;
            if (i10 == 0 && i12 == 0 && i13 == 0) {
                int i28 = this.mFrameWidth * this.mFrameHeight;
                while (true) {
                    i28--;
                    if (i28 < 0) {
                        return;
                    }
                    int i29 = iArr[i28];
                    iArr2[i28] = (i29 & 16777215) | (((i29 >>> 24) * i27) & ViewCompat.MEASURED_STATE_MASK);
                }
            } else {
                int i30 = this.mFrameWidth * this.mFrameHeight;
                while (true) {
                    int i31 = i30 - 1;
                    if (i31 < 0) {
                        return;
                    }
                    int i32 = iArr[i31];
                    int i33 = (16711680 & i32) + i10;
                    if (i33 > 16711680) {
                        i2 = 16711680;
                    } else {
                        i2 = i33 < 0 ? 0 : i33;
                    }
                    int i34 = (65280 & i32) + i12;
                    if (i34 > 65280) {
                        i3 = 65280;
                    } else {
                        i3 = i34 < 0 ? 0 : i34;
                    }
                    int i35 = (i32 & 255) + i13;
                    if (i35 > 255) {
                        i35 = 255;
                    } else if (i35 < 0) {
                        i35 = 0;
                    }
                    iArr2[i31] = i35 | i3 | i2 | (((i32 >>> 24) * i27) & ViewCompat.MEASURED_STATE_MASK);
                    i30 = i31;
                }
            }
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void clipRect(int i, int i2, int i3, int i4) {
        int clipX = getClipX();
        int clipY = getClipY();
        int clipWidth = getClipWidth();
        int clipHeight = getClipHeight();
        if (i + i3 <= clipX || i2 + i4 <= clipY || i >= clipX + clipWidth || i2 >= clipY + clipHeight) {
            this.mGraphicsContext.setClip(clipX, clipY, 0, 0);
            return;
        }
        int i5 = i + i3;
        if (i5 > clipX + clipWidth) {
            i5 = clipX + clipWidth;
        }
        if (i < clipX) {
            i = clipX;
        }
        int i6 = i2 + i4;
        if (i6 > clipY + clipHeight) {
            i6 = clipY + clipHeight;
        }
        if (i2 < clipY) {
            i2 = clipY;
        }
        this.mGraphicsContext.setClip(i, i2, i5 - i, i6 - i2);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void disableAllEffects() {
        setColorModification(-8355712);
        setRotation(0);
        setScale(1024, 1024);
        setRenderMode(0);
        setBlur(0, 0);
        setFilters(0);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void drawImage(DChocImage dChocImage, int i, int i2, int i3, int i4) {
        int width;
        int i5;
        int i6;
        int i7;
        int[] iArrDoBlur;
        if ((i4 & 1) != 0) {
            width = i - (dChocImage.getWidth() >> 1);
        } else {
            width = (i4 & 8) != 0 ? i - dChocImage.getWidth() : i;
        }
        if ((i4 & 2) != 0) {
            i2 -= dChocImage.getHeight() >> 1;
        } else if ((i4 & 32) != 0) {
            i2 -= dChocImage.getHeight();
        }
        if (!isAnyEffectEnabled()) {
            drawImageWithoutEffects(dChocImage, width, i2, i3);
            return;
        }
        boolean z = true;
        int[] effectParams = dChocImage.getEffectParams();
        if (effectParams != null) {
            boolean z2 = false;
            int i8 = 13;
            while (true) {
                i8--;
                if (i8 >= 0) {
                    if (i8 != 12 && effectParams[i8] != this.mEffectParam[i8]) {
                        z2 = true;
                        break;
                    }
                } else {
                    break;
                }
            }
            if (!z2) {
                z = false;
            }
        }
        int[][] buffer = dChocImage.getBuffer();
        if (buffer == null) {
            buffer = new int[5][];
            dChocImage.setBuffer(buffer);
        }
        this.mFrameWidth = dChocImage.getWidth();
        this.mFrameHeight = dChocImage.getHeight();
        if (effectParams == null || effectParams[5] != 0 || i3 != effectParams[6]) {
            createPixelBuffer(dChocImage, i3);
            z = true;
        }
        if ((i3 & 4) != 0 || (i3 & 16) != 0) {
            int i9 = this.mFrameWidth;
            this.mFrameWidth = this.mFrameHeight;
            this.mFrameHeight = i9;
        }
        int i10 = this.mFrameWidth;
        int scaleWidth = getScaleWidth();
        int scaleHeight = getScaleHeight();
        int i11 = (i10 * scaleWidth) >> 10;
        if (i11 >= 1) {
            int i12 = this.mFrameHeight;
            int i13 = (i12 * scaleHeight) >> 10;
            if (i13 >= 1) {
                int rotation = getRotation();
                int colorModification = getColorModification();
                if (z || effectParams == null || colorModification != getColorModification(effectParams)) {
                    updateBufferARGB(colorModification, dChocImage);
                    z = true;
                }
                int[] pixelBuffer = getPixelBuffer(buffer);
                boolean z3 = (effectParams != null && rotation == getRotation(effectParams) && scaleWidth == getScaleWidth(effectParams) && scaleHeight == getScaleHeight(effectParams)) ? z : true;
                if (rotation != 0) {
                    if (z3) {
                        doRotation(rotation, scaleWidth, scaleHeight, buffer);
                    } else {
                        calculateRotatedFrameSize(rotation, scaleWidth, scaleHeight);
                    }
                    int iSin = MathUtils.sin(rotation);
                    int iCos = MathUtils.cos(rotation);
                    int i14 = ((((-width) << 1) - this.mFrameWidth) * scaleWidth) >> 10;
                    int i15 = ((((-i2) << 1) - this.mFrameHeight) * scaleHeight) >> 10;
                    i6 = this.mRotatedWidth;
                    i5 = this.mRotatedHeight;
                    int i16 = -((((i14 * iCos) - (i15 * iSin)) + (i6 << 15)) >> 16);
                    i2 = -((((iSin * i14) + (iCos * i15)) + (i5 << 15)) >> 16);
                    pixelBuffer = buffer[2];
                    i7 = i16;
                } else if (scaleWidth == 1024 && scaleHeight == 1024) {
                    i5 = i12;
                    i6 = i10;
                    i7 = width;
                } else {
                    allocateBuffer(2, i11 * i13, true, buffer);
                    int[] iArr = buffer[2];
                    if (z3) {
                        int i17 = (i10 << 10) / i11;
                        int i18 = (i12 << 10) / i13;
                        int i19 = 0;
                        if (!isFilterEnabled(1)) {
                            int i20 = 0;
                            int i21 = i13;
                            while (true) {
                                int i22 = i21 - 1;
                                if (i22 < 0) {
                                    break;
                                }
                                int i23 = i19;
                                int i24 = ((i20 >> 10) * i10) << 10;
                                int i25 = i11;
                                while (true) {
                                    i25--;
                                    if (i25 >= 0) {
                                        int i26 = i23 + 1;
                                        iArr[i23] = pixelBuffer[i24 >> 10];
                                        i24 += i17;
                                        if (i25 > 8) {
                                            int i27 = i26 + 1;
                                            iArr[i26] = pixelBuffer[i24 >> 10];
                                            int i28 = i24 + i17;
                                            int i29 = i27 + 1;
                                            iArr[i27] = pixelBuffer[i28 >> 10];
                                            int i30 = i28 + i17;
                                            int i31 = i29 + 1;
                                            iArr[i29] = pixelBuffer[i30 >> 10];
                                            int i32 = i30 + i17;
                                            int i33 = i31 + 1;
                                            iArr[i31] = pixelBuffer[i32 >> 10];
                                            int i34 = i32 + i17;
                                            int i35 = i33 + 1;
                                            iArr[i33] = pixelBuffer[i34 >> 10];
                                            int i36 = i34 + i17;
                                            int i37 = i35 + 1;
                                            iArr[i35] = pixelBuffer[i36 >> 10];
                                            int i38 = i36 + i17;
                                            int i39 = i37 + 1;
                                            iArr[i37] = pixelBuffer[i38 >> 10];
                                            int i40 = i38 + i17;
                                            i23 = i39 + 1;
                                            iArr[i39] = pixelBuffer[i40 >> 10];
                                            i24 = i40 + i17;
                                            i25 -= 8;
                                        } else {
                                            i23 = i26;
                                        }
                                    }
                                }
                                i19 = i23;
                                i20 += i18;
                                i21 = i22;
                            }
                        } else {
                            int i41 = 0;
                            int i42 = i13;
                            while (true) {
                                int i43 = i42 - 1;
                                if (i43 < 0) {
                                    break;
                                }
                                int i44 = ((i41 >> 10) * i10) << 10;
                                int i45 = i41 >> 2;
                                int i46 = 0;
                                int i47 = i19;
                                int i48 = i11;
                                while (true) {
                                    int i49 = i48 - 1;
                                    if (i49 >= 0) {
                                        iArr[i47] = bilinearFilter(pixelBuffer, i46 >> 2, i45, i10, i12);
                                        i46 += i17;
                                        i47++;
                                        i48 = i49;
                                    }
                                }
                                i19 = i47;
                                i41 += i18;
                                i42 = i43;
                            }
                        }
                    }
                    i2 = (i2 * scaleHeight) >> 10;
                    pixelBuffer = iArr;
                    i5 = i13;
                    i6 = i11;
                    i7 = (width * scaleWidth) >> 10;
                }
                if (getBlurWidth() > 1 || getBlurHeight() > 1) {
                    iArrDoBlur = z3 ? doBlur(pixelBuffer, i6, i5, getBlurWidth(), getBlurHeight(), buffer) : buffer[3];
                } else {
                    iArrDoBlur = pixelBuffer;
                }
                drawBuffer(iArrDoBlur, getPivotX() + i7, getPivotY() + i2, i6, i5);
                this.mEffectParam[5] = 0;
                this.mEffectParam[6] = i3;
                dChocImage.copyEffectParam(this.mEffectParam);
            }
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void drawLine(int i, int i2, int i3, int i4) {
        int i5;
        int i6;
        int i7;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        int scaleWidth = getScaleWidth();
        int scaleHeight = getScaleHeight();
        int pivotX = getPivotX();
        int pivotY = getPivotY();
        if (scaleWidth != 1024 || scaleHeight != 1024) {
            i = (i * scaleWidth) >> 10;
            i3 = (scaleWidth * i3) >> 10;
            i2 = (i2 * scaleHeight) >> 10;
            i4 = (i4 * scaleHeight) >> 10;
        }
        if (getRotation() != 0) {
            int iCos = MathUtils.cos(getRotation());
            int iSin = MathUtils.sin(getRotation());
            int i13 = ((i * iCos) - (i2 * iSin)) >> 15;
            i2 = ((i2 * iCos) + (i * iSin)) >> 15;
            int i14 = ((i3 * iCos) - (i4 * iSin)) >> 15;
            i4 = ((iCos * i4) + (iSin * i3)) >> 15;
            i3 = i14;
            i = i13;
        }
        int i15 = i + pivotX;
        int i16 = i3 + pivotX;
        int i17 = i2 + pivotY;
        int i18 = pivotY + i4;
        if (!isFilterEnabled(2)) {
            this.mGraphicsContext.drawLine(i15, i17, i16, i18);
            return;
        }
        int iAbs = Math.abs(i16 - i15) + 3;
        int iAbs2 = Math.abs(i18 - i17) + 3;
        allocateBuffer(3, iAbs * iAbs2, true, smTempBuffer);
        int[] iArr = smTempBuffer[3];
        int color = getColor();
        int i19 = color >>> 24;
        int i20 = i19 == 255 ? 256 : i19;
        int i21 = color & 16777215;
        if (iAbs >= iAbs2) {
            int i22 = iAbs - 1;
            if (i16 < i15) {
                i9 = i18;
                i10 = i16;
                i12 = i16;
                i11 = i18;
                i18 = i17;
            } else {
                i9 = i17;
                i10 = i15;
                i11 = i17;
                i12 = i15;
                i15 = i16;
            }
            int i23 = i15 - i10;
            int i24 = i23 != 0 ? ((i18 - i11) << 16) / i23 : 0;
            int i25 = i24 < 0 ? iAbs2 - 2 : 0;
            int i26 = i25 << 16;
            int i27 = i24 <= 65535 ? i26 + i24 : i26;
            int i28 = i27;
            for (int i29 = 0; i29 <= i23; i29++) {
                int i30 = ((i28 >> 16) * i22) + i29;
                int i31 = 65535 & i28;
                iArr[i30] = ((((65535 - i31) * i20) >> 16) << 24) | i21;
                if (i31 != 0) {
                    iArr[i30 + i22] = (((i31 * i20) >> 16) << 24) | i21;
                }
                i28 += i24;
            }
            drawBuffer(iArr, i12, i9 - i25, i22, iAbs2);
            for (int i32 = 0; i32 <= i23; i32++) {
                int i33 = ((i27 >> 16) * i22) + i32;
                iArr[i33] = 0;
                iArr[i33 + i22] = 0;
                i27 += i24;
            }
            return;
        }
        int i34 = iAbs2 - 1;
        if (i18 < i17) {
            i5 = i16;
            i6 = i18;
            i7 = i16;
            i8 = i17;
        } else {
            i5 = i15;
            i6 = i17;
            i7 = i15;
            i15 = i16;
            i8 = i18;
            i18 = i17;
        }
        int i35 = i8 - i6;
        int i36 = i35 != 0 ? ((i15 - i7) << 16) / i35 : 0;
        int i37 = i36 < 0 ? iAbs - 2 : 0;
        int i38 = i37 << 16;
        int i39 = i36 <= 65535 ? i38 + i36 : i38;
        int i40 = i35 * iAbs;
        int i41 = i39;
        for (int i42 = 0; i42 <= i40; i42 += iAbs) {
            int i43 = (i41 >> 16) + i42;
            int i44 = 65535 & i41;
            iArr[i43] = ((((65535 - i44) * i20) >> 16) << 24) | i21;
            if (i44 != 0) {
                iArr[i43 + 1] = (((i44 * i20) >> 16) << 24) | i21;
            }
            i41 += i36;
        }
        drawBuffer(iArr, i5 - i37, i18, iAbs, i34);
        for (int i45 = 0; i45 <= i40; i45 += iAbs) {
            int i46 = (i39 >> 16) + i45;
            iArr[i46] = 0;
            iArr[i46 + 1] = 0;
            i39 += i36;
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void drawRect(int i, int i2, int i3, int i4) {
        int scaleWidth = getScaleWidth();
        int scaleHeight = getScaleHeight();
        this.mGraphicsContext.drawRect(((i * scaleWidth) >> 10) + getPivotX(), ((i2 * scaleHeight) >> 10) + getPivotY(), (scaleWidth * i3) >> 10, (scaleHeight * i4) >> 10);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void fillBezier(int[] iArr, int i, int i2) {
        int i3;
        int i4;
        int i5 = 0;
        int i6 = 0;
        int i7 = 0;
        while (true) {
            int i8 = i7;
            if (i8 >= 2) {
                fillPolygon(smBezierPolygon, 0, i5);
                return;
            }
            if (i8 == 1 && (smBezierPolygon == null || smBezierPolygon.length < i5 * 2)) {
                smBezierPolygon = new int[i5 * 2];
            }
            int i9 = 0;
            int i10 = i;
            while (i9 < i2) {
                int i11 = iArr[i10];
                int i12 = iArr[i10 + 1];
                int i13 = iArr[i10 + 4];
                int i14 = iArr[i10 + 5];
                i10 += 6;
                int i15 = i9 == i2 + (-1) ? i : i10;
                int i16 = iArr[i15 + 2];
                int i17 = iArr[i15 + 3];
                int i18 = iArr[i15];
                int i19 = iArr[i15 + 1];
                if (i11 != i13 || i12 != i14 || i16 != i18 || i17 != i19) {
                    int range = getRange(i11 - i13, i12 - i14) + getRange(i13 - i16, i14 - i17) + getRange(i16 - i18, i17 - i19);
                    int i20 = range > 8 ? range / 8 : 1;
                    if (i8 == 0) {
                        i4 = i5 + i20;
                        i3 = i6;
                    } else {
                        int i21 = 32768 / i20;
                        int i22 = 0;
                        int i23 = i6;
                        int i24 = 0;
                        while (i22 < i20) {
                            int i25 = i23 + 1;
                            smBezierPolygon[i23] = (short) bezierPoint(i11, i13, i16, i18, i24);
                            smBezierPolygon[i25] = (short) bezierPoint(i12, i14, i17, i19, i24);
                            i24 += i21;
                            i22++;
                            i23 = i25 + 1;
                        }
                        i3 = i23;
                        i4 = i5;
                    }
                } else if (i8 == 0) {
                    i4 = i5 + 1;
                    i3 = i6;
                } else {
                    int i26 = i6 + 1;
                    smBezierPolygon[i6] = (short) i11;
                    i3 = i26 + 1;
                    smBezierPolygon[i26] = (short) i12;
                    i4 = i5;
                }
                i9++;
                i6 = i3;
                i5 = i4;
            }
            i7 = i8 + 1;
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void fillEllipse(int i, int i2, int i3, int i4) {
        int i5;
        int i6;
        int i7;
        int scaleWidth = (getScaleWidth() * i3) >> 10;
        int scaleHeight = (getScaleHeight() * i4) >> 10;
        if (scaleWidth <= 0 || scaleHeight <= 0) {
            return;
        }
        int scaleWidth2 = (getScaleWidth() * i) >> 10;
        int scaleHeight2 = (getScaleHeight() * i2) >> 10;
        if (getRotation() != 0) {
            int i8 = scaleWidth >> 1;
            int i9 = scaleHeight >> 1;
            int i10 = scaleWidth2 + i8;
            int i11 = scaleHeight2 + i9;
            int iCos = MathUtils.cos(getRotation());
            int iSin = MathUtils.sin(getRotation());
            int i12 = ((i10 * iCos) - (i11 * iSin)) >> 15;
            int i13 = ((i11 * iCos) + (i10 * iSin)) >> 15;
            scaleWidth2 = i12 - i8;
            scaleHeight2 = i13 - i9;
        }
        int pivotX = scaleWidth2 + getPivotX();
        int pivotY = getPivotY() + scaleHeight2;
        if (renderPrimitiveWithAPI()) {
            this.mGraphicsContext.fillArc(pivotX, pivotY, scaleWidth, scaleHeight, 0, 360);
            return;
        }
        boolean zIsFilterEnabled = isFilterEnabled(2);
        int i14 = scaleWidth >> 1;
        int i15 = 65536;
        int i16 = (scaleHeight << 16) / scaleWidth;
        if (scaleHeight > scaleWidth) {
            i15 = (scaleWidth << 16) / scaleHeight;
            i16 = 65536;
            i5 = scaleHeight >> 1;
        } else {
            i5 = i14;
        }
        int i17 = scaleHeight + 1;
        if (smEllipseX == null || i17 > smEllipseX.length) {
            smEllipseX = new int[(i17 * 12) / 10];
        }
        for (int i18 = 0; i18 < i17; i18++) {
            smEllipseX[i18] = -1;
        }
        if (zIsFilterEnabled) {
            allocateBuffer(0, scaleWidth * scaleHeight, true, smTempBuffer);
        }
        int[] iArr = smTempBuffer[0];
        int color = zIsFilterEnabled ? getColor() | ViewCompat.MEASURED_STATE_MASK : 0;
        int i19 = (-i5) << 1;
        int i20 = 1;
        int i21 = 1 - i5;
        int i22 = 0;
        int i23 = i5;
        while (i22 < i23) {
            if (i21 >= 0) {
                i23--;
                i19 += 2;
                i21 += i19;
            }
            i22++;
            i20 += 2;
            i21 += i20;
            smEllipseX[((i5 - i23) * i16) >> 16] = i22;
            smEllipseX[((i5 + i23) * i16) >> 16] = i22;
            smEllipseX[((i5 - i22) * i16) >> 16] = i23;
            smEllipseX[((i5 + i22) * i16) >> 16] = i23;
        }
        smEllipseX[(i16 * i5) >> 16] = i5;
        int i24 = scaleWidth & 1;
        int i25 = Integer.MIN_VALUE;
        int i26 = 0;
        int i27 = 0;
        int i28 = 0;
        for (int i29 = 0; i29 < scaleHeight; i29++) {
            int i30 = smEllipseX[i29];
            if (i30 != -1) {
                int i31 = ((i5 - i30) * i15) >> 16;
                int i32 = (((i30 + i5) * i15) >> 16) + i24;
                if (zIsFilterEnabled) {
                    int i33 = i28;
                    int i34 = 0;
                    while (i34 < i31) {
                        iArr[i33] = 0;
                        i34++;
                        i33++;
                    }
                    while (i34 < i32) {
                        iArr[i33] = color;
                        i34++;
                        i33++;
                    }
                    int i35 = i34;
                    i28 = i33;
                    int i36 = i35;
                    while (i36 < scaleWidth) {
                        iArr[i28] = 0;
                        i36++;
                        i28++;
                    }
                    if (i25 != Integer.MIN_VALUE) {
                        int i37 = i31 - i26;
                        if (i37 < 0) {
                            drawAlphaHLine(iArr, ((i29 - 1) * scaleWidth) + i31, -i37, color, true);
                        } else if (i37 > 0) {
                            drawAlphaHLine(iArr, i26 + (i29 * scaleWidth), i37, color, true);
                        }
                        int i38 = i32 - i27;
                        if (i38 < 0) {
                            drawAlphaHLine(iArr, (i29 * scaleWidth) + i32, -i38, color, false);
                        } else if (i38 > 0) {
                            drawAlphaHLine(iArr, i27 + ((i29 - 1) * scaleWidth), i38, color, false);
                        }
                    }
                    i7 = i31;
                    i6 = i29;
                } else {
                    this.mGraphicsContext.fillRect(pivotX + i31, pivotY + i29, i32 - i31, 1);
                    i32 = i27;
                    i6 = i25;
                    i7 = i26;
                }
                i26 = i7;
                i25 = i6;
                i27 = i32;
            } else if (zIsFilterEnabled) {
                int i39 = scaleWidth;
                while (true) {
                    i39--;
                    if (i39 >= 0) {
                        iArr[i28] = 0;
                        i28++;
                    }
                }
            }
        }
        if (zIsFilterEnabled) {
            drawBuffer(iArr, pivotX, pivotY, scaleWidth, scaleHeight);
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void fillPolygon(int[] iArr, int i, int i2) {
        int i3;
        int i4;
        int i5;
        int scaleWidth = getScaleWidth();
        int scaleHeight = getScaleHeight();
        int pivotX = getPivotX();
        int pivotY = getPivotY();
        if (this.mPolygonX == null || this.mPolygonX.length < i2) {
            this.mPolygonX = new int[i2];
            this.mPolygonY = new int[i2];
        }
        int rotation = getRotation();
        int iSin = MathUtils.sin(rotation);
        int iCos = MathUtils.cos(rotation);
        for (int i6 = 0; i6 < i2; i6++) {
            int i7 = i + 1;
            int i8 = (iArr[i] * scaleWidth) >> 10;
            i = i7 + 1;
            int i9 = (iArr[i7] * scaleHeight) >> 10;
            this.mPolygonX[i6] = (((i8 * iCos) - (i9 * iSin)) >> 15) + pivotX;
            this.mPolygonY[i6] = (((i9 * iCos) + (i8 * iSin)) >> 15) + pivotY;
        }
        if (renderPrimitiveWithAPI() && i2 == 3) {
            this.mGraphicsContext.fillTriangle(this.mPolygonX[0], this.mPolygonY[0], this.mPolygonX[1], this.mPolygonY[1], this.mPolygonX[2], this.mPolygonY[2]);
            return;
        }
        boolean zIsFilterEnabled = isFilterEnabled(2);
        if (smPolygonEdge == null || i2 > smPolygonEdge.length) {
            smPolygonEdge = new int[i2];
            smEdgeStartY = new int[i2];
            smEdgeEndY = new int[i2];
            smEdgeStartX = new int[i2];
            smEdgeDeltaX = new int[i2];
            smStopPoint = new int[i2];
        }
        if (zIsFilterEnabled && (smEdgeLastX == null || i2 > smEdgeLastX.length)) {
            smEdgeLastX = new int[i2];
        }
        int i10 = Integer.MAX_VALUE;
        int i11 = Integer.MAX_VALUE;
        int i12 = 0;
        int i13 = 0;
        int color = zIsFilterEnabled ? getColor() | ViewCompat.MEASURED_STATE_MASK : 0;
        int[] iArr2 = null;
        if (zIsFilterEnabled) {
            int i14 = 0;
            int i15 = Integer.MIN_VALUE;
            int i16 = Integer.MAX_VALUE;
            int i17 = Integer.MAX_VALUE;
            int i18 = Integer.MIN_VALUE;
            while (i14 < i2) {
                int i19 = this.mPolygonX[i14];
                if (i19 > i15) {
                    i15 = i19;
                }
                if (i19 >= i16) {
                    i19 = i16;
                }
                int i20 = this.mPolygonY[i14];
                if (i20 > i18) {
                    i18 = i20;
                }
                if (i20 >= i17) {
                    i20 = i17;
                }
                i14++;
                i17 = i20;
                i16 = i19;
            }
            i13 = (i18 - i17) + 1;
            i12 = (i15 - i16) + 1;
            allocateBuffer(0, i12 * i13, true, smTempBuffer);
            i11 = i17;
            i10 = i16;
            iArr2 = smTempBuffer[0];
        }
        for (int i21 = 0; i21 < i2; i21++) {
            if (zIsFilterEnabled) {
                smEdgeStartX[i21] = (this.mPolygonX[i21] - i10) << 16;
                smEdgeStartY[i21] = this.mPolygonY[i21] - i11;
            } else {
                smEdgeStartX[i21] = this.mPolygonX[i21] << 16;
                smEdgeStartY[i21] = this.mPolygonY[i21];
            }
        }
        int i22 = 0;
        while (true) {
            int i23 = i22;
            if (i23 >= i2) {
                break;
            }
            int i24 = i23 + 1;
            if (i24 == i2) {
                i24 = 0;
            }
            smEdgeEndY[i23] = smEdgeStartY[i24];
            smEdgeDeltaX[i23] = smEdgeStartX[i24];
            i22 = i23 + 1;
        }
        int i25 = 0;
        int i26 = 0;
        while (i26 < i2) {
            int i27 = smEdgeEndY[i26] - smEdgeStartY[i26];
            if (i27 != 0) {
                if (i27 < 0) {
                    int i28 = smEdgeStartY[i26];
                    smEdgeStartY[i26] = smEdgeEndY[i26];
                    smEdgeEndY[i26] = i28;
                    int i29 = smEdgeStartX[i26];
                    smEdgeStartX[i26] = smEdgeDeltaX[i26];
                    smEdgeDeltaX[i26] = i29;
                    i27 = -i27;
                }
                int[] iArr3 = smEdgeDeltaX;
                iArr3[i26] = iArr3[i26] - smEdgeStartX[i26];
                int[] iArr4 = smEdgeDeltaX;
                iArr4[i26] = iArr4[i26] / i27;
            }
            int i30 = smEdgeStartY[i26];
            int i31 = smEdgeEndY[i26];
            boolean z = false;
            boolean z2 = false;
            int i32 = i25;
            while (true) {
                i32--;
                if (i32 < 0) {
                    break;
                }
                if (smStopPoint[i32] == i30) {
                    z2 = true;
                }
                if (smStopPoint[i32] == i31) {
                    z = true;
                }
            }
            if (z2) {
                i4 = i25;
            } else {
                i4 = i25 + 1;
                smStopPoint[i25] = i30;
            }
            if (z) {
                i5 = i4;
            } else {
                i5 = i4 + 1;
                smStopPoint[i4] = i31;
            }
            i26++;
            i25 = i5;
        }
        int i33 = 0;
        while (true) {
            int i34 = i33;
            if (i34 >= i25) {
                break;
            }
            for (int i35 = i34 + 1; i35 < i25; i35++) {
                if (smStopPoint[i34] > smStopPoint[i35]) {
                    int i36 = smStopPoint[i34];
                    smStopPoint[i34] = smStopPoint[i35];
                    smStopPoint[i35] = i36;
                }
            }
            i33 = i34 + 1;
        }
        int i37 = 1;
        int i38 = -1;
        int i39 = smStopPoint[0];
        while (true) {
            int i40 = 0;
            int i41 = i2;
            while (true) {
                i41--;
                if (i41 < 0) {
                    break;
                }
                if (smEdgeStartY[i41] <= i39 && smEdgeEndY[i41] > i39) {
                    smPolygonEdge[i40] = i41;
                    i40++;
                }
            }
            if (zIsFilterEnabled && i40 != i38) {
                int i42 = i40;
                while (true) {
                    i42--;
                    if (i42 < 0) {
                        break;
                    } else {
                        smEdgeLastX[i42] = Integer.MAX_VALUE;
                    }
                }
                i38 = i40;
            }
            for (int i43 = 0; i43 < i40; i43++) {
                for (int i44 = i43 + 1; i44 < i40; i44++) {
                    int i45 = smPolygonEdge[i43];
                    int i46 = smEdgeStartX[i45];
                    int i47 = smPolygonEdge[i44];
                    int i48 = smEdgeStartX[i47];
                    if (i46 > i48 || (i46 == i48 && smEdgeDeltaX[i45] > smEdgeDeltaX[i47])) {
                        smPolygonEdge[i44] = i45;
                        smPolygonEdge[i43] = i47;
                    }
                }
            }
            int i49 = i37 + 1;
            int i50 = smStopPoint[i37];
            int i51 = i49 == i25 ? i50 + 1 : i50;
            while (true) {
                i3 = i39;
                if (i3 >= i51) {
                    break;
                }
                if (zIsFilterEnabled) {
                    int i52 = i3 * i12;
                    int i53 = i52 + i12;
                    while (i52 < i53) {
                        iArr2[i52] = 0;
                        i52++;
                    }
                }
                int i54 = Integer.MIN_VALUE;
                int i55 = 0;
                while (i55 < i40) {
                    int i56 = i55 + 1;
                    int i57 = smPolygonEdge[i55];
                    int i58 = smEdgeStartX[i57];
                    int i59 = i56 + 1;
                    int i60 = smPolygonEdge[i56];
                    int i61 = smEdgeStartX[i60];
                    int i62 = ((i58 & 65535) >> 15) + (i58 >> 16);
                    int i63 = ((i61 & 65535) >> 15) + (i61 >> 16) + 1;
                    int i64 = i62 < i54 ? i54 : i62;
                    if (zIsFilterEnabled) {
                        int i65 = i59 - 2;
                        int i66 = i59 - 1;
                        int i67 = (i3 * i12) + i64;
                        int i68 = i67 + (i63 - i64);
                        while (i67 < i68) {
                            iArr2[i67] = color;
                            i67++;
                        }
                        if (smEdgeLastX[i65] != Integer.MAX_VALUE) {
                            int i69 = i64 - smEdgeLastX[i65];
                            if (i69 < 0) {
                                drawAlphaHLine(iArr2, ((i3 - 1) * i12) + i64, -i69, color, true);
                            } else if (i69 > 0) {
                                drawAlphaHLine(iArr2, (i3 * i12) + smEdgeLastX[i65], i69, color, true);
                            }
                        }
                        if (smEdgeLastX[i66] != Integer.MAX_VALUE) {
                            int i70 = i63 - smEdgeLastX[i66];
                            if (i70 < 0) {
                                drawAlphaHLine(iArr2, (i3 * i12) + i63, -i70, color, false);
                            } else if (i70 > 0) {
                                drawAlphaHLine(iArr2, ((i3 - 1) * i12) + smEdgeLastX[i66], i70, color, false);
                            }
                        }
                        smEdgeLastX[i65] = i64;
                        smEdgeLastX[i66] = i63;
                    } else {
                        this.mGraphicsContext.fillRect(i64, i3, i63 - i64, 1);
                    }
                    int[] iArr5 = smEdgeStartX;
                    iArr5[i57] = iArr5[i57] + smEdgeDeltaX[i57];
                    int[] iArr6 = smEdgeStartX;
                    iArr6[i60] = iArr6[i60] + smEdgeDeltaX[i60];
                    i55 = i59;
                    i54 = i63;
                }
                i39 = i3 + 1;
            }
            if (i49 >= i25) {
                break;
            }
            i39 = i3;
            i37 = i49;
        }
        if (zIsFilterEnabled) {
            drawBuffer(iArr2, i10, i11, i12, i13);
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void fillRect(int i, int i2, int i3, int i4) {
        int color = getColor();
        int i5 = color >>> 24;
        if (i5 == 0) {
            return;
        }
        if (getRotation() != 0) {
            allocateBuffer(0, 8, false, smTempBuffer);
            int[] iArr = smTempBuffer[0];
            iArr[0] = i;
            iArr[1] = i2;
            iArr[2] = (i + i3) - 1;
            iArr[3] = i2;
            iArr[4] = iArr[2];
            iArr[5] = (i2 + i4) - 1;
            iArr[6] = i;
            iArr[7] = iArr[5];
            fillPolygon(iArr, 0, 4);
            return;
        }
        int scaleWidth = getScaleWidth();
        int scaleHeight = getScaleHeight();
        int pivotX = ((i * scaleWidth) >> 10) + getPivotX();
        int pivotY = ((i2 * scaleHeight) >> 10) + getPivotY();
        int i6 = (scaleWidth * i3) >> 10;
        int i7 = (i4 * scaleHeight) >> 10;
        if (i5 == 255) {
            this.mGraphicsContext.fillRect(pivotX, pivotY, i6, i7);
            return;
        }
        int i8 = i6 * i7;
        allocateBuffer(0, i8, true, smTempBuffer);
        int[] iArr2 = smTempBuffer[0];
        while (true) {
            i8--;
            if (i8 < 0) {
                drawBuffer(iArr2, pivotX, pivotY, i6, i7);
                return;
            }
            iArr2[i8] = color;
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void fillTriangle(int i, int i2, int i3, int i4, int i5, int i6) {
        allocateBuffer(0, 6, false, smTempBuffer);
        int[] iArr = smTempBuffer[0];
        iArr[0] = i;
        iArr[1] = i2;
        iArr[2] = i3;
        iArr[3] = i4;
        iArr[4] = i5;
        iArr[5] = i6;
        fillPolygon(iArr, 0, 3);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getBlurHeight() {
        return this.mEffectParam[11];
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getBlurWidth() {
        return this.mEffectParam[10];
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getClipHeight() {
        return this.mGraphicsContext.getClipHeight();
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getClipWidth() {
        return this.mGraphicsContext.getClipWidth();
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getClipX() {
        return this.mGraphicsContext.getClipX();
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getClipY() {
        return this.mGraphicsContext.getClipY();
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getColor() {
        return this.mEffectParam[12];
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getColorModification() {
        return getColorModification(this.mEffectParam);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getFilters() {
        return this.mEffectParam[1];
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public Graphics getGraphicsContext() {
        return this.mGraphicsContext;
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getPivotX() {
        return this.mEffectParam[7];
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getPivotY() {
        return this.mEffectParam[8];
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getRenderMode() {
        return this.mEffectParam[9];
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getRotation() {
        return getRotation(this.mEffectParam);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getScaleHeight() {
        return getScaleHeight(this.mEffectParam);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public int getScaleWidth() {
        return getScaleWidth(this.mEffectParam);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public boolean isFilterEnabled(int i) {
        return (getFilters() & i) == i;
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public boolean isFrameUpToDate(DChocImage dChocImage) {
        int[] effectParams = dChocImage.getEffectParams();
        if (effectParams == null) {
            return false;
        }
        int i = 13;
        while (true) {
            i--;
            if (i < 0) {
                return true;
            }
            switch (i) {
                case 7:
                case 8:
                case 9:
                case 10:
                case 11:
                case 12:
                    break;
                default:
                    if (this.mEffectParam[i] != effectParams[i]) {
                        return false;
                    }
                    break;
            }
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void makeImageTransparent(DChocImage dChocImage, int i, int i2) {
        Graphics graphics = dChocImage.getGraphics();
        int color = graphics.getColor();
        graphics.setColor(getColorKey());
        graphics.fillRect(0, 0, i, i2);
        graphics.setColor(color);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void platformBeginFrame(Graphics graphics) {
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void platformEndFrame() {
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void popParameters() {
        int size = this.mEffectStack.size() - 1;
        int[] iArr = (int[]) this.mEffectStack.elementAt(size);
        this.mEffectStack.removeElementAt(size);
        int i = 13;
        while (true) {
            i--;
            if (i < 0) {
                this.mUsableEffectStorage.addElement(iArr);
                setGraphicsContext((Graphics) this.mGraphicsStack.elementAt(size));
                this.mGraphicsStack.removeElementAt(size);
                this.mRenderTarget = (DChocImage) this.mRenderTargetStack.elementAt(size);
                this.mRenderTargetStack.removeElementAt(size);
                setColorARGB(getColor());
                return;
            }
            this.mEffectParam[i] = iArr[i];
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void pushParameters() {
        int[] iArr;
        int i = 13;
        if (this.mEffectStack == null) {
            this.mEffectStack = new Vector();
            this.mUsableEffectStorage = new Vector();
            this.mGraphicsStack = new Vector();
            this.mRenderTargetStack = new Vector();
        }
        this.mEffectStack.addElement(this.mEffectParam);
        this.mGraphicsStack.addElement(this.mGraphicsContext);
        this.mRenderTargetStack.addElement(this.mRenderTarget);
        if (this.mUsableEffectStorage.size() > 0) {
            iArr = (int[]) this.mUsableEffectStorage.elementAt(0);
            this.mUsableEffectStorage.removeElementAt(0);
        } else {
            iArr = new int[13];
        }
        while (true) {
            i--;
            if (i < 0) {
                this.mEffectParam = iArr;
                return;
            }
            iArr[i] = this.mEffectParam[i];
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setBlur(int i, int i2) {
        this.mEffectParam[10] = i;
        this.mEffectParam[11] = i2;
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setClip(int i, int i2, int i3, int i4) {
        this.mGraphicsContext.setClip(i, i2, i3, i4);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setColor(int i) {
        setColorARGB((-16777216) | i);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setColor(int i, int i2, int i3, int i4) {
        setColorARGB(((i & 255) << 24) | ((i2 & 255) << 16) | ((i3 & 255) << 8) | (i4 & 255));
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setColorARGB(int i) {
        this.mEffectParam[12] = i;
        this.mGraphicsContext.setColor(i);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setColorKey(int i) {
        int i2 = (-16777216) | i;
        if (smColorKey == null) {
            smColorKey = new int[1];
            smTempColorKeyImage = Image.createImage(1, 1);
            smTempColorKeyGraphics = smTempColorKeyImage.getGraphics();
        }
        smTempColorKeyGraphics.setColor(i2);
        smTempColorKeyGraphics.fillRect(0, 0, 1, 1);
        smTempColorKeyImage.getRGB(smColorKey, 0, 1, 0, 0, 1, 1);
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setColorModification(int i) {
        this.mEffectParam[0] = i;
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setColorModification(int i, int i2, int i3, int i4) {
        setColorModification(((((i2 >> 1) + 128) & 255) << 16) | ((i & 255) << 24) | ((((i3 >> 1) + 128) & 255) << 8) | (((i4 >> 1) + 128) & 255));
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setFiltering(int i, boolean z) {
        if (z) {
            int[] iArr = this.mEffectParam;
            iArr[1] = iArr[1] | i;
        } else {
            int[] iArr2 = this.mEffectParam;
            iArr2[1] = iArr2[1] & (i ^ (-1));
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setFilters(int i) {
        this.mEffectParam[1] = i;
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setGraphicsContext(DChocImage dChocImage) {
        setGraphicsContext(dChocImage.getGraphics());
        this.mRenderTarget = dChocImage;
        int[] effectParams = dChocImage.getEffectParams();
        if (effectParams != null) {
            effectParams[5] = effectParams[5] + 1;
        }
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setGraphicsContext(Graphics graphics) {
        this.mGraphicsContext = graphics;
        this.mRenderTarget = null;
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setPivot(int i, int i2) {
        this.mEffectParam[7] = i;
        this.mEffectParam[8] = i2;
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setRenderMode(int i) {
        this.mEffectParam[9] = i;
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setRotation(int i) {
        this.mEffectParam[2] = i;
    }

    @Override // com.dchoc.toolkit.IRenderingPlatform
    public void setScale(int i, int i2) {
        this.mEffectParam[3] = i;
        this.mEffectParam[4] = i2;
    }
}
