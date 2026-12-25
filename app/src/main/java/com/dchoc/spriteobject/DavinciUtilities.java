package com.dchoc.spriteobject;

import android.support.v4.view.MotionEventCompat;
import android.support.v4.view.ViewCompat;
import com.dchoc.idead.Profiler;
import com.dchoc.iphonewrappers.DeviceWrapper;
import com.dchoc.iphonewrappers.FileWrapper;
import com.dchoc.opengl.OGLRegion;
import com.dchoc.opengl.OGLTexture;
import com.dchoc.opengl.OGLTextureManager;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.IByteArray;
import com.dchoc.toolkit.IRenderingPlatform;
import com.dchoc.toolkit.ResourceIDs;
import com.dchoc.toolkit.Toolkit;
import com.facebook.AppEventsConstants;
import java.io.EOFException;
import java.io.IOException;
import java.util.Hashtable;
import java.util.Vector;
import javax.microedition.lcdui.Graphics;

/* JADX INFO: loaded from: classes.dex */
public class DavinciUtilities {
    public static final int ADDITIONAL_TEXTURE_CAPACITY = 32;
    public static final int BILINEAR_ACCURACY = 8;
    private static final boolean BREW_TRANSPARENCY = false;
    public static final int BUNDLE_PACK_BIT = 20;
    public static final String BUNDLE_PREFIX = "bundle_";
    public static final int BUNDLE_STATE_LOADED = 2;
    public static final int BUNDLE_STATE_LOCAL = 1;
    public static final int BUNDLE_STATE_SERVER = 0;
    public static final byte BUNDLE_TYPE_LOCAL = 0;
    public static final byte BUNDLE_TYPE_SERVER = 1;
    private static final boolean DEBUG_TEXTURE_CONFIG = true;
    public static final boolean ENABLE_CLIP_RECTS = true;
    public static final boolean ENABLE_COLLISION_BOXES = true;
    public static final boolean ENABLE_FILLED_CIRCLES = true;
    public static final boolean ENABLE_FILLED_POLYGONS = true;
    public static final boolean ENABLE_FILLED_RECTS = true;
    public static final boolean ENABLE_LINES = true;
    public static final boolean ENABLE_NESTED_ANIMATIONS = true;
    public static final boolean ENABLE_PARTICLE_EMITTERS = true;
    public static final boolean ENABLE_RECTS = true;
    private static final int IMAGE_HANDLE_SIZE = 5;
    private static final int IMAGE_NOT_IN_TEXTURE_PACK = -1;
    public static final int INVALID_TEXTURE = -1;
    public static final int NO_SCALING = 1024;
    public static final int PIXELS_24BIT = 254;
    public static final int PIXELS_32BIT = 255;
    public static final int PIXELS_INDEXED = -1;
    private static final int PIXELS_RAW_FORMAT = 253;
    public static final int PROFILE_DEFAULT = 0;
    public static final int PROFILE_HD = 2;
    public static final int PROFILE_SD = 1;
    public static final int RENDERABLE_PARAM_TYPE = 0;
    public static final int RENDERABLE_PRIMITIVE_PARAM_COLOR = 1;
    public static final int RENDERABLE_PRIMITIVE_PARAM_HEIGHT = 5;
    public static final int RENDERABLE_PRIMITIVE_PARAM_WIDTH = 4;
    public static final int RENDERABLE_PRIMITIVE_PARAM_X = 2;
    public static final int RENDERABLE_PRIMITIVE_PARAM_Y = 3;
    public static final int RENDERABLE_TYPE_ANIM_PARAM_ID = 4;
    public static final int RENDERABLE_TYPE_ANIM_PARAM_LOOP = 3;
    public static final int RENDERABLE_TYPE_ANIM_PARAM_X = 1;
    public static final int RENDERABLE_TYPE_ANIM_PARAM_Y = 2;
    public static final int RENDERABLE_TYPE_BEZIER = 8;
    public static final int RENDERABLE_TYPE_CLIP_RECT = 7;
    public static final int RENDERABLE_TYPE_CLIP_RECT_HEIGHT = 4;
    public static final int RENDERABLE_TYPE_CLIP_RECT_WIDTH = 3;
    public static final int RENDERABLE_TYPE_CLIP_RECT_X = 1;
    public static final int RENDERABLE_TYPE_CLIP_RECT_Y = 2;
    public static final int RENDERABLE_TYPE_FILLEDCIRCLE = 5;
    public static final int RENDERABLE_TYPE_FILLEDRECT = 2;
    public static final int RENDERABLE_TYPE_IMAGE = 1;
    public static final int RENDERABLE_TYPE_IMAGE_PARAM_ID = 3;
    public static final int RENDERABLE_TYPE_IMAGE_PARAM_TRANSFORMATION = 4;
    public static final int RENDERABLE_TYPE_IMAGE_PARAM_X = 1;
    public static final int RENDERABLE_TYPE_IMAGE_PARAM_Y = 2;
    public static final int RENDERABLE_TYPE_LINE = 4;
    public static final int RENDERABLE_TYPE_LINE_X1 = 2;
    public static final int RENDERABLE_TYPE_LINE_X2 = 4;
    public static final int RENDERABLE_TYPE_LINE_Y1 = 3;
    public static final int RENDERABLE_TYPE_LINE_Y2 = 5;
    public static final int RENDERABLE_TYPE_NESTED_ANIMATION = 9;
    public static final int RENDERABLE_TYPE_PARTICLE_EMITTER = 10;
    public static final int RENDERABLE_TYPE_PARTICLE_EMITTER_PARAM_ANIM_COUNT = 2;
    public static final int RENDERABLE_TYPE_PARTICLE_EMITTER_PARAM_ANIM_DATA = 3;
    public static final int RENDERABLE_TYPE_PARTICLE_EMITTER_PARAM_INDEX = 1;
    public static final int RENDERABLE_TYPE_POLYGON = 6;
    public static final int RENDERABLE_TYPE_RECT = 3;
    public static final int SCALE_ACCURACY = 10;
    private static final int SCALING_BIT = 8;
    public static final String SEPARATOR = "/";
    public static final int TEXTURE_PACK_BIT = 14;
    public static final int TRANSFORMATION_FLIP_HORIZONTAL = 1;
    public static final int TRANSFORMATION_FLIP_VERTICAL = 2;
    public static final int TRANSFORMATION_NONE = 0;
    private static final int UNLINKED_RID_INDEX = 0;
    private static final int UNLINKED_SCALE_INDEX = 1;
    public static final boolean USE_ANIMATION_CACHING = false;
    public static final boolean USE_IMAGE_CACHING = false;
    public static final boolean USE_MIDP2_TRANSFORMATIONS = true;
    public static final boolean USE_NOKIAUI_TRANSFORMATIONS = false;
    public static final boolean USE_REALTIME_TRANSFORMATIONS = true;
    private static final boolean USE_REALTIME_TRANSFORMATIONS_FOR_ALPHA_IMAGES = true;
    public static final boolean USE_TEXTURES = true;
    private static Hashtable smAnimationCache;
    private static byte[] smBundleColorDepth;
    private static int[] smBundleStates;
    private static byte[] smBundleType;
    private static int[] smBundleVersions;
    public static int smCurrentLoadingStep;
    private static Hashtable smImageCache;
    private static int[] smImageHandles;
    private static int smImageHandlesSize;
    private static int[][] smPalettes;
    private static Vector smSpriteObjectCache;
    private static int[] smSpriteObjectID;
    private static short[] smSpriteObjectReference;
    private static Object smTempSpriteObject;
    private static short[][] smTextureCoordinate;
    private static int smTextureCounter;
    private static OGLTexture[] smTextureImage;
    private static int[][] smTextureIndexes;
    public static int TRACK_PIXELDATA = -1;
    public static int TRACK_IMAGEINDEX = -1;
    private static final int INITIAL_SIZE = 4080;
    public static Vector smImages = new Vector(INITIAL_SIZE, INITIAL_SIZE);
    private static short[] smImageReferences = new short[INITIAL_SIZE];
    private static int[] smImageIDs = new int[INITIAL_SIZE];
    private static byte[] smPaletteIndices = new byte[INITIAL_SIZE];
    private static short[] smImageTransformation = new short[INITIAL_SIZE];

    private static void addImageToLoadList(int i, int i2, int i3, int i4, int i5) {
        if (smImageHandles == null) {
            smImageHandles = new int[20400];
        }
        int i6 = smImageHandlesSize * 5;
        if (i6 == smImageHandles.length) {
            int[] iArr = new int[smImageHandles.length << 1];
            System.arraycopy(smImageHandles, 0, iArr, 0, i6);
            smImageHandles = iArr;
        }
        smImageHandles[i6] = i;
        smImageHandles[i6 + 1] = i2;
        smImageHandles[i6 + 2] = i3;
        smImageHandles[i6 + 3] = i4;
        smImageHandles[i6 + 4] = i5;
        smImageHandlesSize++;
        while (i6 > 0 && smImageHandles[i6 + 1] < smImageHandles[(i6 + 1) - 5]) {
            swap(smImageHandles, i6, i6 - 5, 5);
            i6 -= 5;
        }
    }

    private static void animRefChange(int i, int i2) {
        short[] sArr = smSpriteObjectReference;
        sArr[i] = (short) (sArr[i] + i2);
        if (smSpriteObjectReference[i] <= 0) {
            smSpriteObjectReference[i] = 0;
            SpriteObject spriteObjectFromCache = getSpriteObjectFromCache(i);
            if (spriteObjectFromCache != null) {
                spriteObjectFromCache.freeResources();
                smSpriteObjectCache.setElementAt(null, i);
            }
        }
    }

    public static final int bilinearFilter(int[] iArr, int i, int i2, int i3, int i4) {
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

    private static void clearImageLoadingList() {
        smImageHandles = null;
        smCurrentLoadingStep = 0;
        smImageHandlesSize = 0;
    }

    public static byte[] createPng(int[] iArr, byte[] bArr, int i, int i2, int i3, int i4, int i5, int i6) {
        return PngEncoder.createPng(iArr, bArr, i, i2, i3, i4, i5, i6);
    }

    public static void fillEllipse(Graphics graphics, int i, int i2, int i3, int i4) {
        IRenderingPlatform renderingPlatform = Toolkit.getRenderingPlatform();
        renderingPlatform.setGraphicsContext(graphics);
        renderingPlatform.fillEllipse(i, i2, i3, i4);
    }

    private static int findIndex(int i, int i2, int i3) {
        int size = smImages.size();
        while (true) {
            size--;
            if (size < 0) {
                return -1;
            }
            if (smImageIDs[size] == i) {
                if (i == -1) {
                    return size;
                }
                if (i2 == (smPaletteIndices[size] & 255) && i3 == smImageTransformation[size]) {
                    return size;
                }
            }
        }
    }

    public static void freeCRCTable() {
        PngEncoder.freeCRCTable();
    }

    public static void freeImageResources() {
        smImages.removeAllElements();
        smImageIDs = new int[INITIAL_SIZE];
        smPaletteIndices = new byte[INITIAL_SIZE];
        smImageTransformation = new short[INITIAL_SIZE];
        smImageReferences = new short[INITIAL_SIZE];
        clearImageLoadingList();
    }

    public static int getAdditionalLoadingCount() {
        return smImageHandlesSize;
    }

    public static int getBundleState(int i) {
        try {
            return smBundleStates[i];
        } catch (Exception e) {
            return -1;
        }
    }

    public static int getBundleVersion(int i) {
        return smBundleVersions[i];
    }

    private static OGLTexture getImage(int i, int i2, int i3, int i4, int i5) {
        if (i3 == 253) {
            try {
                return OGLTextureManager.loadTexture(smBundleType[i] == 0 ? BUNDLE_PREFIX + i + "/" + i2 : ServerBundle.SERVER_FILES_LOCALPATH_PREFIX + BUNDLE_PREFIX + i + FileWrapper.FILE_SEPARATOR + getVersionText(smBundleVersions[i]) + FileWrapper.FILE_SEPARATOR + i2, smBundleColorDepth[i]);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return null;
    }

    public static OGLRegion getImageFromCache(int i) {
        return (OGLRegion) smImages.elementAt(i);
    }

    private static int[] getImagePixels(int[] iArr, byte[] bArr, int i, int i2, int i3, int i4, int i5, int i6) {
        int[] iArrScalePixelBuffer;
        int[] iArr2 = new int[i * i2];
        int i7 = 0;
        int i8 = i2;
        int i9 = i4;
        while (true) {
            i8--;
            if (i8 < 0) {
                break;
            }
            if (i3 == -1) {
                int i10 = i7;
                int i11 = i;
                while (true) {
                    i11--;
                    if (i11 < 0) {
                        break;
                    }
                    iArr2[i10] = iArr[bArr[i9] & 255];
                    i9++;
                    i10++;
                }
                i7 = i10;
            } else {
                int i12 = i7;
                int i13 = i;
                while (true) {
                    int i14 = i13 - 1;
                    if (i14 < 0) {
                        break;
                    }
                    int i15 = i9 + 1;
                    int i16 = (bArr[i9] & 255) << 16;
                    int i17 = i15 + 1;
                    int i18 = (bArr[i15] & 255) << 8;
                    int i19 = i17 + 1;
                    int i20 = bArr[i17] & 255;
                    int i21 = ViewCompat.MEASURED_STATE_MASK;
                    if (i3 == 255) {
                        i9 = i19 + 1;
                        i21 = (bArr[i19] & 255) << 24;
                    } else {
                        i9 = i19;
                    }
                    iArr2[i12] = i21 | i16 | i18 | i20;
                    i13 = i14;
                    i12++;
                }
                i7 = i12;
            }
        }
        if (i6 != 1024) {
            iArrScalePixelBuffer = scalePixelBuffer(iArr2, i, i2, i6);
            i = getScaledValue(i, i6);
            i2 = getScaledValue(i2, i6);
        } else {
            iArrScalePixelBuffer = iArr2;
        }
        transformBuffer(iArrScalePixelBuffer, i, i2, i5);
        return iArrScalePixelBuffer;
    }

    public static int getMovementX(byte[] bArr, int i) {
        if (i != -1) {
            int i2 = i << 1;
            int i3 = (bArr[i2 + 1] & 255) | (bArr[i2] << 8);
            int i4 = i3 + 1;
            if (bArr[i3] == 0) {
                int i5 = i4 + 1;
                return (short) ((bArr[i5] & 255) | (bArr[i4] << 8));
            }
        }
        return 0;
    }

    public static int getMovementY(byte[] bArr, int i) {
        if (i != -1) {
            int i2 = i << 1;
            int i3 = (bArr[i2 + 1] & 255) | (bArr[i2] << 8);
            int i4 = i3 + 1;
            if (bArr[i3] == 0) {
                int i5 = i4 + 2;
                return (short) ((bArr[i5] << 8) | (bArr[i5 + 1] & 255));
            }
        }
        return 0;
    }

    public static final int getRange(int i, int i2) {
        int iAbs = Math.abs(i2);
        int iAbs2 = Math.abs(i);
        return iAbs2 > iAbs ? ((iAbs * 106) >> 8) + iAbs2 : iAbs + ((iAbs2 * 106) >> 8);
    }

    private static int getScaledValue(int i, int i2) {
        int i3 = (i * i2) >> 10;
        if (i3 > 0) {
            return i3;
        }
        return 1;
    }

    public static SpriteObject getSpriteObjectFromCache(int i) {
        return (SpriteObject) smSpriteObjectCache.elementAt(i);
    }

    public static OGLRegion getTexture(int i) {
        if (i == -1) {
            return null;
        }
        Animation animationLoadAnimation = loadAnimation(i, true, 0);
        OGLRegion[] oGLRegionArr = new OGLRegion[1];
        animationLoadAnimation.getFrame(0).getTextures(oGLRegionArr);
        OGLRegion oGLRegion = oGLRegionArr[0];
        animationLoadAnimation.freeResources();
        return oGLRegion;
    }

    private static OGLRegion getTextureFromCache(int i, int i2, int i3, int i4, int i5) {
        return null;
    }

    private static int[] getUnlinkedRID(int i, int i2, float f) {
        DChocByteArray resourceByteArray;
        int i3;
        int[] iArr = {-1, (int) f};
        DChocByteArray resourceByteArray2 = Toolkit.getResourceByteArray(i);
        if (i2 == 1 || (!DeviceWrapper.useHDGraphics() && i2 != 2)) {
            iArr[1] = 1;
        }
        iArr[0] = i;
        try {
            if (resourceByteArray2.readByte() != 1) {
                return iArr;
            }
            int i4 = resourceByteArray2.readInt();
            int i5 = 0;
            int i6 = -1;
            int i7 = -1;
            int i8 = -1;
            while (i5 < i4) {
                int i9 = resourceByteArray2.readInt();
                int i10 = resourceByteArray2.readInt();
                switch (i9) {
                    case 0:
                        int i11 = i6;
                        i3 = i10;
                        i10 = i11;
                        break;
                    case 1:
                        i3 = i7;
                        break;
                    case 2:
                        i8 = i10;
                        i10 = i6;
                        i3 = i7;
                        break;
                    default:
                        i10 = i6;
                        i3 = i7;
                        break;
                }
                i5++;
                i7 = i3;
                i6 = i10;
            }
            if (DeviceWrapper.isVGA()) {
                if (i6 == -1) {
                    iArr[0] = i7;
                    iArr[1] = 1;
                    return iArr;
                }
                iArr[0] = i6;
                resourceByteArray = Toolkit.getResourceByteArray(i6);
            } else {
                if (i2 == 1 || !(DeviceWrapper.useHDGraphics() || i2 == 2)) {
                    iArr[0] = i7;
                    iArr[1] = 1;
                    return iArr;
                }
                iArr[0] = i8;
                resourceByteArray = Toolkit.getResourceByteArray(i8);
            }
            resourceByteArray.readByte();
            if (getBundleState(resourceByteArray.readInt()) == 0) {
                iArr[1] = 2;
                iArr[0] = i7;
                return iArr;
            }
            return iArr;
        } catch (EOFException e) {
        }
        return iArr;
    }

    public static String getVersionText(int i) {
        String str = "" + i;
        String str2 = "_" + Integer.parseInt(str.substring(str.length() - 3, str.length()));
        String strSubstring = str.substring(0, str.length() - 3);
        return Integer.parseInt(strSubstring.substring(0, strSubstring.length() - 3)) + ("_" + Integer.parseInt(strSubstring.substring(strSubstring.length() - 3, strSubstring.length())) + str2);
    }

    public static boolean hasNestedAnimations(Animation animation, int i) {
        return animation.hasNestedAnimations(i);
    }

    public static void initialize() {
        try {
            textureInit();
        } catch (IOException e) {
        }
        ServerAssetLoader.init();
    }

    public static int interpolateColor(int i, int i2, int i3, int i4) {
        int iInterpolateValue = interpolateValue(i >>> 24, i2 >>> 24, i3, i4);
        int iInterpolateValue2 = interpolateValue((i >> 16) & 255, (i2 >> 16) & 255, i3, i4);
        int iInterpolateValue3 = interpolateValue(i & MotionEventCompat.ACTION_POINTER_INDEX_MASK, i2 & MotionEventCompat.ACTION_POINTER_INDEX_MASK, i3, i4);
        return (iInterpolateValue << 24) | (iInterpolateValue2 << 16) | (iInterpolateValue3 & MotionEventCompat.ACTION_POINTER_INDEX_MASK) | interpolateValue(i & 255, i2 & 255, i3, i4);
    }

    public static int interpolateValue(int i, int i2, int i3, int i4) {
        return (((i2 - i) * i3) / i4) + i;
    }

    private static boolean isTextureReferenced(int i) {
        int size = smImages.size();
        while (true) {
            size--;
            if (size < 0) {
                return false;
            }
            if (smImageIDs[size] > -1) {
                int i2 = smImageIDs[size];
                int i3 = i2 >> 20;
                int i4 = i2 & 1048575;
                int i5 = i4 >> 14;
                int i6 = i4 & 16383;
                if (smTextureIndexes[i3][i5 - 1] == i && smImageReferences[size] > 0) {
                    return true;
                }
            }
        }
    }

    public static Animation loadAnimation(int i) {
        return loadAnimation(i, false, 0);
    }

    public static Animation loadAnimation(int i, boolean z, int i2) {
        return loadAnimation(i, z, i2, true);
    }

    public static Animation loadAnimation(int i, boolean z, int i2, boolean z2) {
        if (!z) {
            resetLoading();
        }
        try {
            return new Animation(i, z, i2, z2);
        } catch (IOException e) {
            return null;
        }
    }

    public static int loadAnimationIntoCache(int i, boolean z, int i2, float f) {
        SpriteObject spriteObject;
        if (smSpriteObjectID == null) {
            smSpriteObjectID = new int[INITIAL_SIZE];
            smSpriteObjectReference = new short[INITIAL_SIZE];
            smSpriteObjectCache = new Vector(INITIAL_SIZE);
        }
        int[] unlinkedRID = getUnlinkedRID(i, i2, f);
        int i3 = unlinkedRID[0];
        float f2 = unlinkedRID[1];
        int size = smSpriteObjectCache.size();
        int i4 = 0;
        while (true) {
            if (i4 >= size) {
                spriteObject = null;
                break;
            }
            if (i3 == smSpriteObjectID[i4] && smSpriteObjectCache.elementAt(i4) != null) {
                Animation animationM5clone = getSpriteObjectFromCache(i4).getCurrentAnimationData().m5clone();
                animationM5clone.setCustomScaleValue(f2);
                spriteObject = new SpriteObject(animationM5clone);
                break;
            }
            i4++;
        }
        int i5 = 0;
        while (i5 < size && smSpriteObjectCache.elementAt(i5) != null) {
            i5++;
        }
        if (i5 >= smSpriteObjectID.length) {
            int length = smSpriteObjectID.length;
            int i6 = length << 1;
            short[] sArr = new short[i6];
            int[] iArr = new int[i6];
            System.arraycopy(smSpriteObjectReference, 0, sArr, 0, length);
            System.arraycopy(smSpriteObjectID, 0, iArr, 0, length);
            smSpriteObjectReference = sArr;
            smSpriteObjectID = iArr;
        }
        if (i5 == size) {
            smSpriteObjectCache.addElement(null);
        }
        if (smTempSpriteObject == null) {
            smTempSpriteObject = new Object();
        }
        if (spriteObject == null) {
            smSpriteObjectCache.setElementAt(smTempSpriteObject, i5);
            Animation animationLoadAnimation = loadAnimation(i3, z, i2, false);
            if (f2 != 1.0f) {
                animationLoadAnimation.setCustomScaleValue(f2);
            }
            spriteObject = new SpriteObject(animationLoadAnimation);
        }
        spriteObject.setAnimation(0, -2, false);
        smSpriteObjectCache.setElementAt(spriteObject, i5);
        smSpriteObjectID[i5] = i3;
        return i5;
    }

    public static Animation[] loadAnimations(int[] iArr) {
        return loadAnimations(iArr, false, 0);
    }

    public static Animation[] loadAnimations(int[] iArr, boolean z, int i) {
        Animation[] animationArr = new Animation[iArr.length];
        for (int i2 = 0; i2 < iArr.length; i2++) {
            animationArr[i2] = loadAnimation(iArr[i2], z, i);
        }
        return animationArr;
    }

    public static boolean loadImageIntoCache(int i, int i2, int i3, int i4, boolean z, int[] iArr) {
        iArr[1] = 0;
        if (i2 == 253) {
        }
        int i5 = ((i4 - 1) << 8) | 0;
        int iFindIndex = findIndex(i, i2, i5);
        if (iFindIndex != -1) {
            if (TRACK_PIXELDATA != i && TRACK_IMAGEINDEX != iFindIndex) {
            }
            iArr[0] = iFindIndex;
            iArr[1] = i3;
            return true;
        }
        int iFindIndex2 = findIndex(-1, 0, 0);
        if (iFindIndex2 == -1) {
            iFindIndex2 = smImages.size();
            if (iFindIndex2 >= smImageIDs.length) {
                int[] iArr2 = new int[iFindIndex2 << 1];
                byte[] bArr = new byte[iFindIndex2 << 1];
                short[] sArr = new short[iFindIndex2 << 1];
                short[] sArr2 = new short[iFindIndex2 << 1];
                System.arraycopy(smImageIDs, 0, iArr2, 0, iFindIndex2);
                System.arraycopy(smPaletteIndices, 0, bArr, 0, iFindIndex2);
                System.arraycopy(smImageReferences, 0, sArr, 0, iFindIndex2);
                System.arraycopy(smImageTransformation, 0, sArr2, 0, iFindIndex2);
                smImageIDs = iArr2;
                smPaletteIndices = bArr;
                smImageReferences = sArr;
                smImageTransformation = sArr2;
            }
            smImageReferences[iFindIndex2] = 0;
        }
        if (TRACK_PIXELDATA == i) {
            TRACK_IMAGEINDEX = iFindIndex2;
        }
        if (TRACK_IMAGEINDEX == iFindIndex2) {
        }
        smImageIDs[iFindIndex2] = i;
        smPaletteIndices[iFindIndex2] = (byte) i2;
        smImageTransformation[iFindIndex2] = (short) i5;
        if (iFindIndex2 == smImages.size()) {
            smImages.addElement(null);
        }
        if (z) {
            Profiler.stopTimer(0);
            OGLRegion oGLRegionLoadTextureImage = loadTextureImage(i, i2, 0, i4 << 10);
            if (TRACK_PIXELDATA != i || oGLRegionLoadTextureImage != null) {
            }
            if (oGLRegionLoadTextureImage == null) {
                return false;
            }
            smImages.setElementAt(oGLRegionLoadTextureImage, iFindIndex2);
            Profiler.startTimer(0);
        } else {
            addImageToLoadList(iFindIndex2, i, i2, 0, i4);
        }
        iArr[0] = iFindIndex2;
        iArr[1] = i3;
        return true;
    }

    public static void loadNext() {
        int i = smCurrentLoadingStep * 5;
        int i2 = i + 1;
        int i3 = smImageHandles[i];
        if (getImageFromCache(i3) == null) {
            int i4 = i2 + 1;
            int i5 = i4 + 1;
            smImages.setElementAt(loadTextureImage(smImageHandles[i2], smImageHandles[i4], smImageHandles[i5], smImageHandles[i5 + 1] << 10), i3);
        }
        smCurrentLoadingStep++;
        if (smCurrentLoadingStep == smImageHandlesSize) {
            clearImageLoadingList();
        }
    }

    private static OGLRegion loadTextureImage(int i, int i2, int i3, int i4) {
        int i5 = i >> 20;
        int i6 = 1048575 & i;
        int i7 = i6 >> 14;
        int i8 = i6 & 16383;
        int i9 = smTextureIndexes[i5][i7 - 1];
        if (smTextureImage[i9] == null) {
            smTextureImage[i9] = getImage(i5, i7, i2, i3, i4);
        }
        if (smTextureImage[i9] == null) {
            return null;
        }
        short[] sArr = smTextureCoordinate[i9];
        int i10 = i8 * 4;
        return new OGLRegion(smTextureImage[i9], sArr[i10], sArr[i10 + 1], sArr[i10 + 2], sArr[i10 + 3]);
    }

    public static void modRefCounters(Animation animation, int i) {
        if (animation == null) {
            return;
        }
        int frameCount = animation.getFrameCount();
        while (true) {
            frameCount--;
            if (frameCount < 0) {
                return;
            }
            if (!animation.isFrameReference(frameCount)) {
                int[][] renderables = animation.getFrame(frameCount).getRenderables();
                int length = renderables.length;
                while (true) {
                    int i2 = length - 1;
                    if (i2 >= 0) {
                        int[] iArr = renderables[i2];
                        int i3 = iArr[0];
                        if (i3 == 1) {
                            int i4 = iArr[3];
                            int i5 = smImageReferences[i4] + i;
                            if (i5 < 0) {
                                i5 = 0;
                            }
                            smImageReferences[i4] = (short) i5;
                            if (smImageIDs[i4] == TRACK_PIXELDATA) {
                            }
                            if (i4 == TRACK_IMAGEINDEX) {
                            }
                        } else if (i3 == 9) {
                            animRefChange(iArr[4], i);
                        } else if (i3 == 10) {
                            int i6 = iArr[2];
                            for (int i7 = 0; i7 < i6; i7++) {
                                animRefChange(iArr[i7 + 3], i);
                            }
                        }
                        length = i2;
                    }
                }
            }
        }
    }

    private static void putImageToCache(OGLRegion oGLRegion, int i, int i2, int i3, int i4, int i5) {
        if (smImageCache == null) {
            smImageCache = new Hashtable();
        }
        smImageCache.put("" + i2 + "." + i3 + "." + i4 + "." + i, oGLRegion);
    }

    public static int readTextureBundleData(IByteArray iByteArray, boolean z) {
        boolean z2 = true;
        try {
            int i = iByteArray.readInt();
            iByteArray.readInt();
            iByteArray.readByte();
            boolean z3 = smBundleType[i] == 1;
            if (z) {
                z3 = true;
            }
            if (z3) {
            }
            byte b = iByteArray.readByte();
            int i2 = iByteArray.readShort();
            smTextureIndexes[i] = new int[i2];
            for (int i3 = 0; i3 < i2; i3++) {
                smTextureIndexes[i][i3] = smTextureCounter;
                readTextureData(iByteArray, smTextureCounter);
                smTextureCounter++;
            }
            if (z3) {
                for (int i4 = 0; i4 < i2; i4++) {
                    if (!FileWrapper.fileExists(ServerBundle.SERVER_FILES_LOCALPATH_PREFIX + BUNDLE_PREFIX + i + FileWrapper.FILE_SEPARATOR + getVersionText(smBundleVersions[i]) + FileWrapper.FILE_SEPARATOR + (i4 + 1) + ".png")) {
                        z2 = false;
                        break;
                    }
                }
            }
            if (z2) {
                smBundleColorDepth[i] = b;
                return i;
            }
            for (int i5 = 0; i5 < i2; i5++) {
                smTextureCoordinate[smTextureIndexes[i][i5]] = null;
            }
            return -1;
        } catch (Exception e) {
            return -1;
        }
    }

    private static void readTextureData(IByteArray iByteArray, int i) {
        try {
            short s = iByteArray.readShort();
            smTextureCoordinate[i] = new short[s * 4];
            for (int i2 = 0; i2 < s; i2++) {
                int i3 = i2 * 4;
                short[] sArr = smTextureCoordinate[i];
                sArr[i3] = iByteArray.readShort();
                sArr[i3 + 1] = iByteArray.readShort();
                sArr[i3 + 2] = iByteArray.readShort();
                sArr[i3 + 3] = iByteArray.readShort();
            }
        } catch (EOFException e) {
        }
    }

    public static void releaseUnreferencedImages() {
        int size = smImages.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            if (smImageReferences[size] == 0 && getImageFromCache(size) != null) {
                if (size == TRACK_IMAGEINDEX) {
                }
                smImages.setElementAt(null, size);
                smImageIDs[size] = -1;
            }
        }
        int length = smTextureImage.length;
        while (true) {
            length--;
            if (length < 0) {
                return;
            }
            if (smTextureImage[length] != null && !isTextureReferenced(length)) {
                OGLTextureManager.unloadTexture(smTextureImage[length]);
                smTextureImage[length] = null;
            }
        }
    }

    public static void resetLoading() {
        smCurrentLoadingStep = 0;
    }

    private static int[] scalePixelBuffer(int[] iArr, int i, int i2, int i3) {
        int scaledValue = getScaledValue(i, i3);
        int scaledValue2 = getScaledValue(i2, i3);
        int[] iArr2 = new int[scaledValue * scaledValue2];
        int i4 = 0;
        int i5 = 0;
        while (i4 < scaledValue2) {
            int i6 = ((i4 * i2) / scaledValue2) * i;
            int i7 = i5;
            int i8 = 0;
            while (i8 < scaledValue) {
                iArr2[i7] = iArr[((i8 * i) / scaledValue) + i6];
                i8++;
                i7++;
            }
            i4++;
            i5 = i7;
        }
        return iArr2;
    }

    public static void setBundleState(int i, int i2) {
        smBundleStates[i] = i2;
    }

    public static void setServerTextureData(int i, int[] iArr) {
        if (smBundleStates[i] != 1) {
            smBundleStates[i] = 0;
        }
    }

    public static void swap(int[] iArr, int i, int i2, int i3) {
        while (true) {
            i3--;
            if (i3 < 0) {
                return;
            }
            int i4 = iArr[i];
            iArr[i] = iArr[i2];
            iArr[i2] = i4;
            i++;
            i2++;
        }
    }

    private static void textureInit() throws IOException {
        DeviceWrapper.checkVGASupport();
        DChocByteArray resourceByteArray = Toolkit.getResourceByteArray("bundle_0/0");
        int i = resourceByteArray.readInt();
        resourceByteArray.readShort();
        short s = resourceByteArray.readShort();
        smBundleStates = new int[i];
        smBundleColorDepth = new byte[i];
        smTextureImage = new OGLTexture[s + 32];
        smTextureCoordinate = new short[s + 32][];
        smTextureIndexes = new int[i][];
        smTextureCounter = 0;
        smBundleType = new byte[i];
        for (int i2 = 0; i2 < i; i2++) {
            smBundleType[i2] = 0;
        }
        DChocByteArray resourceByteArray2 = null;
        try {
            resourceByteArray2 = Toolkit.getResourceByteArray(ResourceIDs.RID_SERVER_BUNDLES);
        } catch (Exception e) {
        }
        int i3 = resourceByteArray2.readInt();
        smBundleVersions = new int[i];
        for (int i4 = 0; i4 < i3; i4++) {
            int i5 = resourceByteArray2.readInt();
            int i6 = resourceByteArray2.readInt();
            resourceByteArray2.readInt();
            smBundleVersions[i5] = i6;
            smBundleVersions[i5] = 1000002;
            smBundleType[i5] = 1;
        }
        for (int i7 = 0; i7 < i; i7++) {
            if (i7 % 50 == 0 && i > 0) {
                com.dchoc.DCiDead.updateLoadingProgress(20 + ((i7 * 65) / i), "Loading bundle " + (i7 + 1) + "/" + i + "...");
            }
            try {
                DChocByteArray resourceByteArray3 = Toolkit.getResourceByteArray(smBundleType[i7] == 0 ? BUNDLE_PREFIX + i7 + "/" + AppEventsConstants.EVENT_PARAM_VALUE_NO : ServerBundle.SERVER_FILES_LOCALPATH_PREFIX + BUNDLE_PREFIX + i7 + FileWrapper.FILE_SEPARATOR + getVersionText(smBundleVersions[i7]) + FileWrapper.FILE_SEPARATOR + AppEventsConstants.EVENT_PARAM_VALUE_NO);
                if (resourceByteArray3 != null) {
                    if (i7 == 0) {
                        resourceByteArray3.readInt();
                        resourceByteArray3.readShort();
                        resourceByteArray3.readShort();
                    }
                    int textureBundleData = readTextureBundleData(resourceByteArray3, false);
                    if (textureBundleData != -1) {
                        smBundleStates[textureBundleData] = 1;
                    }
                }
            } catch (IOException e2) {
            } catch (Exception e3) {
            }
        }
    }

    public static void transformBuffer(int[] iArr, int i, int i2, int i3) {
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
            return;
        }
        if ((i3 & 1) != 0) {
            int i10 = i >> 1;
            while (true) {
                i2--;
                if (i2 < 0) {
                    return;
                }
                int i11 = (i4 + i) - 1;
                int i12 = i4 + i10;
                while (i4 < i12) {
                    int i13 = iArr[i4];
                    iArr[i4] = iArr[i11];
                    iArr[i11] = i13;
                    i11--;
                    i4++;
                }
                i4 += i - i10;
            }
        } else {
            int i14 = (i2 - 1) * i;
            int i15 = (i2 >> 1) * i;
            int i16 = i;
            while (true) {
                i16--;
                if (i16 < 0) {
                    return;
                }
                int i17 = i14 + i16;
                int i18 = i16 + i15;
                int i19 = i16;
                while (i19 < i18) {
                    int i20 = iArr[i19];
                    iArr[i19] = iArr[i17];
                    iArr[i17] = i20;
                    i19 += i;
                    i17 -= i;
                }
            }
        }
    }
}
