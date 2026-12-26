package com.dchoc.menuobject;

import com.dchoc.imagefont.ImageFont;
import com.dchoc.spriteobject.SpriteObject;
import com.dchoc.toolkit.IMenu;
import com.dchoc.toolkit.Statics;
import com.dchoc.toolkit.Toolkit;
import java.util.Vector;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/* JADX INFO: loaded from: classes.dex */
public class MenuObject implements IMenu {
    public static final int ALIGNMENT_BOTTOM = 8;
    public static final int ALIGNMENT_RIGHT = 4;
    private static final int BACKGROUND_GRADIENT_SLIDE_HEIGHT = 1;
    private static final int BORDER_THICKNESS = 4;
    private static final int BOUNDS_HEIGHT = 3;
    private static final int BOUNDS_SIZE = 4;
    private static final int BOUNDS_WIDTH = 2;
    private static final int BOUNDS_X = 0;
    private static final int BOUNDS_Y = 1;
    private static final boolean DEBUG_LAYOUT = false;
    private static final boolean ENABLE_BACKGROUND_GRADIENT = true;
    private static final boolean ENABLE_BORDERS = true;
    private static final boolean ENABLE_DAVINCI_ICONS = true;
    private static final boolean ENABLE_DAVINCI_SCROLL_ARROWS = false;
    private static final boolean ENABLE_EXAMPLE_HORIZONTAL_ARROWS = false;
    private static final boolean ENABLE_EXTENDED_ITEM_PARAMETERS = false;
    private static final boolean ENABLE_IMAGE_ICONS = true;
    private static final boolean ENABLE_INPUT_ITEMS = false;
    private static final boolean ENABLE_ITEM_BLINK = false;
    private static final boolean ENABLE_ITEM_SCROLLING = true;
    private static final boolean ENABLE_ITEM_SPECIFIC_TITLE_BARS = false;
    private static final boolean ENABLE_SLIDER_ITEMS = false;
    private static final boolean ENABLE_SMOOTH_TEXT_SCROLLING = true;
    private static final boolean ENABLE_SUB_MENUS = false;
    private static final boolean ENABLE_TABLE_ITEMS = false;
    private static final boolean ENABLE_TITLE_BARS = true;
    private static final int ENSURE_SCROLL_SCROLLED = 1;
    private static final int ENSURE_SCROLL_STARTED = 0;
    private static final int ENSURE_SCROLL_STOP_AFTER_SCROLLED = 2;
    public static final int EXTENDED_PARAMETER_DEFAULT = -1;
    private static final int HORIZONTAL_SCROLLING_DELAY = 40;
    private static final int HORIZONTAL_SCROLLING_TURNOVER_DELAY = 2000;
    private static final int INPUT_CURSOR_BLINK_DURATION = 1000;
    private static final int INPUT_KEY_VARIATION_DELAY = 750;
    private static final int INVALID_DRAWING_COORDINATE = Integer.MAX_VALUE;
    private static final int INVALID_ITEM_INDEX = -1;
    public static final int ITEM_ICON_INDEX_LOCKED = 2;
    public static final int ITEM_ICON_INDEX_NOT_SELECTED = 0;
    public static final int ITEM_ICON_INDEX_SELECTED = 1;
    public static final int ITEM_ICON_INDEX_SETTING_OFF = 3;
    private static final int ITEM_INDEX_TITLE_BAR = -2;
    public static final int ITEM_STATE_LOCKED = 1;
    public static final int ITEM_STATE_NORMAL = 0;
    private static final int ITEM_TYPE_INPUT_BOX = 3;
    private static final int ITEM_TYPE_SLIDER = 4;
    private static final int ITEM_TYPE_SUB_MENU = 7;
    private static final int ITEM_TYPE_SWITCH = 5;
    private static final int ITEM_TYPE_TABLE = 6;
    private static final int ITEM_X_MARGIN = 8;
    private static final int ITEM_Y_MARGIN = 6;
    private static final int LINE_VISIBLE_TIME = 2000;
    public static final int SCREEN_TYPE_EXAMPLE_HORIZONTAL_ARROWS = 100;
    public static final int SCREEN_TYPE_MENU_COMBINER = 3;
    private static final int SCROLLING_DIRECTION_LEFT = 0;
    private static final int SCROLLING_DIRECTION_RIGHT = 1;
    private static final int SCROLLING_EVENT_DOWN = 1;
    private static final int SCROLLING_EVENT_NONE = 0;
    private static final int SCROLLING_EVENT_UP = 2;
    private static final int SCROLL_ANIMATION_INDEX_CLICKED = 1;
    private static final int SCROLL_ANIMATION_INDEX_NORMAL = 0;
    private static final int SCROLL_ANIMATION_INDEX_PRESSED = 2;
    private static final int SLIDER_SECTION_WIDTH = 12;
    public static final int STYLE_BLANK = 1;
    public static final int STYLE_BOX = 4;
    public static final int STYLE_BOX_EMBEDDED_TITLE_BAR = 5;
    public static final int STYLE_DEFAULT = 2;
    public static final int STYLE_FULL_SCREEN = 3;
    public static final int STYLE_SUB_MENU = 6;
    public static final int STYLE_SUB_MENU_BORDERS = 7;
    public static final int STYLE_TRANSPARENT = 2;
    private static final int TABLE_CELL_X_BORDER = 4;
    public static final int TABLE_COLUMN_WEIGHT_COMPACT = -1;
    private static final int TEXT_LINE_Y_MARGIN = 2;
    private static final int TITLE_BAR_GRADIENT_SLIDE_HEIGHT = 2;
    private static final boolean USE_VERTICAL_INPUT_CURSOR = true;
    private static final int VERTICAL_SCROLLING_LINE_DELAY = 300;
    private static SpriteObject mScrollDownAnimations;
    private static SpriteObject mScrollUpAnimations;
    private static ImageFont smDefaultSelectionFont;
    private static ImageFont smDefaultTextFont;
    private static ImageFont smDefaultTitleBarFont;
    private static boolean smDisableArrowUpdate;
    private static Vector smLineVector;
    private static int smScrollArrowDownSpace;
    private static int smScrollArrowLeftSpace;
    private static int smScrollArrowRightSpace;
    private static int smScrollArrowUpSpace;
    private static SpriteObject smScrollDownAnimations;
    private static Image smScrollImage;
    private static SpriteObject smScrollLeftAnimations;
    private static SpriteObject smScrollRightAnimations;
    private static SpriteObject smScrollUpAnimations;
    private static ImageFont smSplitStringFont;
    private int mBackgroundColor;
    private int mBackgroundGradientColor;
    private int mBlinkingTimer;
    private int mCurrentPage;
    private boolean mEnableBackground;
    private boolean mEnableBorders;
    private int mEnsureScrollOnce;
    private boolean mHasSeveralSubMenus;
    private boolean mHasTitleBar;
    private int mHeight;
    private int mInputBoxHeight;
    private char[] mInputChars;
    private int mInputCursorBlinkTimer;
    private boolean mInputEditing;
    private int[] mInputItemMappingTypes;
    private StringBuffer[] mInputItemTexts;
    private int mInputKeyVariation;
    private int mInputKeyVariationTimer;
    private boolean mInputKeyVariationTimerShouldDecrease;
    private int mInputPreviousKey;
    private int mInputTextPosition;
    private int mItemAlignment;
    private int[] mItemAlignments;
    private int mItemAreaHeight;
    private int mItemAreaWidth;
    private int mItemAreaX;
    private int mItemAreaY;
    private int[][] mItemBlinkSequence;
    private int[] mItemBounds;
    private int[] mItemCornerRows;
    private int[] mItemEvents;
    private ImageFont[] mItemFont;
    private Image[][] mItemIcons;
    private int[] mItemImageAreaWidths;
    private int[] mItemMargins;
    private String[] mItemSourceTexts;
    private SpriteObject[] mItemSprites;
    private int[] mItemStates;
    private int[] mItemTextAreaWidths;
    private String[][] mItemTexts;
    private String[] mItemTitleBarSourceTexts;
    private String[][] mItemTitleBarTexts;
    private int[] mItemTypes;
    private int mLastDrawX;
    private int mLastDrawY;
    private boolean mLooseItemAreaAlignment;
    private int mMaxItemCount;
    private boolean mNewMenuEventAvailable;
    private int[] mPageBreaks;
    private int mPageHeight;
    private int mScreenMaxHeight;
    private int mScreenMaxWidth;
    private int mScreenMinX;
    private int mScreenMinY;
    private int mScreenSoftkeyAreaHeight;
    private int mScreenType;
    private int mScreenXMargin;
    private int mScreenYMargin;
    private int mScrollArrowDownY;
    private int mScrollArrowUpY;
    private int mScrollArrowX;
    private int mScrollingAreaHeight;
    private int mScrollingEvent;
    private int mScrollingTimer;
    private int mSelectedIndex;
    private int mSelectedItemBackgroundColor;
    private int mSelectedItemScrollingDirection;
    private int mSelectedItemScrollingOffset;
    private int mSelectedItemUpdateTimer;
    private int mSelectedItemVisibleLine;
    private ImageFont mSelectionFont;
    private int mSelectionFontHeight;
    private int mSelectionItemHeight;
    private int mSelectionItemsPerScreen;
    private boolean mSeparateTitleBarBackground;
    private int[] mSettingItemImageAreaWidths;
    private int[] mSettingItemTextAreaWidths;
    private int[] mSettingItemValueCounts;
    private int[] mSettingItemValues;
    private int mStyle;
    private MenuObject[] mSubMenus;
    private Image[][] mSwitchItemIcons;
    private SpriteObject[] mSwitchItemSprites;
    private String[][] mSwitchItemTexts;
    private int[][] mTableItemColumnAlignments;
    private int[][] mTableItemColumnWeights;
    private int[][] mTableItemColumnWidths;
    private Image[][] mTableItemIcons;
    private int[][] mTableItemRowHeights;
    private String[][] mTableItemSourceTexts;
    private SpriteObject[][] mTableItemSprites;
    private String[][][] mTableItemTexts;
    private int mTemporaryScrollingDirection;
    private int mTemporaryScrollingOffset;
    private int mTemporaryUpdateTimer;
    private int mTemporaryVisibleLine;
    private ImageFont mTextFont;
    private int mTextFontHeight;
    private int mTitleBarAlignment;
    private int mTitleBarBackgroundColor;
    private int mTitleBarBackgroundGradientColor;
    private ImageFont mTitleBarFont;
    private int mTitleBarFontHeight;
    private int mTitleBarHeight;
    private Image mTitleBarImage;
    private int mTitleBarImageAreaWidth;
    private int mTitleBarScrollingDirection;
    private int mTitleBarScrollingOffset;
    private String mTitleBarSourceText;
    private SpriteObject mTitleBarSprite;
    private String[] mTitleBarText;
    private int mTitleBarTextAreaWidth;
    private int mTitleBarUpdateTimer;
    private int mTitleBarVisibleLine;
    private int mTitleBarX;
    private boolean mTitleBarsOnTop;
    private int mVerticalScrollingOffset;
    private int mWidth;
    private int mX;
    private int mY;
    private final int[] mLastMenuEvent = new int[2];
    private final int[] mSoftKeys = new int[2];

    /* JADX WARN: Code duplicated, block: B:131:0x0291  */
    private void calculateItemLayout(boolean z) {
        int i;
        int iMax;
        int iMax2;
        boolean z2;
        if (this.mHasTitleBar) {
            i = this.mTitleBarHeight;
            if (this.mTitleBarsOnTop) {
                i += this.mScreenYMargin;
            }
        } else {
            i = this.mScreenYMargin;
        }
        this.mItemAreaY = i;
        int i2 = (this.mScreenMinY + this.mScreenMaxHeight) - this.mScreenSoftkeyAreaHeight;
        int i3 = this.mHeight;
        int iMin = Math.min((i3 - this.mItemAreaY) - this.mScreenYMargin, i2 - this.mItemAreaY);
        int iMin2 = (Math.min((i3 - this.mScreenYMargin) - smScrollArrowDownSpace, i2) - this.mItemAreaY) - smScrollArrowUpSpace;
        int i4 = 0;
        int i5 = 0;
        boolean z3 = false;
        if (this.mScreenType == 0) {
            for (int i6 = 0; i6 < this.mMaxItemCount; i6++) {
                int itemXMargin = getItemXMargin(i6);
                Image[] imageArr = this.mItemIcons[i6];
                if (imageArr != null) {
                    iMax = i4;
                    iMax2 = i5;
                    for (int i7 = 0; i7 < imageArr.length; i7++) {
                        if (imageArr[i7] != null) {
                            iMax = Math.max(iMax, imageArr[i7].getWidth() + (itemXMargin << 1));
                            iMax2 = Math.max(iMax2, imageArr[i7].getHeight() + 12);
                        }
                    }
                } else {
                    iMax = i4;
                    iMax2 = i5;
                }
                SpriteObject spriteObject = this.mItemSprites[i6];
                if (spriteObject != null) {
                    for (int i8 = 0; i8 < spriteObject.getAnimationCount(); i8++) {
                        spriteObject.setAnimation(i8, -2, true);
                        iMax = Math.max(iMax, spriteObject.getWidth() + (itemXMargin << 1));
                        iMax2 = Math.max(iMax2, spriteObject.getHeight() + 12);
                    }
                }
                int i9 = iMax2;
                i4 = iMax;
                int iMax3 = i9;
                z3 = z3 || this.mItemTypes[i6] == 5;
                if (this.mItemTypes[i6] == 5) {
                    Image[] imageArr2 = this.mSwitchItemIcons[i6];
                    if (imageArr2 != null) {
                        for (int i10 = 0; i10 < imageArr2.length; i10++) {
                            if (imageArr2[i10] != null) {
                                iMax3 = Math.max(iMax3, imageArr2[i10].getHeight() + 12);
                            }
                        }
                    }
                    SpriteObject spriteObject2 = this.mSwitchItemSprites[i6];
                    if (spriteObject2 != null) {
                        for (int i11 = 0; i11 < spriteObject2.getAnimationCount(); i11++) {
                            spriteObject2.setAnimation(i11, -2, true);
                            iMax3 = Math.max(iMax3, spriteObject2.getHeight() + 12);
                        }
                    }
                }
                i5 = iMax3;
            }
        } else if (this.mScreenType == 1) {
        }
        this.mItemBounds = new int[this.mMaxItemCount * 4];
        this.mItemImageAreaWidths = new int[this.mMaxItemCount];
        this.mItemTextAreaWidths = new int[this.mMaxItemCount];
        if (this.mScreenType == 1) {
            this.mItemCornerRows = new int[this.mMaxItemCount];
        }
        if (z3) {
            this.mSettingItemImageAreaWidths = new int[this.mMaxItemCount];
            this.mSettingItemTextAreaWidths = new int[this.mMaxItemCount];
        }
        if (this.mScreenType == 0) {
            this.mSelectionItemHeight = Math.max(i5, this.mSelectionFontHeight + 12);
            if (this.mItemFont != null) {
                for (int i12 = 0; i12 < this.mMaxItemCount; i12++) {
                    if (this.mItemFont[i12] != null) {
                        this.mSelectionItemHeight = Math.max(this.mSelectionItemHeight, this.mItemFont[i12].getHeight() + 12);
                    }
                }
            }
        }
        calculateItemSizes(i4, i5, z);
        for (int i13 = 0; i13 < this.mMaxItemCount; i13++) {
            if ((getItemAlignment(i13) & 1) != 0) {
                this.mItemBounds[(i13 * 4) + 0] = (this.mItemAreaWidth - this.mItemBounds[(i13 * 4) + 2]) >> 1;
            } else if ((getItemAlignment(i13) & 4) != 0) {
                this.mItemBounds[(i13 * 4) + 0] = this.mItemAreaWidth - this.mItemBounds[(i13 * 4) + 2];
            }
        }
        boolean z4 = false;
        while (true) {
            if (z4) {
                this.mItemAreaY = smScrollArrowUpSpace + i;
                this.mItemAreaHeight = iMin2;
                this.mScrollArrowX = this.mWidth >> 1;
                this.mScrollArrowUpY = (this.mItemAreaY - smScrollArrowUpSpace) + (smScrollArrowUpSpace >> 1);
                this.mScrollArrowDownY = this.mItemAreaY + this.mItemAreaHeight + (smScrollArrowDownSpace >> 1);
            } else {
                this.mItemAreaHeight = iMin;
            }
            if (this.mScreenType == 1) {
                this.mItemAreaY += 6;
                this.mItemAreaHeight -= 12;
                if (!z) {
                    int i14 = this.mMaxItemCount;
                    boolean z5 = false;
                    while (true) {
                        int i15 = i14 - 1;
                        if (i15 < 0) {
                            break;
                        }
                        z5 = z5 || this.mItemTexts[i15] != null;
                        i14 = i15;
                    }
                    if (z5) {
                        int i16 = this.mTextFontHeight + 2;
                        this.mItemAreaY += (this.mItemAreaHeight % i16) >> 1;
                        this.mItemAreaHeight = i16 * (this.mItemAreaHeight / i16);
                    }
                }
            }
            int i17 = 0;
            for (int i18 = 0; i18 < this.mMaxItemCount; i18++) {
                this.mItemBounds[(i18 * 4) + 1] = i17;
                i17 += this.mItemBounds[(i18 * 4) + 3];
                if (this.mScreenType == 1 && i17 != 0) {
                    i17 = (((i17 - 1) / (this.mTextFontHeight + 2)) + 1) * (this.mTextFontHeight + 2);
                }
            }
            if (this.mMaxItemCount > 0) {
                this.mScrollingAreaHeight = this.mItemBounds[((this.mMaxItemCount - 1) * 4) + 1] + this.mItemBounds[((this.mMaxItemCount - 1) * 4) + 3];
            }
            if (z4) {
                z2 = false;
            } else if (this.mScrollingAreaHeight > this.mItemAreaHeight) {
                z2 = true;
            } else if (!this.mLooseItemAreaAlignment) {
                z2 = z4;
            } else if (this.mScreenType == 0 && iMin2 / this.mSelectionItemHeight >= 3) {
                z2 = true;
            } else if (this.mScreenType != 1 || iMin2 / (this.mTextFontHeight + 2) < 3) {
                z2 = z4;
            } else {
                z2 = true;
            }
            if (!z2) {
                return;
            } else {
                z4 = z2;
            }
        }
    }

    private void calculateItemSizes(int i, int i2, boolean z) {
        int i3;
        String[] strArrSplitString;
        for (int i4 = 0; i4 < this.mMaxItemCount; i4++) {
            ImageFont menuItemFont = getMenuItemFont(i4);
            int height = menuItemFont.getHeight();
            int itemXMargin = getItemXMargin(i4);
            int width = 0;
            int iMax = 0;
            if (this.mScreenType == 0) {
                iMax = i2;
                width = i;
            } else if (this.mItemIcons[i4] != null) {
                width = (itemXMargin << 1) + this.mItemIcons[i4][0].getWidth();
                iMax = this.mItemIcons[i4][0].getHeight();
            } else if (this.mItemSprites[i4] != null) {
                width = (itemXMargin << 1) + this.mItemSprites[i4].getWidth();
                iMax = this.mItemSprites[i4].getHeight();
            }
            this.mItemImageAreaWidths[i4] = width;
            if (this.mItemTypes[i4] == 5) {
                int iMax2 = 0;
                Image[] imageArr = this.mSwitchItemIcons[i4];
                if (imageArr != null) {
                    for (int i5 = 0; i5 < imageArr.length; i5++) {
                        if (imageArr[i5] != null) {
                            iMax2 = Math.max(iMax2, imageArr[i5].getWidth() + (itemXMargin << 1));
                        }
                    }
                }
                SpriteObject spriteObject = this.mSwitchItemSprites[i4];
                if (spriteObject != null) {
                    for (int i6 = 0; i6 < spriteObject.getAnimationCount(); i6++) {
                        spriteObject.setAnimation(i6, -2, true);
                        iMax2 = Math.max(iMax2, spriteObject.getWidth() + (itemXMargin << 1));
                    }
                }
                this.mSettingItemImageAreaWidths[i4] = iMax2;
                int iMax3 = 0;
                if (this.mSwitchItemTexts[i4] != null) {
                    for (int i7 = 0; i7 < this.mSwitchItemTexts[i4].length; i7++) {
                        String str = this.mSwitchItemTexts[i4][i7];
                        if (str != null) {
                            iMax3 = Math.max(iMax3, menuItemFont.stringWidth(str));
                        }
                    }
                    iMax3 += itemXMargin << 1;
                }
                this.mSettingItemTextAreaWidths[i4] = iMax3;
                i3 = iMax2 + iMax3 + 0;
            } else {
                i3 = 0;
            }
            int width2 = 0;
            int height2 = 0;
            if (this.mScreenType == 1) {
                if (this.mItemIcons[i4] != null) {
                    width2 = (itemXMargin << 1) + this.mItemIcons[i4][0].getWidth();
                    height2 = ((this.mItemIcons[i4][0].getHeight() - 1) / (this.mTextFontHeight + 2)) + 1;
                } else if (this.mItemSprites[i4] != null) {
                    width2 = (itemXMargin << 1) + this.mItemSprites[i4].getWidth();
                    height2 = ((this.mItemSprites[i4].getHeight() - 1) / (this.mTextFontHeight + 2)) + 1;
                }
                this.mItemCornerRows[i4] = height2;
            } else if (this.mScreenType == 0) {
                i3 += width;
            }
            String[] strArr = this.mItemTexts[i4];
            String str2 = this.mItemSourceTexts[i4];
            if (str2 == null) {
                strArrSplitString = strArr;
            } else if (this.mScreenType != 0) {
                smSplitStringFont = this.mScreenType == 0 ? menuItemFont : this.mTextFont;
                strArrSplitString = splitString(str2, (this.mItemAreaWidth - (itemXMargin << 1)) - i3, width2, height2);
            } else {
                strArrSplitString = new String[]{str2};
            }
            if (strArrSplitString != null) {
                ImageFont imageFont = this.mTextFont;
                if (this.mScreenType != 0) {
                    menuItemFont = imageFont;
                }
                int iMax4 = 0;
                for (int i8 = 0; i8 < strArrSplitString.length; i8++) {
                    int iStringWidth = menuItemFont.stringWidth(strArrSplitString[i8]);
                    if (i8 < height2) {
                        iStringWidth += width2;
                    }
                    iMax4 = Math.max(iMax4, iStringWidth);
                }
                this.mItemTextAreaWidths[i4] = Math.min(iMax4, (this.mItemAreaWidth - i3) - (itemXMargin << 1)) + (itemXMargin << 1);
                int i9 = this.mItemTextAreaWidths[i4] + i3;
                iMax = Math.max(iMax, this.mScreenType != 0 ? (this.mTextFontHeight * strArrSplitString.length) + (strArrSplitString.length * 2) : height + 12);
                if (!z) {
                    this.mItemSourceTexts[i4] = null;
                }
                this.mItemTexts[i4] = strArrSplitString;
                i3 = i9;
            } else if (this.mItemIcons[i4] == null && this.mItemSprites[i4] == null) {
                iMax = 0;
            }
            int i10 = (this.mScreenType == 1 && strArrSplitString == null) ? i3 + width : i3;
            if (!z && this.mItemTypes[i4] == 5) {
                i10 = this.mItemAreaWidth;
            }
            if (this.mScreenType == 0 && iMax > 0) {
                iMax = this.mSelectionItemHeight;
            }
            this.mItemBounds[(i4 * 4) + 2] = i10;
            this.mItemBounds[(i4 * 4) + 3] = iMax;
        }
    }

    private void calculateTableItemLayout(int i, boolean z) {
        int i2;
        int iMax;
        int i3;
        int itemXMargin = getItemXMargin(i);
        int i4 = this.mItemAreaWidth - (itemXMargin << 1);
        int[] iArr = this.mTableItemColumnWeights[i];
        int length = iArr.length;
        int length2 = 0;
        if (this.mTableItemSourceTexts[i] != null) {
            length2 = this.mTableItemSourceTexts[i].length;
        } else if (this.mTableItemIcons[i] != null) {
            length2 = this.mTableItemIcons[i].length;
        } else if (this.mTableItemSprites[i] != null) {
            length2 = this.mTableItemSprites[i].length;
        }
        int i5 = length2 / length;
        int[] iArr2 = new int[length];
        int[] iArr3 = new int[i5];
        String[][] strArr = new String[length2][];
        this.mTableItemColumnWidths[i] = iArr2;
        this.mTableItemRowHeights[i] = iArr3;
        this.mTableItemTexts[i] = strArr;
        int i6 = 0;
        int i7 = i4;
        while (i6 < length) {
            if (iArr[i6] == -1) {
                int iMax2 = 0;
                for (int i8 = i6; i8 < length2; i8 += length) {
                    if (this.mTableItemSourceTexts[i] != null && this.mTableItemSourceTexts[i][i8] != null) {
                        String str = this.mTableItemSourceTexts[i][i8];
                        iMax2 = Math.max(iMax2, this.mTextFont.stringWidth(str));
                        strArr[i8] = new String[]{str};
                    }
                    if (this.mTableItemIcons[i] != null && this.mTableItemIcons[i][i8] != null) {
                        iMax2 = Math.max(iMax2, this.mTableItemIcons[i][i8].getWidth());
                    }
                    if (this.mTableItemSprites[i] != null && this.mTableItemSprites[i][i8] != null) {
                        iMax2 = Math.max(iMax2, this.mTableItemSprites[i][i8].getWidth());
                    }
                }
                int i9 = iMax2 + 8;
                iArr2[i6] = i9;
                i3 = i7 - i9;
            } else {
                i3 = i7;
            }
            i6++;
            i7 = i3;
        }
        for (int i10 = 0; i10 < length; i10++) {
            if (iArr[i10] != -1) {
                iArr2[i10] = (iArr[i10] * i7) / 100;
            }
        }
        int i11 = i4;
        for (int i12 = 0; i12 < length; i12++) {
            i11 -= iArr2[i12];
        }
        int i13 = length - 1;
        iArr2[i13] = i11 + iArr2[i13];
        int i14 = 0;
        int i15 = 0;
        int i16 = 0;
        while (i16 < i5) {
            int iMax3 = 0;
            int i17 = 0;
            while (i17 < length) {
                if (iArr[i17] != -1) {
                    int i18 = iArr2[i17] - 8;
                    if (this.mTableItemSourceTexts[i] != null && this.mTableItemSourceTexts[i][i14] != null) {
                        this.mTableItemTexts[i][i14] = splitString(this.mTableItemSourceTexts[i][i14], this.mTextFont, i18);
                    }
                }
                if (this.mTableItemSprites[i] != null && this.mTableItemSprites[i][i14] != null) {
                    iMax3 = Math.max(iMax3, this.mTableItemSprites[i][i14].getHeight());
                } else if (this.mTableItemIcons[i] != null && this.mTableItemIcons[i][i14] != null) {
                    iMax3 = Math.max(iMax3, this.mTableItemIcons[i][i14].getHeight());
                } else if (this.mTableItemSourceTexts[i] != null && this.mTableItemSourceTexts[i][i14] != null) {
                    iMax3 = Math.max(iMax3, this.mTableItemTexts[i][i14].length * this.mTextFontHeight);
                }
                i17++;
                i14++;
            }
            int i19 = ((((iMax3 + 2) - 1) / (this.mTextFontHeight + 2)) + 1) * (this.mTextFontHeight + 2);
            iArr3[i16] = i19;
            i16++;
            i15 += i19;
        }
        if (z) {
            int i20 = 0;
            int i21 = 0;
            int i22 = 0;
            while (i22 < length) {
                if (iArr[i22] != -1) {
                    int iMax4 = 0;
                    int i23 = i21;
                    for (int i24 = 0; i24 < i5; i24++) {
                        if (this.mTableItemSprites[i] != null && this.mTableItemSprites[i][i23] != null) {
                            iMax4 = Math.max(iMax4, this.mTableItemSprites[i][i23].getWidth());
                        } else if (this.mTableItemIcons[i] != null && this.mTableItemIcons[i][i23] != null) {
                            iMax4 = Math.max(iMax4, this.mTableItemIcons[i][i23].getWidth());
                        } else if (this.mTableItemTexts[i] != null && this.mTableItemTexts[i][i23] != null) {
                            for (String str2 : this.mTableItemTexts[i][i23]) {
                                iMax4 = Math.max(iMax4, this.mTextFont.stringWidth(str2));
                            }
                        }
                        i23++;
                    }
                    iMax = Math.max(i20, ((((iMax4 + 8) * 100) + iArr[i22]) - 1) / iArr[i22]);
                    i21 = i23;
                } else {
                    iMax = i20;
                }
                i22++;
                i20 = iMax;
            }
            int i25 = 0;
            int i26 = i20;
            for (int i27 = 0; i27 < length; i27++) {
                if (iArr[i27] != -1) {
                    iArr2[i27] = (iArr[i27] * i20) / 100;
                    i26 -= iArr2[i27];
                }
                i25 += iArr2[i27];
            }
            int i28 = length - 1;
            iArr2[i28] = iArr2[i28] + i26;
            i2 = i26 + i25;
        } else {
            i2 = i4;
        }
        if (!z) {
            this.mTableItemSourceTexts[i] = null;
        }
        this.mItemBounds[(i * 4) + 2] = i2 + (itemXMargin << 1);
        this.mItemBounds[(i * 4) + 3] = i15;
    }

    private void calculateTitleBarLayout(boolean z) {
        int height;
        int width;
        boolean z2;
        int iMax;
        if (!this.mHasTitleBar) {
            this.mTitleBarHeight = 0;
            return;
        }
        if (this.mTitleBarImage != null) {
            width = this.mTitleBarImage.getWidth() + 16;
            height = this.mTitleBarImage.getHeight();
        } else {
            height = 0;
            width = 0;
        }
        if (this.mTitleBarSprite != null) {
            width = this.mTitleBarSprite.getWidth() + 16;
            height = this.mTitleBarSprite.getHeight();
        }
        this.mTitleBarImageAreaWidth = width;
        this.mTitleBarHeight = Math.max(this.mTitleBarFontHeight, height) + 12;
        int i = this.mTitleBarsOnTop ? this.mScreenMaxWidth : this.mWidth;
        int i2 = (i - 16) - width;
        if (this.mTitleBarSourceText != null) {
            this.mTitleBarText = new String[]{this.mTitleBarSourceText};
        }
        if (this.mTitleBarText != null) {
            iMax = 0;
            for (int i3 = 0; i3 < this.mTitleBarText.length; i3++) {
                iMax = Math.max(iMax, this.mTitleBarFont.stringWidth(this.mTitleBarText[i3]));
            }
            if (!z) {
                this.mTitleBarSourceText = null;
            }
            z2 = true;
        } else {
            z2 = false;
            iMax = 0;
        }
        if (z2) {
            this.mTitleBarTextAreaWidth = Math.min(iMax, (i - width) - 16) + 16;
            width += this.mTitleBarTextAreaWidth;
        } else {
            this.mTitleBarTextAreaWidth = 0;
        }
        this.mTitleBarX = 0;
        if ((this.mTitleBarAlignment & 1) != 0) {
            this.mTitleBarX = (i - width) >> 1;
        } else if ((this.mTitleBarAlignment & 4) != 0) {
            this.mTitleBarX = i - width;
        }
    }

    private void drawBackground(Graphics graphics, int i, int i2, int i3, int i4) {
        drawGradientRect(graphics, i, i2, i3, i4, this.mBackgroundColor, this.mBackgroundGradientColor, 1);
    }

    private void drawBorders(Graphics graphics, int i, int i2, int i3, int i4) {
        int clipX = graphics.getClipX();
        int clipY = graphics.getClipY();
        int clipWidth = graphics.getClipWidth();
        int clipHeight = graphics.getClipHeight();
        graphics.setClip(i, i2, i3, i4);
        graphics.setColor(255);
        graphics.drawRect(i, i2, i3 - 1, i4 - 1);
        graphics.drawRect(i + 1, i2 + 1, i3 - 3, i4 - 3);
        graphics.drawRect(i + 3, i2 + 3, i3 - 7, i4 - 7);
        graphics.setColor(this.mBackgroundColor);
        graphics.drawRect(i + 2, i2 + 2, i3 - 5, i4 - 5);
        graphics.setClip(clipX, clipY, clipWidth, clipHeight);
    }

    private void drawExampleHorizontalArrowsScreen(Graphics graphics, int i, int i2) {
    }

    public static void drawGradientRect(Graphics graphics, int i, int i2, int i3, int i4, int i5, int i6, int i7) {
        if (i5 == i6) {
            graphics.setColor(i5);
            graphics.fillRect(i, i2, i3, i4);
            return;
        }
        int i8 = (16711680 & i5) >> 16;
        int i9 = (65280 & i5) >> 8;
        int i10 = i5 & 255;
        int i11 = ((16711680 & i6) >> 16) - i8;
        int i12 = ((65280 & i6) >> 8) - i9;
        int i13 = (i6 & 255) - i10;
        int i14 = i7;
        for (int i15 = 0; i15 < i4; i15 += i14) {
            if (i15 + i14 > i4) {
                i14 = i4 - i15;
            }
            graphics.setColor(((i15 * i11) / (i4 - 1)) + i8, ((i15 * i12) / (i4 - 1)) + i9, ((i15 * i13) / (i4 - 1)) + i10);
            graphics.fillRect(i, i2 + i15, i3, i14);
        }
    }

    private void drawInput(Graphics graphics, int i, int i2, int i3, int i4, int i5) {
    }

    private void drawItem(Graphics graphics, int i, int i2, int i3, int i4, int i5, int i6) {
        int i7;
        int i8;
        getItemXMargin(i);
        int i9 = this.mItemTextAreaWidths[i];
        int i10 = this.mItemImageAreaWidths[i];
        if (this.mScreenType == 1 && i9 > 0) {
            i10 = 0;
        } else if (this.mScreenType == 0 && i == this.mSelectedIndex) {
            graphics.setColor(this.mSelectedItemBackgroundColor);
            graphics.fillRect(this.mItemAreaX + i6, i3, this.mItemAreaWidth, i5);
        }
        int i11 = i2 + i10;
        if ((getItemAlignment(i) & 4) == 0) {
            i7 = i11;
            i8 = i2;
        } else if (this.mScreenType == 0) {
            int i12 = ((i2 + i4) - i9) - i10;
            i8 = i12 + i9;
            i7 = i12;
        } else {
            i8 = (i2 + i4) - this.mItemImageAreaWidths[i];
            i7 = i2;
        }
        drawItemIcon(graphics, i, i8, i3, this.mItemImageAreaWidths[i], i5);
        drawItemText(graphics, i, i7, i3, i9, i5);
        if (this.mItemTypes[i] == 5) {
            drawSwitch(graphics, i, i2, i3, i4, i5);
        }
    }

    private void drawItemIcon(Graphics graphics, int i, int i2, int i3, int i4, int i5) {
        int i6;
        Image image;
        int height;
        int i7;
        boolean z = i == -2;
        int clipX = 0;
        int clipY = 0;
        int clipWidth = 0;
        int clipHeight = 0;
        if (z) {
            clipX = graphics.getClipX();
            clipY = graphics.getClipY();
            clipWidth = graphics.getClipWidth();
            clipHeight = graphics.getClipHeight();
            graphics.setClip(0, 0, Toolkit.getScreenWidth(), Toolkit.getScreenHeight());
        }
        int i8 = clipWidth;
        int i9 = clipY;
        int i10 = clipX;
        int i11 = clipHeight;
        if (z || this.mScreenType == 1) {
            i6 = 0;
        } else {
            if (this.mItemStates[i] == 0) {
                i7 = this.mSelectedIndex == i ? 1 : 0;
            } else {
                i7 = 2;
            }
            i6 = (this.mItemTypes[i] == 5 && this.mSettingItemValues[i] == 0) ? 3 : i7;
        }
        if (z) {
            image = this.mTitleBarImage;
        } else {
            image = this.mItemIcons[i] != null ? this.mItemIcons[i][i6] : null;
        }
        if (image != null) {
            int width = i2 + ((i4 - image.getWidth()) >> 1);
            if (z || this.mScreenType == 0) {
                height = ((i5 - image.getHeight()) >> 1) + i3;
            } else if (this.mItemTexts[i] == null || this.mItemTexts[i].length <= this.mItemCornerRows[i]) {
                height = i3;
            } else {
                int i12 = (this.mItemCornerRows[i] * (this.mTextFontHeight + 2)) - 2;
                if (image.getHeight() > i12) {
                    i12 += 2;
                }
                height = ((i12 - image.getHeight()) >> 1) + i3;
            }
            graphics.drawImage(image, width, height, 20);
        }
        SpriteObject spriteObject = z ? this.mTitleBarSprite : this.mItemSprites[i];
        if (spriteObject != null) {
            if (i6 != spriteObject.getCurrentAnimationIndex()) {
                spriteObject.setAnimation(i6, -2, true);
            }
            int width2 = i2 + ((i4 - spriteObject.getWidth()) >> 1);
            if (z || this.mScreenType == 0) {
                i3 += (i5 - spriteObject.getHeight()) >> 1;
            } else if (this.mItemTexts[i] != null && this.mItemTexts[i].length > this.mItemCornerRows[i]) {
                int i13 = (this.mItemCornerRows[i] * (this.mTextFontHeight + 2)) - 2;
                if (spriteObject.getHeight() > i13) {
                    i13 += 2;
                }
                i3 += (i13 - spriteObject.getHeight()) >> 1;
            }
            spriteObject.draw(spriteObject.getPivotX() + width2, spriteObject.getPivotY() + i3);
        }
        if (z) {
            graphics.setClip(i10, i9, i8, i11);
        }
    }

    private void drawItemText(Graphics graphics, int i, int i2, int i3, int i4, int i5) {
        String[] strArr;
        int i6;
        ImageFont imageFont;
        int height;
        int iStringWidth;
        if (i == -2) {
            strArr = this.mTitleBarText;
            i6 = 8;
        } else {
            int itemXMargin = getItemXMargin(i);
            strArr = this.mItemTexts[i];
            i6 = itemXMargin;
        }
        if (strArr != null) {
            int iMin = i2 + i6;
            int i7 = this.mTextFontHeight;
            ImageFont imageFont2 = this.mTextFont;
            if (i == -2) {
                int i8 = this.mTitleBarFontHeight;
                imageFont = this.mTitleBarFont;
                height = i8;
            } else if (this.mScreenType != 0) {
                imageFont = imageFont2;
                height = i7;
            } else {
                ImageFont menuItemFont = getMenuItemFont(i);
                imageFont = menuItemFont;
                height = menuItemFont.getHeight();
            }
            if (i == -2 || this.mScreenType != 1) {
                int i9 = i3 + ((i5 - height) >> 1);
                int iStringWidth2 = imageFont.stringWidth(strArr[0]);
                boolean z = iStringWidth2 <= i4 - (i6 * 2);
                int clipX = graphics.getClipX();
                int clipY = graphics.getClipY();
                int clipWidth = graphics.getClipWidth();
                int clipHeight = graphics.getClipHeight();
                if (!z) {
                    int iMax = Math.max(clipX, iMin);
                    int iMax2 = Math.max(clipY, i3);
                    graphics.setClip(iMax, iMax2, Math.max(iMax, Math.min(clipX + clipWidth, (i4 - (i6 * 2)) + iMin)) - iMax, Math.max(iMax2, Math.min(clipY + clipHeight, i3 + i5)) - iMax2);
                    if (i == -2) {
                        if (this.mTitleBarScrollingOffset >= 0) {
                            iMin -= Math.min(iStringWidth2 - (this.mTitleBarTextAreaWidth - (i6 << 1)), this.mTitleBarScrollingOffset);
                        }
                    } else if (i == this.mSelectedIndex && this.mSelectedItemScrollingOffset >= 0) {
                        iMin -= Math.min(iStringWidth2 - (this.mItemTextAreaWidths[i] - (i6 << 1)), this.mSelectedItemScrollingOffset);
                    }
                }
                imageFont.drawString(strArr[0], iMin, i9, 20);
                graphics.setClip(clipX, clipY, clipWidth, clipHeight);
                return;
            }
            int i10 = height + 2;
            int clipY2 = graphics.getClipY();
            int clipHeight2 = graphics.getClipHeight();
            int i11 = i3 < clipY2 ? (clipY2 - i3) / i10 : 0;
            int i12 = (clipY2 + clipHeight2) - ((i11 * i10) + i3);
            int iMin2 = Math.min((i12 == 0 ? 0 : ((i12 - 1) / i10) + 1) + i11, this.mItemTexts[i].length);
            int i13 = 0;
            int i14 = 0;
            if (this.mScreenType == 1) {
                i13 = this.mItemImageAreaWidths[i];
                i14 = this.mItemCornerRows[i];
            }
            int itemAlignment = getItemAlignment(i);
            for (int i15 = i11; i15 < iMin2; i15++) {
                String str = this.mItemTexts[i][i15];
                int i16 = i3 + (i10 * i15);
                if (i15 < i14) {
                    iStringWidth = (itemAlignment & 4) != 0 ? (((i4 - imageFont.stringWidth(str)) - i6) - i13) + iMin : iMin + i13;
                } else if ((itemAlignment & 1) != 0) {
                    iStringWidth = (((i4 - imageFont.stringWidth(str)) >> 1) - i6) + iMin;
                } else {
                    iStringWidth = (itemAlignment & 4) != 0 ? ((i4 - imageFont.stringWidth(str)) - i6) + iMin : iMin;
                }
                imageFont.drawString(str, iStringWidth, i16, 20);
            }
        }
    }

    private boolean drawScrollDownArrow() {
        return this.mScrollingAreaHeight > this.mItemAreaHeight && this.mVerticalScrollingOffset + this.mItemAreaHeight < this.mScrollingAreaHeight;
    }

    private boolean drawScrollUpArrow() {
        return this.mScrollingAreaHeight > this.mItemAreaHeight && this.mVerticalScrollingOffset > 0;
    }

    private void drawSlider(Graphics graphics, int i, int i2, int i3, int i4, int i5) {
        int itemXMargin = getItemXMargin(i);
        int i6 = ((i2 + i4) - this.mSettingItemTextAreaWidths[i]) - this.mSettingItemImageAreaWidths[i];
        if ((getItemAlignment(i) & 4) == 0) {
            i2 = i6;
        }
        int i7 = this.mSettingItemValueCounts[i] - 1;
        int i8 = this.mSettingItemValues[i];
        int height = getMenuItemFont(i).getHeight();
        for (int i9 = 1; i9 <= i7; i9++) {
            int i10 = ((i9 - 1) * 13) + i2 + itemXMargin;
            int i11 = ((i5 + height) >> 1) + i3;
            int i12 = (height * i9) / i7;
            if (i8 >= i9) {
                graphics.setColor(16711680);
            } else {
                graphics.setColor(0);
            }
            graphics.fillRect(i10, i11 - i12, 12, i12);
        }
    }

    private void drawSubMenus(Graphics graphics, int i, int i2) {
    }

    private void drawSwitch(Graphics graphics, int i, int i2, int i3, int i4, int i5) {
        int itemXMargin = getItemXMargin(i);
        int i6 = this.mSettingItemTextAreaWidths[i];
        int i7 = this.mSettingItemImageAreaWidths[i];
        int i8 = ((i2 + i4) - i6) - i7;
        if ((getItemAlignment(i) & 4) == 0) {
            i2 = i8;
        }
        int i9 = this.mSettingItemValues[i];
        if (this.mSwitchItemIcons[i] != null) {
            Image image = this.mSwitchItemIcons[i][i9];
            if (image != null) {
                graphics.drawImage(image, (i7 >> 1) + i2, (i5 >> 1) + i3, 3);
            }
        } else if (this.mSwitchItemSprites[i] != null) {
            SpriteObject spriteObject = this.mSwitchItemSprites[i];
            if (i9 != spriteObject.getCurrentAnimationIndex()) {
                spriteObject.setAnimation(i9, -2, true);
            }
            spriteObject.draw(spriteObject.getPivotX() + i2 + ((i7 - spriteObject.getWidth()) >> 1), spriteObject.getPivotY() + i3 + ((i5 - spriteObject.getHeight()) >> 1));
        }
        if (this.mSwitchItemTexts[i] != null) {
            ImageFont menuItemFont = getMenuItemFont(i);
            int height = menuItemFont.getHeight();
            String str = this.mSwitchItemTexts[i][i9];
            if (str != null) {
                menuItemFont.drawString(str, itemXMargin + i7 + i2, ((i5 - height) >> 1) + i3, 20);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:67:0x017b  */
    private void drawTable(Graphics graphics, int i, int i2, int i3, int i4, int i5) {
        int i6;
        int i7;
        int itemXMargin = getItemXMargin(i);
        int[] iArr = this.mTableItemColumnWidths[i];
        int[] iArr2 = this.mTableItemRowHeights[i];
        int[] iArr3 = this.mTableItemColumnAlignments[i];
        int length = iArr.length;
        int length2 = iArr2.length;
        int i8 = 0;
        int i9 = i3;
        for (int i10 = 0; i10 < length2; i10++) {
            int i11 = iArr2[i10] - 2;
            int i12 = i2 + itemXMargin;
            int i13 = 0;
            while (true) {
                int i14 = i13;
                int i15 = i12;
                i6 = i8;
                if (i14 < length) {
                    int i16 = iArr[i14] - 8;
                    int i17 = iArr3[i14];
                    int width = i15 + 4;
                    if (this.mTableItemSprites[i] != null && this.mTableItemSprites[i][i6] != null) {
                        SpriteObject spriteObject = this.mTableItemSprites[i][i6];
                        if ((i17 & 1) != 0) {
                            width += (i16 - spriteObject.getWidth()) >> 1;
                        } else if ((i17 & 4) != 0) {
                            width += i16 - spriteObject.getWidth();
                        }
                        spriteObject.draw(width + spriteObject.getPivotX(), ((i17 & 2) != 0 ? ((i11 - spriteObject.getHeight()) >> 1) + i9 : (i17 & 8) != 0 ? (i11 - spriteObject.getHeight()) + i9 : i9) + spriteObject.getPivotY());
                    } else if (this.mTableItemIcons[i] != null && this.mTableItemIcons[i][i6] != null) {
                        Image image = this.mTableItemIcons[i][i6];
                        if ((i17 & 1) != 0) {
                            width += (i16 - image.getWidth()) >> 1;
                        } else if ((i17 & 4) != 0) {
                            width += i16 - image.getWidth();
                        }
                        graphics.drawImage(image, width, (i17 & 2) != 0 ? ((i11 - image.getHeight()) >> 1) + i9 : (i17 & 8) != 0 ? (i11 - image.getHeight()) + i9 : i9, 20);
                    } else if (this.mTableItemTexts[i] != null && this.mTableItemTexts[i][i6] != null) {
                        String[] strArr = this.mTableItemTexts[i][i6];
                        int length3 = strArr.length * this.mTextFontHeight;
                        int i18 = (i17 & 2) != 0 ? ((i11 - length3) >> 1) + i9 : (i17 & 8) != 0 ? (i11 - length3) + i9 : i9;
                        for (String str : strArr) {
                            if ((i17 & 5) != 0) {
                                int iStringWidth = this.mTextFont.stringWidth(str);
                                if ((i17 & 1) != 0) {
                                    i7 = ((i16 - iStringWidth) >> 1) + width;
                                } else if ((i17 & 4) != 0) {
                                    i7 = (i16 - iStringWidth) + width;
                                } else {
                                    i7 = width;
                                }
                            } else {
                                i7 = width;
                            }
                            this.mTextFont.drawString(str, i7, i18, 20);
                            i18 += this.mTextFontHeight;
                        }
                    }
                    i12 = i15 + iArr[i14];
                    i13 = i14 + 1;
                    i8 = i6 + 1;
                }
            }
        }
    }

    private void drawTitleBar(Graphics graphics, int i, int i2, int i3) {
        int i4 = this.mTitleBarTextAreaWidth;
        int i5 = this.mTitleBarImageAreaWidth;
        drawItemIcon(graphics, -2, i, i2, i5, i3);
        drawItemText(graphics, -2, i + i5, i2, i4, i3);
    }

    private void drawTitleBarBackground(Graphics graphics, int i, int i2, int i3, int i4) {
        drawGradientRect(graphics, i, i2, i3, i4, this.mTitleBarBackgroundColor, this.mTitleBarBackgroundGradientColor, 2);
    }

    private int getItemAlignment(int i) {
        return this.mItemAlignment;
    }

    private int getItemXMargin(int i) {
        return 8;
    }

    private ImageFont getMenuItemFont(int i) {
        return (this.mItemFont == null || this.mItemFont[i] == null) ? this.mSelectionFont : this.mItemFont[i];
    }

    private int getNextSelectableItemIndex(int i) {
        if (this.mMaxItemCount == 0) {
            return -1;
        }
        int i2 = this.mMaxItemCount;
        while (true) {
            i = (i + 1) % this.mMaxItemCount;
            int i3 = i2 - 1;
            if (i2 <= 0) {
                return -1;
            }
            if (isItemSelectable(i)) {
                return i;
            }
            i2 = i3;
        }
    }

    private int getPreviousSelectableItemIndex(int i) {
        if (this.mMaxItemCount == 0) {
            return -1;
        }
        if (i == -1) {
            i = 0;
        }
        int i2 = this.mMaxItemCount;
        while (true) {
            i = ((this.mMaxItemCount + i) - 1) % this.mMaxItemCount;
            int i3 = i2 - 1;
            if (i2 <= 0) {
                return -1;
            }
            if (isItemSelectable(i)) {
                return i;
            }
            i2 = i3;
        }
    }

    private boolean isBlinkStateHidden(int i) {
        return false;
    }

    private boolean isItemSelectable(int i) {
        return this.mItemTypes[i] == 0 || this.mItemTypes[i] == 5;
    }

    private void selectionChanged() {
        Toolkit.removeAllSoftKeys();
        if (this.mItemTypes != null && this.mSelectedIndex < this.mItemTypes.length && this.mSelectedIndex != -1) {
            int i = this.mItemTypes[this.mSelectedIndex];
        }
        int i2 = (this.mItemStates == null || this.mSelectedIndex >= this.mItemStates.length || this.mSelectedIndex == -1) ? 0 : this.mItemStates[this.mSelectedIndex];
        if (this.mSoftKeys[0] != -1 && i2 != 1) {
            Toolkit.setSoftKey(this.mSoftKeys[0], 0);
        }
        if (this.mSoftKeys[1] != -1) {
            Toolkit.setSoftKey(this.mSoftKeys[1], 0);
        }
        if (this.mScreenType == 1) {
            this.mVerticalScrollingOffset = 0;
            this.mCurrentPage = 0;
        }
        this.mSelectedItemUpdateTimer = 0;
    }

    private boolean setClipIfVisible(int i, int i2, int i3, int i4, Graphics graphics) {
        if (i >= this.mScreenMinX + this.mScreenMaxWidth || i + i3 <= this.mScreenMinX || i2 >= this.mScreenMinY + this.mScreenMaxHeight || i2 + i4 <= this.mScreenMinY) {
            return false;
        }
        graphics.setClip(i, i2, i3, i4);
        return true;
    }

    public static void setDefaultImageFonts(ImageFont imageFont, ImageFont imageFont2, ImageFont imageFont3) {
        smDefaultTitleBarFont = imageFont;
        smDefaultTextFont = imageFont2;
        smDefaultSelectionFont = imageFont3;
    }

    public static void setHorizontalScrollArrows(SpriteObject spriteObject, SpriteObject spriteObject2) {
    }

    private void setInputEditingMode(boolean z) {
    }

    public static void setScrollArrows(Image image) {
        smScrollImage = image;
        smScrollArrowUpSpace = (smScrollImage.getHeight() >> 1) + 2;
        smScrollArrowDownSpace = smScrollArrowUpSpace;
    }

    public static void setScrollArrowsDvc(SpriteObject spriteObject, SpriteObject spriteObject2) {
    }

    private void setSize(int i, int i2, boolean z) {
        if (this.mEnableBorders) {
            i -= 8;
            i2 -= 8;
        }
        this.mWidth = i;
        this.mHeight = i2;
        this.mItemAreaX = this.mScreenXMargin;
        this.mItemAreaWidth = i - (this.mScreenXMargin << 1);
        calculateTitleBarLayout(z);
        calculateItemLayout(z);
        if (z) {
            return;
        }
        if (this.mScreenType == 0) {
            this.mSelectionItemsPerScreen = this.mItemAreaHeight / this.mSelectionItemHeight;
            if (this.mItemAreaHeight < this.mScrollingAreaHeight) {
                this.mItemAreaY += (this.mItemAreaHeight - (this.mSelectionItemsPerScreen * this.mSelectionItemHeight)) >> 1;
            }
        }
        if (this.mSelectedIndex == -1) {
            this.mSelectedIndex = 0;
        }
        this.mSelectedIndex = getNextSelectableItemIndex(this.mSelectedIndex);
        if (this.mSelectedIndex != -1) {
            this.mSelectedIndex = getPreviousSelectableItemIndex(this.mSelectedIndex);
        }
        this.mVerticalScrollingOffset = 0;
        this.mCurrentPage = 0;
        if (this.mSelectedIndex != -1) {
            setSelectedItem(this.mSelectedIndex);
        }
        this.mLastDrawX = Integer.MAX_VALUE;
        this.mLastDrawY = Integer.MAX_VALUE;
    }

    /**
     * Splits {@code str} into wrapped lines using {@code imageFont} and writes them into {@code strArr}.
     * Fixed JADX variable-merging bug where {@code lineStart} and {@code currentPos} were collapsed into {@code i3},
     * causing empty substrings or {@link StringIndexOutOfBoundsException}.
     */
    public static int splitString(String str, ImageFont imageFont, int i, String[] strArr) {
        int lineEnd;
        boolean reachedParagraphEnd;
        smSplitStringFont = imageFont;
        char[] delimiters = {'.', '/'};
        int maxBaseWidth = Math.max(1, i - smSplitStringFont.getEmptyStringWidth());
        int lineStart = 0;
        int paragraphEnd = 0;
        int length = str.length();
        if (smLineVector == null) {
            smLineVector = new Vector();
        } else {
            smLineVector.removeAllElements();
        }
        int lineIndex = 0;
        if (length == 0) {
            smLineVector.addElement(str);
        }
        while (paragraphEnd < length && lineStart <= length) {
            paragraphEnd = str.indexOf(ImageFont.LINE_CHANGE_SYMBOL, lineStart);
            if (paragraphEnd == -1) {
                paragraphEnd = length;
            }
            boolean doneParagraph = false;
            int currentLineIdx = lineIndex;
            while (!doneParagraph) {
                int lineWidth = 0;
                int lastSpaceAfterIdx = -1;
                int allowedWidth = maxBaseWidth;
                int currentPos = lineStart;
                while (lineWidth <= allowedWidth && currentPos < paragraphEnd) {
                    char ch = str.charAt(currentPos);
                    int nextWidth = smSplitStringFont.charWidth(ch) + lineWidth;
                    int nextPos = currentPos + 1;
                    if (ch == ' ') {
                        lastSpaceAfterIdx = nextPos;
                    }
                    currentPos = nextPos;
                    lineWidth = nextWidth;
                }
                if (currentPos == paragraphEnd && lineWidth <= allowedWidth) {
                    reachedParagraphEnd = true;
                    lineEnd = currentPos;
                } else if (lastSpaceAfterIdx != -1) {
                    reachedParagraphEnd = false;
                    lineEnd = lastSpaceAfterIdx - 1;
                } else {
                    int fallbackEnd = Math.max(lineStart + 1, currentPos - 1);
                    boolean foundDelimiter = false;
                    for (int k = currentPos - 1; k > lineStart && !foundDelimiter; k--) {
                        char ch = str.charAt(k);
                        for (int d = delimiters.length - 1; d >= 0; d--) {
                            if (ch == delimiters[d]) {
                                fallbackEnd = k + 1;
                                foundDelimiter = true;
                                break;
                            }
                        }
                    }
                    reachedParagraphEnd = false;
                    lineEnd = fallbackEnd;
                }
                smLineVector.addElement(str.substring(lineStart, lineEnd));
                int nextLineIdx = currentLineIdx + 1;
                int nextStart = lineEnd;
                if (reachedParagraphEnd && nextStart < length) {
                    nextStart += ImageFont.LINE_CHANGE_SYMBOL.length();
                } else if (lastSpaceAfterIdx != -1 && !reachedParagraphEnd) {
                    nextStart++;
                }
                currentLineIdx = nextLineIdx;
                lineStart = nextStart;
                doneParagraph = reachedParagraphEnd;
            }
            lineIndex = currentLineIdx;
        }
        for (int idx = 0; idx < smLineVector.size(); idx++) {
            strArr[idx] = (String) smLineVector.elementAt(idx);
        }
        smSplitStringFont = null;
        return smLineVector.size();
    }

    /**
     * Splits {@code str} into wrapped lines using {@link #smSplitStringFont} (for loading screen taglines and menus).
     * Fixed JADX variable-merging bug where {@code lineStart} and {@code currentPos} were collapsed into {@code i5}.
     */
    private static String[] splitString(String str, int i, int i2, int i3) {
        int lineEnd;
        boolean reachedParagraphEnd;
        char[] delimiters = {'.', '/'};
        int maxBaseWidth = Math.max(1, i - smSplitStringFont.getEmptyStringWidth());
        int lineStart = 0;
        int paragraphEnd = 0;
        int length = str.length();
        Vector vector = new Vector();
        int lineIndex = 0;
        if (length == 0) {
            vector.addElement(str);
        }
        while (paragraphEnd < length && lineStart <= length) {
            paragraphEnd = str.indexOf(ImageFont.LINE_CHANGE_SYMBOL, lineStart);
            if (paragraphEnd == -1) {
                paragraphEnd = length;
            }
            boolean doneParagraph = false;
            int currentLineIdx = lineIndex;
            while (!doneParagraph) {
                int lineWidth = 0;
                int lastSpaceAfterIdx = -1;
                int allowedWidth = Math.max(1, currentLineIdx < i3 ? maxBaseWidth - i2 : maxBaseWidth);
                int currentPos = lineStart;
                while (lineWidth <= allowedWidth && currentPos < paragraphEnd) {
                    char ch = str.charAt(currentPos);
                    int nextWidth = smSplitStringFont.charWidth(ch) + lineWidth;
                    int nextPos = currentPos + 1;
                    if (ch == ' ') {
                        lastSpaceAfterIdx = nextPos;
                    }
                    currentPos = nextPos;
                    lineWidth = nextWidth;
                }
                if (currentPos == paragraphEnd && lineWidth <= allowedWidth) {
                    reachedParagraphEnd = true;
                    lineEnd = currentPos;
                } else if (lastSpaceAfterIdx != -1) {
                    reachedParagraphEnd = false;
                    lineEnd = lastSpaceAfterIdx - 1;
                } else {
                    int fallbackEnd = Math.max(lineStart + 1, currentPos - 1);
                    boolean foundDelimiter = false;
                    for (int k = currentPos - 1; k > lineStart && !foundDelimiter; k--) {
                        char ch = str.charAt(k);
                        for (int d = delimiters.length - 1; d >= 0; d--) {
                            if (ch == delimiters[d]) {
                                fallbackEnd = k + 1;
                                foundDelimiter = true;
                                break;
                            }
                        }
                    }
                    reachedParagraphEnd = false;
                    lineEnd = fallbackEnd;
                }
                vector.addElement(str.substring(lineStart, lineEnd));
                int nextLineIdx = currentLineIdx + 1;
                int nextStart = lineEnd;
                if (reachedParagraphEnd && nextStart < length) {
                    nextStart += ImageFont.LINE_CHANGE_SYMBOL.length();
                } else if (lastSpaceAfterIdx != -1 && !reachedParagraphEnd) {
                    nextStart++;
                }
                currentLineIdx = nextLineIdx;
                lineStart = nextStart;
                doneParagraph = reachedParagraphEnd;
            }
            lineIndex = currentLineIdx;
        }
        String[] strArr = new String[vector.size()];
        for (int idx = 0; idx < strArr.length; idx++) {
            strArr[idx] = (String) vector.elementAt(idx);
        }
        smSplitStringFont = null;
        return strArr;
    }

    public static String[] splitString(String str, ImageFont imageFont, int i) {
        smSplitStringFont = imageFont;
        return splitString(str, i, 0, 0);
    }

    private void updateHorizontalScrolling(int i, int i2, int i3) {
        int i4 = i2 - i3;
        if (i4 <= 0) {
            this.mTemporaryScrollingOffset = 0;
            return;
        }
        int i5 = -25;
        int i6 = i4 + 25;
        this.mTemporaryUpdateTimer -= i;
        while (this.mTemporaryUpdateTimer < 0) {
            if (this.mTemporaryScrollingDirection == 1) {
                this.mTemporaryScrollingOffset++;
            } else {
                this.mTemporaryScrollingOffset--;
            }
            if (this.mTemporaryScrollingOffset > i6) {
                this.mTemporaryScrollingOffset = i6;
                this.mTemporaryScrollingDirection = 0;
            } else if (this.mTemporaryScrollingOffset < i5) {
                this.mTemporaryScrollingOffset = i5;
                this.mTemporaryScrollingDirection = 1;
            }
            this.mTemporaryUpdateTimer += 40;
        }
    }

    private void updateItem(int i, int i2) {
        if (this.mItemSprites[i] != null && this.mItemSprites[i] != null) {
            this.mItemSprites[i].logicUpdate(i2);
        }
        if (this.mSwitchItemSprites != null && this.mSwitchItemSprites[i] != null) {
            this.mSwitchItemSprites[i].logicUpdate(i2);
        }
        if (i != this.mSelectedIndex || this.mItemTexts[i] == null) {
            return;
        }
        this.mTemporaryUpdateTimer = this.mSelectedItemUpdateTimer;
        String[] strArr = this.mItemTexts[i];
        if (strArr != null) {
            this.mTemporaryScrollingOffset = this.mSelectedItemScrollingOffset;
            this.mTemporaryScrollingDirection = this.mSelectedItemScrollingDirection;
            updateHorizontalScrolling(i2, getMenuItemFont(i).stringWidth(strArr[0]), this.mItemTextAreaWidths[i] - (getItemXMargin(i) << 1));
            this.mSelectedItemScrollingOffset = this.mTemporaryScrollingOffset;
            this.mSelectedItemScrollingDirection = this.mTemporaryScrollingDirection;
        }
        this.mSelectedItemUpdateTimer = this.mTemporaryUpdateTimer;
    }

    private void updateTitleBar(int i) {
        if (this.mTitleBarSprite != null) {
            this.mTitleBarSprite.logicUpdate(i);
        }
        String[] strArr = this.mTitleBarText != null ? this.mTitleBarText : null;
        if (strArr != null) {
            this.mTemporaryUpdateTimer = this.mTitleBarUpdateTimer;
            this.mTemporaryScrollingOffset = this.mTitleBarScrollingOffset;
            this.mTemporaryScrollingDirection = this.mTitleBarScrollingDirection;
            updateHorizontalScrolling(i, this.mTitleBarFont.stringWidth(strArr[0]), this.mTitleBarTextAreaWidth - 16);
            this.mTitleBarScrollingOffset = this.mTemporaryScrollingOffset;
            this.mTitleBarScrollingDirection = this.mTemporaryScrollingDirection;
            this.mTitleBarUpdateTimer = this.mTemporaryUpdateTimer;
        }
    }

    private void updateVisibleLine(int i, int i2) {
        this.mTemporaryUpdateTimer -= i;
        if (this.mTemporaryUpdateTimer < 0) {
            this.mTemporaryVisibleLine++;
            if (this.mTemporaryVisibleLine >= i2) {
                this.mTemporaryVisibleLine = 0;
            }
            this.mTemporaryUpdateTimer += 2000;
        }
    }

    @Override // com.dchoc.toolkit.IMenu
    public void destroyItem(int i) {
        if (this.mItemTypes[i] != -1 && this.mSelectedIndex == i) {
            this.mSelectedIndex = getNextSelectableItemIndex(i);
            if (this.mSelectedIndex < i) {
                this.mSelectedIndex = getPreviousSelectableItemIndex(i);
            }
        }
        if (this.mItemIcons != null) {
            this.mItemIcons[i] = null;
        }
        if (this.mSwitchItemIcons != null) {
            this.mSwitchItemIcons[i] = null;
        }
        if (this.mItemSprites != null && this.mItemSprites[i] != null) {
            this.mItemSprites[i].freeResources();
            this.mItemSprites[i] = null;
        }
        if (this.mSwitchItemSprites != null && this.mSwitchItemSprites[i] != null) {
            this.mSwitchItemSprites[i].freeResources();
            this.mSwitchItemSprites[i] = null;
        }
        this.mItemSourceTexts[i] = null;
        this.mItemTexts[i] = null;
        this.mItemTypes[i] = -1;
        if (this.mSwitchItemTexts != null) {
            this.mSwitchItemTexts[i] = null;
        }
    }

    public void doDraw(Graphics graphics) {
        doDraw(graphics, this.mX, this.mY);
    }

    @Override // com.dchoc.toolkit.IMenu
    public void doDraw(Graphics graphics, int i, int i2) {
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        int i9;
        int i10;
        int i11;
        if (this.mEnableBorders) {
            i3 = i + 4;
            i2 += 4;
        } else {
            i3 = i;
        }
        int clipX = graphics.getClipX();
        int clipY = graphics.getClipY();
        int clipWidth = graphics.getClipWidth();
        int clipHeight = graphics.getClipHeight();
        int i12 = 0;
        int i13 = 0;
        int i14 = 0;
        int i15 = 0;
        int i16 = this.mWidth;
        int i17 = this.mHeight;
        if (this.mHasTitleBar) {
            if (this.mTitleBarsOnTop) {
                i11 = this.mScreenMinX;
                i10 = this.mScreenMinY;
                i9 = this.mScreenMaxWidth;
            } else {
                i9 = this.mWidth;
                i10 = i2;
                i11 = i3;
            }
            i15 = this.mTitleBarHeight;
            i14 = i9;
            int i18 = i10;
            i12 = i11;
            i13 = i18;
        }
        if (this.mHasTitleBar && this.mSeparateTitleBarBackground) {
            if (setClipIfVisible(i12, i13, i14, i15, graphics)) {
                drawTitleBarBackground(graphics, i12, i13, i14, i15);
            }
            i5 = i2 + i15;
            i4 = i17 - i15;
        } else {
            i4 = i17;
            i5 = i2;
        }
        if (this.mEnableBackground && setClipIfVisible(i3, i5, i16, i4, graphics)) {
            drawBackground(graphics, i3, i5, i16, i4);
        }
        if (this.mEnableBorders) {
            if (this.mTitleBarsOnTop || !this.mSeparateTitleBarBackground) {
                i7 = i4;
                i8 = i5;
            } else {
                i7 = i4 + i15;
                i8 = i5 - i15;
            }
            drawBorders(graphics, i3 - 4, i8 - 4, i16 + 8, i7 + 8);
        }
        if (this.mHasTitleBar) {
            int i19 = i12 + this.mTitleBarX;
            if (setClipIfVisible(i19, i13, i14, this.mTitleBarHeight, graphics)) {
                drawTitleBar(graphics, i19, i13, i15);
            }
            i6 = this.mTitleBarHeight + i2;
        } else {
            i6 = i2;
        }
        graphics.setClip(i3, i6, this.mWidth, this.mHeight - this.mTitleBarHeight);
        if (this.mScrollingAreaHeight < this.mItemAreaHeight) {
            if ((this.mItemAlignment & 2) != 0) {
                i2 += (this.mItemAreaHeight - this.mScrollingAreaHeight) >> 1;
            } else if ((this.mItemAlignment & 8) != 0) {
                i2 += this.mItemAreaHeight - this.mScrollingAreaHeight;
            }
        }
        if (this.mScreenType == 0) {
            for (int i20 = 0; i20 < this.mMaxItemCount; i20++) {
                int i21 = this.mItemAreaX + i3 + this.mItemBounds[(i20 * 4) + 0];
                int i22 = this.mItemBounds[(i20 * 4) + 1] - this.mVerticalScrollingOffset;
                int i23 = this.mItemBounds[(i20 * 4) + 2];
                int i24 = this.mItemBounds[(i20 * 4) + 3];
                if (i22 >= 0 && i22 + i24 <= this.mItemAreaHeight) {
                    int i25 = i22 + this.mItemAreaY + i2;
                    if (setClipIfVisible(i3 + this.mItemAreaX, i2 + this.mItemAreaY, this.mItemAreaWidth, this.mItemAreaHeight, graphics)) {
                        drawItem(graphics, i20, i21, i25, i23, i24, i3);
                    }
                }
            }
        } else if (this.mScreenType == 1) {
            for (int i26 = 0; i26 < this.mMaxItemCount; i26++) {
                int i27 = this.mItemAreaX + this.mItemBounds[(i26 * 4) + 0];
                int i28 = (this.mItemAreaY + this.mItemBounds[(i26 * 4) + 1]) - this.mVerticalScrollingOffset;
                int i29 = this.mItemBounds[(i26 * 4) + 2];
                int i30 = this.mItemBounds[(i26 * 4) + 3];
                if (i28 + i30 >= this.mItemAreaY && i28 < this.mItemAreaY + this.mItemAreaHeight && setClipIfVisible(i3 + this.mItemAreaX, i2 + this.mItemAreaY, this.mItemAreaWidth, this.mItemAreaHeight, graphics)) {
                    drawItem(graphics, i26, i3 + i27, i28 + i2, i29, i30, i3);
                }
            }
        }
        if (drawScrollUpArrow()) {
            int i31 = this.mScrollArrowX + i3;
            int i32 = this.mScrollArrowUpY + i2;
            int width = i31 - (smScrollImage.getWidth() >> 1);
            int height = i32 - (smScrollImage.getHeight() >> 2);
            graphics.setClip(width, height, smScrollImage.getWidth(), smScrollImage.getHeight() >> 1);
            graphics.drawImage(smScrollImage, width, height, 20);
        }
        if (drawScrollDownArrow()) {
            int i33 = this.mScrollArrowX + i3;
            int i34 = this.mScrollArrowDownY + i2;
            int width2 = i33 - (smScrollImage.getWidth() >> 1);
            int height2 = i34 - (smScrollImage.getHeight() >> 2);
            graphics.setClip(width2, height2, smScrollImage.getWidth(), smScrollImage.getHeight() >> 1);
            graphics.drawImage(smScrollImage, width2, height2 - (smScrollImage.getHeight() >> 1), 20);
        }
        graphics.setClip(clipX, clipY, clipWidth, clipHeight);
        this.mLastDrawX = i3;
        this.mLastDrawY = i2;
    }

    @Override // com.dchoc.toolkit.IMenu
    public void drawLoadingScreen(Graphics graphics, String[] strArr, int i) {
    }

    public int getHeight() {
        return this.mHeight;
    }

    @Override // com.dchoc.toolkit.IMenu
    public int getItemIntValue(int i) {
        return this.mSettingItemValues[i];
    }

    @Override // com.dchoc.toolkit.IMenu
    public String getItemStringValue(int i) {
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x004b  */
    public int getPreferredHeight(int i, int i2) {
        int i3;
        setSize(i, i2, true);
        int iMin = Math.min(this.mItemAreaHeight, this.mScrollingAreaHeight);
        if (this.mScreenType == 1) {
            int i4 = this.mMaxItemCount;
            boolean z = false;
            while (true) {
                int i5 = i4 - 1;
                if (i5 < 0) {
                    break;
                }
                z = z || this.mItemTexts[i5] != null;
                i4 = i5;
            }
            if (z) {
                int i6 = this.mTextFontHeight + 2;
                i3 = (iMin / i6) * i6;
                if (i3 < iMin) {
                    i3 += i6;
                }
            } else {
                i3 = iMin;
            }
        } else if (this.mScreenType == 0) {
            int i7 = this.mSelectionItemHeight;
            i3 = i7 * (iMin / i7);
        } else {
            i3 = iMin;
        }
        int i8 = this.mHeight - (this.mItemAreaHeight - i3);
        return this.mEnableBorders ? i8 + 8 : i8;
    }

    public int getPreferredWidth(int i) {
        setSize(i, Integer.MAX_VALUE, true);
        int iMax = !this.mTitleBarsOnTop ? Math.max(0, this.mTitleBarTextAreaWidth + this.mTitleBarImageAreaWidth) : 0;
        int iMax2 = 0;
        for (int i2 = 0; i2 < this.mMaxItemCount; i2++) {
            iMax2 = Math.max(iMax2, this.mItemBounds[(i2 * 4) + 2]);
        }
        int iMax3 = Math.max(iMax, this.mWidth - (this.mItemAreaWidth - iMax2));
        return this.mEnableBorders ? iMax3 + 8 : iMax3;
    }

    @Override // com.dchoc.toolkit.IMenu
    public int getSelectedItem() {
        return this.mSelectedIndex;
    }

    public int getSelectionItemState(int i) {
        return this.mItemStates[i];
    }

    public int getStyle() {
        return this.mStyle;
    }

    public int getWidth() {
        return this.mWidth;
    }

    public int getX() {
        return this.mLastDrawX;
    }

    public int getY() {
        return this.mLastDrawY;
    }

    /* JADX WARN: Code duplicated, block: B:5:0x000c A[FALL_THROUGH] */
    /* JADX WARN: Code duplicated, block: B:86:0x0165  */
    @Override // com.dchoc.toolkit.IMenu
    public void keyEventOccurred(int i, int i2) {
        int i3 = -1;
        if (!this.mNewMenuEventAvailable) {
            switch (i2) {
                case 0:
                    int toolkitGameAction = Toolkit.getToolkitGameAction(i);
                    if (this.mScreenType != 0 || this.mSelectedIndex == -1 || this.mItemTypes[this.mSelectedIndex] != 5 || this.mItemStates[this.mSelectedIndex] == 1) {
                        i3 = -1;
                    } else {
                        int i4 = this.mSettingItemValues[this.mSelectedIndex];
                        if (toolkitGameAction == 11) {
                            int[] iArr = this.mSettingItemValues;
                            int i5 = this.mSelectedIndex;
                            iArr[i5] = iArr[i5] - 1;
                        } else if (toolkitGameAction == 13) {
                            int[] iArr2 = this.mSettingItemValues;
                            int i6 = this.mSelectedIndex;
                            iArr2[i6] = iArr2[i6] + 1;
                        }
                        this.mSettingItemValues[this.mSelectedIndex] = (this.mSettingItemValues[this.mSelectedIndex] + this.mSettingItemValueCounts[this.mSelectedIndex]) % this.mSettingItemValueCounts[this.mSelectedIndex];
                        if (this.mSettingItemValues[this.mSelectedIndex] != i4) {
                            i3 = 1;
                        } else {
                            i3 = -1;
                        }
                    }
                    if (toolkitGameAction != 12) {
                        if (toolkitGameAction != 9) {
                            if (toolkitGameAction == 15) {
                                if (this.mScreenType == 0) {
                                    int nextSelectableItemIndex = getNextSelectableItemIndex(this.mSelectedIndex);
                                    if (nextSelectableItemIndex != -1) {
                                        setSelectedItem(nextSelectableItemIndex);
                                        selectionChanged();
                                    }
                                } else if (this.mScreenType == 1) {
                                    this.mScrollingEvent = 1;
                                    this.mEnsureScrollOnce = 0;
                                }
                            }
                        } else if (this.mScreenType == 0) {
                            int previousSelectableItemIndex = getPreviousSelectableItemIndex(this.mSelectedIndex);
                            if (previousSelectableItemIndex != -1) {
                                setSelectedItem(previousSelectableItemIndex);
                                selectionChanged();
                            }
                        } else if (this.mScreenType == 1) {
                            this.mScrollingEvent = 2;
                            this.mEnsureScrollOnce = 0;
                        }
                    } else if (this.mScreenType != 0) {
                        if (this.mSoftKeys[0] != -1) {
                            i = this.mSoftKeys[0];
                            i3 = 0;
                        }
                    } else if (this.mSelectedIndex != -1 && this.mItemStates[this.mSelectedIndex] != 1) {
                        if (this.mItemTypes[this.mSelectedIndex] == 0) {
                            i3 = 1;
                        } else if (this.mItemTypes[this.mSelectedIndex] == 5) {
                            this.mSettingItemValues[this.mSelectedIndex] = (this.mSettingItemValues[this.mSelectedIndex] + 1) % this.mSettingItemValueCounts[this.mSelectedIndex];
                            i3 = 1;
                        }
                    }
                    break;
                case 1:
                    if (this.mEnsureScrollOnce == 1) {
                        this.mScrollingEvent = 0;
                        i3 = -1;
                        break;
                    } else {
                        this.mEnsureScrollOnce = 2;
                        break;
                    }
                case 2:
                default:
                    i3 = -1;
                    break;
                case 3:
                    if (this.mScreenType != 0) {
                        i3 = 0;
                    } else {
                        i3 = i == this.mSoftKeys[1] ? 0 : -1;
                        if (this.mSelectedIndex != -1 && this.mItemStates[this.mSelectedIndex] != 1 && i == this.mSoftKeys[0]) {
                            if (this.mItemTypes[this.mSelectedIndex] == 5) {
                                this.mSettingItemValues[this.mSelectedIndex] = (this.mSettingItemValues[this.mSelectedIndex] + 1) % this.mSettingItemValueCounts[this.mSelectedIndex];
                            }
                            i3 = 1;
                        }
                    }
                    break;
            }
        } else {
            i3 = -1;
        }
        if (i3 != -1) {
            this.mNewMenuEventAvailable = true;
            this.mLastMenuEvent[0] = i3;
            if (i3 == 1) {
                this.mLastMenuEvent[1] = this.mItemEvents[this.mSelectedIndex];
            } else {
                this.mLastMenuEvent[1] = i;
            }
        }
    }

    @Override // com.dchoc.toolkit.IMenu
    public int[] logicUpdate(int i) {
        if (this.mScrollingEvent != 0 && this.mScrollingAreaHeight > this.mItemAreaHeight) {
            this.mScrollingTimer += i;
            int i2 = (this.mScrollingTimer * (this.mTextFontHeight + 2)) / 300;
            this.mScrollingTimer -= (i2 * 300) / (this.mTextFontHeight + 2);
            if (this.mScrollingEvent == 2) {
                this.mVerticalScrollingOffset -= i2;
            } else if (this.mScrollingEvent == 1) {
                this.mVerticalScrollingOffset = i2 + this.mVerticalScrollingOffset;
            }
            if (this.mEnsureScrollOnce == 2) {
                this.mScrollingEvent = 0;
            } else {
                this.mEnsureScrollOnce = 1;
            }
            this.mVerticalScrollingOffset = Math.max(this.mVerticalScrollingOffset, 0);
            this.mVerticalScrollingOffset = Math.min(this.mVerticalScrollingOffset, this.mScrollingAreaHeight - this.mItemAreaHeight);
        }
        if (this.mHasTitleBar) {
            updateTitleBar(i);
        }
        for (int i3 = 0; i3 < this.mMaxItemCount; i3++) {
            updateItem(i3, i);
        }
        if (!this.mNewMenuEventAvailable) {
            return null;
        }
        this.mNewMenuEventAvailable = false;
        return this.mLastMenuEvent;
    }

    @Override // com.dchoc.toolkit.IMenu
    public void pointerEventOccurred(int i, int i2, int i3) {
        boolean z;
        int i4 = i - this.mLastDrawX;
        int i5 = i2 - this.mLastDrawY;
        if (i3 != 0) {
            if (i3 == 1) {
                this.mScrollingEvent = 0;
                return;
            }
            return;
        }
        if (this.mScrollingAreaHeight > this.mItemAreaHeight) {
            if (i4 >= this.mScrollArrowX - smScrollImage.getWidth() && i4 < this.mScrollArrowX + smScrollImage.getWidth() && i5 >= this.mScrollArrowUpY - (smScrollImage.getHeight() >> 1) && i5 < this.mScrollArrowUpY + (smScrollImage.getHeight() >> 1)) {
                if (this.mScreenType != 0) {
                    this.mScrollingEvent = 2;
                    this.mEnsureScrollOnce = 1;
                    return;
                }
                int previousSelectableItemIndex = getPreviousSelectableItemIndex(this.mSelectedIndex);
                if (previousSelectableItemIndex != -1) {
                    setSelectedItem(previousSelectableItemIndex);
                    selectionChanged();
                    return;
                }
                return;
            }
            if (i4 >= this.mScrollArrowX - smScrollImage.getWidth() && i4 < this.mScrollArrowX + smScrollImage.getWidth() && i5 >= this.mScrollArrowDownY - (smScrollImage.getHeight() >> 1) && i5 < this.mScrollArrowDownY + (smScrollImage.getHeight() >> 1)) {
                if (this.mScreenType != 0) {
                    this.mScrollingEvent = 1;
                    this.mEnsureScrollOnce = 1;
                    return;
                }
                int nextSelectableItemIndex = getNextSelectableItemIndex(this.mSelectedIndex);
                if (nextSelectableItemIndex != -1) {
                    setSelectedItem(nextSelectableItemIndex);
                    selectionChanged();
                    return;
                }
                return;
            }
        }
        if (this.mScreenType == 0) {
            int i6 = this.mSelectionItemsPerScreen * this.mSelectionItemHeight;
            if (i4 < this.mItemAreaX || i4 >= this.mItemAreaX + this.mItemAreaWidth || i5 < this.mItemAreaY || i5 >= this.mItemAreaY + i6) {
                return;
            }
            for (int i7 = 0; i7 < this.mMaxItemCount; i7++) {
                int i8 = (this.mItemAreaY + this.mItemBounds[(i7 * 4) + 1]) - this.mVerticalScrollingOffset;
                int i9 = this.mItemBounds[(i7 * 4) + 3];
                if (i5 >= i8 && i5 < i8 + i9) {
                    if (this.mSelectedIndex != i7) {
                        setSelectedItem(i7);
                        selectionChanged();
                        setInputEditingMode(false);
                        return;
                    } else {
                        if (this.mItemStates[this.mSelectedIndex] != 1) {
                            if (this.mItemTypes[i7] == 0) {
                                z = true;
                            } else if (this.mItemTypes[i7] != 5) {
                                z = false;
                            } else {
                                this.mSettingItemValues[i7] = (this.mSettingItemValues[i7] + 1) % this.mSettingItemValueCounts[i7];
                                z = true;
                            }
                            if (z) {
                                this.mNewMenuEventAvailable = true;
                                this.mLastMenuEvent[0] = 1;
                                this.mLastMenuEvent[1] = this.mItemEvents[i7];
                                return;
                            }
                            return;
                        }
                        return;
                    }
                }
            }
        }
    }

    @Override // com.dchoc.toolkit.IMenu
    public void releaseScreen() {
        if (this.mItemTypes != null) {
            for (int i = 0; i < this.mMaxItemCount; i++) {
                destroyItem(i);
            }
        }
        if (this.mTitleBarSprite != null) {
            this.mTitleBarSprite.freeResources();
        }
    }

    public void setBounds(int i, int i2, int i3, int i4) {
        this.mX = 0;
        this.mY = 0;
        this.mLastDrawX = 0;
        this.mLastDrawY = 0;
        setSize(i3, i4);
        this.mX = i;
        this.mY = i2;
        this.mLastDrawX = i;
        this.mLastDrawY = i2;
    }

    public void setExtendedItemParameters(int i, int i2, int i3) {
    }

    public void setImageFonts(ImageFont imageFont, ImageFont imageFont2, ImageFont imageFont3) {
        if (imageFont != null) {
            this.mTitleBarFont = imageFont;
            this.mTitleBarFontHeight = imageFont.getHeight();
        }
        if (imageFont2 != null) {
            this.mTextFont = imageFont2;
            this.mTextFontHeight = imageFont2.getHeight();
        }
        if (imageFont3 != null) {
            this.mSelectionFont = imageFont3;
            this.mSelectionFontHeight = imageFont3.getHeight();
        }
    }

    @Override // com.dchoc.toolkit.IMenu
    public void setInputItem(int i, int i2, String str, String str2, Image[] imageArr, int i3, int i4) {
    }

    public void setInputItemDvc(int i, int i2, String str, String str2, SpriteObject spriteObject, int i3, int i4) {
    }

    @Override // com.dchoc.toolkit.IMenu
    public void setItem(int i, int i2, String str, Image[] imageArr, int i3) {
        if (this.mItemTypes[i] != -1) {
            destroyItem(i);
        }
        this.mItemTypes[i] = i2;
        this.mItemEvents[i] = i3;
        this.mItemIcons[i] = imageArr;
        this.mItemSourceTexts[i] = str;
    }

    public void setItemBlink(int i, int[] iArr) {
    }

    public void setItemDvc(int i, int i2, String str, SpriteObject spriteObject, int i3) {
        setItem(i, i2, str, null, i3);
        this.mItemSprites[i] = spriteObject;
    }

    public void setItemIntValue(int i, int i2) {
        this.mSettingItemValues[i] = i2;
    }

    public void setItemSpecificTitleBar(int i, String str) {
    }

    public void setMenuItemFont(int i, ImageFont imageFont) {
        if (this.mItemFont == null) {
            this.mItemFont = new ImageFont[this.mMaxItemCount];
        }
        this.mItemFont[i] = imageFont;
    }

    @Override // com.dchoc.toolkit.IMenu
    public void setScreen(int i, int i2, int i3) {
        this.mScreenType = i;
        this.mSelectedIndex = -1;
        this.mVerticalScrollingOffset = 0;
        this.mScrollingEvent = 0;
        this.mItemAlignment = i3;
        this.mScrollingTimer = 0;
        this.mTitleBarAlignment = i3;
        this.mItemTypes = new int[i2];
        for (int i4 = 0; i4 < i2; i4++) {
            this.mItemTypes[i4] = -1;
        }
        this.mItemSourceTexts = new String[i2];
        this.mItemTexts = new String[i2][];
        this.mItemEvents = new int[i2];
        this.mItemStates = new int[i2];
        this.mItemIcons = new Image[i2][];
        this.mItemSprites = new SpriteObject[i2];
        this.mMaxItemCount = i2;
        this.mTitleBarScrollingDirection = 1;
        this.mHasTitleBar = false;
        this.mSelectedItemScrollingDirection = 1;
        this.mSoftKeys[0] = -1;
        this.mSoftKeys[1] = -1;
        setImageFonts(smDefaultTitleBarFont, smDefaultTextFont, smDefaultSelectionFont);
        setStyle(2);
        this.mScreenMaxWidth = Toolkit.getScreenWidth();
        this.mScreenMaxHeight = Toolkit.getScreenHeight();
        this.mScreenSoftkeyAreaHeight = Toolkit.getSoftKeyAreaHeight();
    }

    public void setScreenBounds(int i, int i2, int i3, int i4, int i5) {
        this.mScreenMinX = i;
        this.mScreenMinY = i2;
        this.mScreenMaxWidth = i3;
        this.mScreenMaxHeight = i4;
        this.mScreenSoftkeyAreaHeight = i5;
    }

    @Override // com.dchoc.toolkit.IMenu
    public void setSelectedItem(int i) {
        this.mSelectedIndex = getNextSelectableItemIndex(i - 1);
        if (this.mSelectedIndex == -1) {
            return;
        }
        this.mSelectedItemUpdateTimer = 0;
        this.mSelectedItemScrollingOffset = 0;
        this.mSelectedItemScrollingDirection = 0;
        if (this.mScrollingAreaHeight > this.mItemAreaHeight) {
            int i2 = this.mVerticalScrollingOffset / this.mSelectionItemHeight;
            int i3 = this.mScrollingAreaHeight / this.mSelectionItemHeight;
            int i4 = this.mItemBounds[(i * 4) + 1] / this.mSelectionItemHeight;
            this.mVerticalScrollingOffset = Math.min(Math.max(Math.min(Math.max(i2, i4 - (this.mSelectionItemsPerScreen >> 1)), i4 - ((this.mSelectionItemsPerScreen - 1) >> 1)), 0), i3 - this.mSelectionItemsPerScreen) * this.mSelectionItemHeight;
        } else {
            this.mVerticalScrollingOffset = 0;
        }
        this.mSelectedItemScrollingDirection = 0;
        this.mSelectedItemScrollingOffset = 0;
    }

    public void setSelectionItemState(int i, int i2) {
        this.mItemStates[i] = i2;
    }

    @Override // com.dchoc.toolkit.IMenu
    public void setSize(int i, int i2) {
        setSize(i, i2, false);
    }

    public void setSliderItem(int i, String str, Image[] imageArr, int i2, int i3, int i4) {
    }

    public void setSliderItemDvc(int i, String str, SpriteObject spriteObject, int i2, int i3, int i4) {
    }

    @Override // com.dchoc.toolkit.IMenu
    public void setSoftkey(int i, int i2) {
        this.mSoftKeys[i2] = i;
    }

    public void setStyle(int i) {
        switch (i) {
            case 1:
                this.mEnableBackground = true;
                this.mBackgroundColor = 16777215;
                this.mBackgroundGradientColor = 16777215;
                this.mTitleBarsOnTop = false;
                this.mSeparateTitleBarBackground = false;
                this.mSelectedItemBackgroundColor = Statics.COLOR_BLANK_SELECTED_TEXT_BACKGROUND;
                this.mEnableBorders = false;
                this.mLooseItemAreaAlignment = true;
                break;
            case 2:
                this.mEnableBackground = false;
                this.mTitleBarsOnTop = true;
                this.mSelectedItemBackgroundColor = 16776960;
                this.mEnableBorders = false;
                this.mLooseItemAreaAlignment = true;
                break;
            case 3:
                this.mEnableBackground = true;
                this.mBackgroundColor = Statics.BACKGROUND_COLOR;
                this.mBackgroundGradientColor = Statics.BACKGROUND_GRADIENT_COLOR;
                this.mTitleBarsOnTop = false;
                this.mSeparateTitleBarBackground = true;
                this.mTitleBarBackgroundColor = Statics.TITLE_BAR_COLOR;
                this.mTitleBarBackgroundGradientColor = Statics.TITLE_BAR_GRADIENT_COLOR;
                this.mSelectedItemBackgroundColor = 16776960;
                this.mEnableBorders = false;
                this.mLooseItemAreaAlignment = true;
                break;
            case 4:
                this.mEnableBackground = true;
                this.mBackgroundColor = Statics.BACKGROUND_COLOR;
                this.mBackgroundGradientColor = Statics.BACKGROUND_GRADIENT_COLOR;
                this.mTitleBarsOnTop = true;
                this.mSeparateTitleBarBackground = true;
                this.mTitleBarBackgroundColor = Statics.TITLE_BAR_COLOR;
                this.mTitleBarBackgroundGradientColor = Statics.TITLE_BAR_GRADIENT_COLOR;
                this.mSelectedItemBackgroundColor = 16776960;
                this.mEnableBorders = true;
                this.mLooseItemAreaAlignment = false;
                break;
            case 5:
                this.mEnableBackground = true;
                this.mBackgroundColor = Statics.BACKGROUND_COLOR;
                this.mBackgroundGradientColor = Statics.BACKGROUND_GRADIENT_COLOR;
                this.mTitleBarsOnTop = false;
                this.mSeparateTitleBarBackground = true;
                this.mSelectedItemBackgroundColor = 16776960;
                this.mEnableBorders = true;
                this.mLooseItemAreaAlignment = false;
                break;
        }
        if (this.mEnableBorders) {
            this.mScreenXMargin = 1;
            this.mScreenYMargin = 1;
        } else {
            this.mScreenXMargin = 8;
            this.mScreenYMargin = 8;
        }
        this.mStyle = i;
    }

    public void setSubMenuItem(int i, MenuObject menuObject) {
    }

    public void setSwitchItem(int i, String str, Image[] imageArr, String[] strArr, Image[] imageArr2, int i2) {
        setItem(i, 5, str, imageArr, i2);
        if (this.mSettingItemValues == null) {
            this.mSettingItemValues = new int[this.mMaxItemCount];
            this.mSettingItemValueCounts = new int[this.mMaxItemCount];
        }
        this.mSettingItemValues[i] = 0;
        this.mSettingItemValueCounts[i] = strArr != null ? strArr.length : 0;
        if (this.mSwitchItemTexts == null) {
            this.mSwitchItemTexts = new String[this.mMaxItemCount][];
        }
        this.mSwitchItemTexts[i] = strArr;
        this.mSettingItemValueCounts[i] = Math.max(this.mSettingItemValueCounts[i], imageArr2 != null ? imageArr2.length : 0);
        if (this.mSwitchItemIcons == null) {
            this.mSwitchItemIcons = new Image[this.mMaxItemCount][];
        }
        this.mSwitchItemIcons[i] = imageArr2;
        if (this.mSwitchItemSprites == null) {
            this.mSwitchItemSprites = new SpriteObject[this.mMaxItemCount];
        }
    }

    public void setSwitchItemDvc(int i, String str, SpriteObject spriteObject, String[] strArr, SpriteObject spriteObject2, int i2) {
        setSwitchItem(i, str, null, strArr, null, i2);
        this.mSettingItemValueCounts[i] = Math.max(this.mSettingItemValueCounts[i], spriteObject2 != null ? spriteObject2.getAnimationCount() : 0);
        this.mItemSprites[i] = spriteObject;
        this.mSwitchItemSprites[i] = spriteObject2;
    }

    public void setTableItem(int i, int[] iArr, int[] iArr2, String[] strArr, Image[] imageArr) {
    }

    public void setTableItemDvc(int i, int[] iArr, int[] iArr2, String[] strArr, SpriteObject[] spriteObjectArr) {
    }

    @Override // com.dchoc.toolkit.IMenu
    public void setTitleBar(String str, Image image, int i) {
        this.mHasTitleBar = (str == null && image == null) ? false : true;
        this.mTitleBarSourceText = str;
        this.mTitleBarImage = image;
        this.mTitleBarAlignment = i;
    }

    public void setTitleBarDvc(String str, SpriteObject spriteObject, int i) {
        setTitleBar(str, null, i);
        this.mHasTitleBar = this.mHasTitleBar || spriteObject != null;
        this.mTitleBarSprite = spriteObject;
    }

    @Override // com.dchoc.toolkit.IMenu
    public void setVisible() {
        selectionChanged();
        this.mScrollingEvent = 0;
        this.mTitleBarUpdateTimer = 2000;
        this.mTitleBarScrollingOffset = 0;
    }

    public void stopScrolling() {
        this.mScrollingEvent = 0;
    }
}
