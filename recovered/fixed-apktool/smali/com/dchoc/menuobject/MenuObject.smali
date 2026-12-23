.class public Lcom/dchoc/menuobject/MenuObject;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IMenu;


# static fields
.field public static final ALIGNMENT_BOTTOM:I = 0x8

.field public static final ALIGNMENT_RIGHT:I = 0x4

.field private static final BACKGROUND_GRADIENT_SLIDE_HEIGHT:I = 0x1

.field private static final BORDER_THICKNESS:I = 0x4

.field private static final BOUNDS_HEIGHT:I = 0x3

.field private static final BOUNDS_SIZE:I = 0x4

.field private static final BOUNDS_WIDTH:I = 0x2

.field private static final BOUNDS_X:I = 0x0

.field private static final BOUNDS_Y:I = 0x1

.field private static final DEBUG_LAYOUT:Z = false

.field private static final ENABLE_BACKGROUND_GRADIENT:Z = true

.field private static final ENABLE_BORDERS:Z = true

.field private static final ENABLE_DAVINCI_ICONS:Z = true

.field private static final ENABLE_DAVINCI_SCROLL_ARROWS:Z = false

.field private static final ENABLE_EXAMPLE_HORIZONTAL_ARROWS:Z = false

.field private static final ENABLE_EXTENDED_ITEM_PARAMETERS:Z = false

.field private static final ENABLE_IMAGE_ICONS:Z = true

.field private static final ENABLE_INPUT_ITEMS:Z = false

.field private static final ENABLE_ITEM_BLINK:Z = false

.field private static final ENABLE_ITEM_SCROLLING:Z = true

.field private static final ENABLE_ITEM_SPECIFIC_TITLE_BARS:Z = false

.field private static final ENABLE_SLIDER_ITEMS:Z = false

.field private static final ENABLE_SMOOTH_TEXT_SCROLLING:Z = true

.field private static final ENABLE_SUB_MENUS:Z = false

.field private static final ENABLE_TABLE_ITEMS:Z = false

.field private static final ENABLE_TITLE_BARS:Z = true

.field private static final ENSURE_SCROLL_SCROLLED:I = 0x1

.field private static final ENSURE_SCROLL_STARTED:I = 0x0

.field private static final ENSURE_SCROLL_STOP_AFTER_SCROLLED:I = 0x2

.field public static final EXTENDED_PARAMETER_DEFAULT:I = -0x1

.field private static final HORIZONTAL_SCROLLING_DELAY:I = 0x28

.field private static final HORIZONTAL_SCROLLING_TURNOVER_DELAY:I = 0x7d0

.field private static final INPUT_CURSOR_BLINK_DURATION:I = 0x3e8

.field private static final INPUT_KEY_VARIATION_DELAY:I = 0x2ee

.field private static final INVALID_DRAWING_COORDINATE:I = 0x7fffffff

.field private static final INVALID_ITEM_INDEX:I = -0x1

.field public static final ITEM_ICON_INDEX_LOCKED:I = 0x2

.field public static final ITEM_ICON_INDEX_NOT_SELECTED:I = 0x0

.field public static final ITEM_ICON_INDEX_SELECTED:I = 0x1

.field public static final ITEM_ICON_INDEX_SETTING_OFF:I = 0x3

.field private static final ITEM_INDEX_TITLE_BAR:I = -0x2

.field public static final ITEM_STATE_LOCKED:I = 0x1

.field public static final ITEM_STATE_NORMAL:I = 0x0

.field private static final ITEM_TYPE_INPUT_BOX:I = 0x3

.field private static final ITEM_TYPE_SLIDER:I = 0x4

.field private static final ITEM_TYPE_SUB_MENU:I = 0x7

.field private static final ITEM_TYPE_SWITCH:I = 0x5

.field private static final ITEM_TYPE_TABLE:I = 0x6

.field private static final ITEM_X_MARGIN:I = 0x8

.field private static final ITEM_Y_MARGIN:I = 0x6

.field private static final LINE_VISIBLE_TIME:I = 0x7d0

.field public static final SCREEN_TYPE_EXAMPLE_HORIZONTAL_ARROWS:I = 0x64

.field public static final SCREEN_TYPE_MENU_COMBINER:I = 0x3

.field private static final SCROLLING_DIRECTION_LEFT:I = 0x0

.field private static final SCROLLING_DIRECTION_RIGHT:I = 0x1

.field private static final SCROLLING_EVENT_DOWN:I = 0x1

.field private static final SCROLLING_EVENT_NONE:I = 0x0

.field private static final SCROLLING_EVENT_UP:I = 0x2

.field private static final SCROLL_ANIMATION_INDEX_CLICKED:I = 0x1

.field private static final SCROLL_ANIMATION_INDEX_NORMAL:I = 0x0

.field private static final SCROLL_ANIMATION_INDEX_PRESSED:I = 0x2

.field private static final SLIDER_SECTION_WIDTH:I = 0xc

.field public static final STYLE_BLANK:I = 0x1

.field public static final STYLE_BOX:I = 0x4

.field public static final STYLE_BOX_EMBEDDED_TITLE_BAR:I = 0x5

.field public static final STYLE_DEFAULT:I = 0x2

.field public static final STYLE_FULL_SCREEN:I = 0x3

.field public static final STYLE_SUB_MENU:I = 0x6

.field public static final STYLE_SUB_MENU_BORDERS:I = 0x7

.field public static final STYLE_TRANSPARENT:I = 0x2

.field private static final TABLE_CELL_X_BORDER:I = 0x4

.field public static final TABLE_COLUMN_WEIGHT_COMPACT:I = -0x1

.field private static final TEXT_LINE_Y_MARGIN:I = 0x2

.field private static final TITLE_BAR_GRADIENT_SLIDE_HEIGHT:I = 0x2

.field private static final USE_VERTICAL_INPUT_CURSOR:Z = true

.field private static final VERTICAL_SCROLLING_LINE_DELAY:I = 0x12c

.field private static mScrollDownAnimations:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mScrollUpAnimations:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smDefaultSelectionFont:Lcom/dchoc/imagefont/ImageFont;

.field private static smDefaultTextFont:Lcom/dchoc/imagefont/ImageFont;

.field private static smDefaultTitleBarFont:Lcom/dchoc/imagefont/ImageFont;

.field private static smDisableArrowUpdate:Z

.field private static smLineVector:Ljava/util/Vector;

.field private static smScrollArrowDownSpace:I

.field private static smScrollArrowLeftSpace:I

.field private static smScrollArrowRightSpace:I

.field private static smScrollArrowUpSpace:I

.field private static smScrollDownAnimations:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smScrollImage:Ljavax/microedition/lcdui/Image;

.field private static smScrollLeftAnimations:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smScrollRightAnimations:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smScrollUpAnimations:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smSplitStringFont:Lcom/dchoc/imagefont/ImageFont;


# instance fields
.field private mBackgroundColor:I

.field private mBackgroundGradientColor:I

.field private mBlinkingTimer:I

.field private mCurrentPage:I

.field private mEnableBackground:Z

.field private mEnableBorders:Z

.field private mEnsureScrollOnce:I

.field private mHasSeveralSubMenus:Z

.field private mHasTitleBar:Z

.field private mHeight:I

.field private mInputBoxHeight:I

.field private mInputChars:[C

.field private mInputCursorBlinkTimer:I

.field private mInputEditing:Z

.field private mInputItemMappingTypes:[I

.field private mInputItemTexts:[Ljava/lang/StringBuffer;

.field private mInputKeyVariation:I

.field private mInputKeyVariationTimer:I

.field private mInputKeyVariationTimerShouldDecrease:Z

.field private mInputPreviousKey:I

.field private mInputTextPosition:I

.field private mItemAlignment:I

.field private mItemAlignments:[I

.field private mItemAreaHeight:I

.field private mItemAreaWidth:I

.field private mItemAreaX:I

.field private mItemAreaY:I

.field private mItemBlinkSequence:[[I

.field private mItemBounds:[I

.field private mItemCornerRows:[I

.field private mItemEvents:[I

.field private mItemFont:[Lcom/dchoc/imagefont/ImageFont;

.field private mItemIcons:[[Ljavax/microedition/lcdui/Image;

.field private mItemImageAreaWidths:[I

.field private mItemMargins:[I

.field private mItemSourceTexts:[Ljava/lang/String;

.field private mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

.field private mItemStates:[I

.field private mItemTextAreaWidths:[I

.field private mItemTexts:[[Ljava/lang/String;

.field private mItemTitleBarSourceTexts:[Ljava/lang/String;

.field private mItemTitleBarTexts:[[Ljava/lang/String;

.field private mItemTypes:[I

.field private mLastDrawX:I

.field private mLastDrawY:I

.field private final mLastMenuEvent:[I

.field private mLooseItemAreaAlignment:Z

.field private mMaxItemCount:I

.field private mNewMenuEventAvailable:Z

.field private mPageBreaks:[I

.field private mPageHeight:I

.field private mScreenMaxHeight:I

.field private mScreenMaxWidth:I

.field private mScreenMinX:I

.field private mScreenMinY:I

.field private mScreenSoftkeyAreaHeight:I

.field private mScreenType:I

.field private mScreenXMargin:I

.field private mScreenYMargin:I

.field private mScrollArrowDownY:I

.field private mScrollArrowUpY:I

.field private mScrollArrowX:I

.field private mScrollingAreaHeight:I

.field private mScrollingEvent:I

.field private mScrollingTimer:I

.field private mSelectedIndex:I

.field private mSelectedItemBackgroundColor:I

.field private mSelectedItemScrollingDirection:I

.field private mSelectedItemScrollingOffset:I

.field private mSelectedItemUpdateTimer:I

.field private mSelectedItemVisibleLine:I

.field private mSelectionFont:Lcom/dchoc/imagefont/ImageFont;

.field private mSelectionFontHeight:I

.field private mSelectionItemHeight:I

.field private mSelectionItemsPerScreen:I

.field private mSeparateTitleBarBackground:Z

.field private mSettingItemImageAreaWidths:[I

.field private mSettingItemTextAreaWidths:[I

.field private mSettingItemValueCounts:[I

.field private mSettingItemValues:[I

.field private final mSoftKeys:[I

.field private mStyle:I

.field private mSubMenus:[Lcom/dchoc/menuobject/MenuObject;

.field private mSwitchItemIcons:[[Ljavax/microedition/lcdui/Image;

.field private mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

.field private mSwitchItemTexts:[[Ljava/lang/String;

.field private mTableItemColumnAlignments:[[I

.field private mTableItemColumnWeights:[[I

.field private mTableItemColumnWidths:[[I

.field private mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

.field private mTableItemRowHeights:[[I

.field private mTableItemSourceTexts:[[Ljava/lang/String;

.field private mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

.field private mTableItemTexts:[[[Ljava/lang/String;

.field private mTemporaryScrollingDirection:I

.field private mTemporaryScrollingOffset:I

.field private mTemporaryUpdateTimer:I

.field private mTemporaryVisibleLine:I

.field private mTextFont:Lcom/dchoc/imagefont/ImageFont;

.field private mTextFontHeight:I

.field private mTitleBarAlignment:I

.field private mTitleBarBackgroundColor:I

.field private mTitleBarBackgroundGradientColor:I

.field private mTitleBarFont:Lcom/dchoc/imagefont/ImageFont;

.field private mTitleBarFontHeight:I

.field private mTitleBarHeight:I

.field private mTitleBarImage:Ljavax/microedition/lcdui/Image;

.field private mTitleBarImageAreaWidth:I

.field private mTitleBarScrollingDirection:I

.field private mTitleBarScrollingOffset:I

.field private mTitleBarSourceText:Ljava/lang/String;

.field private mTitleBarSprite:Lcom/dchoc/spriteobject/SpriteObject;

.field private mTitleBarText:[Ljava/lang/String;

.field private mTitleBarTextAreaWidth:I

.field private mTitleBarUpdateTimer:I

.field private mTitleBarVisibleLine:I

.field private mTitleBarX:I

.field private mTitleBarsOnTop:Z

.field private mVerticalScrollingOffset:I

.field private mWidth:I

.field private mX:I

.field private mY:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, v1, [I

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mLastMenuEvent:[I

    new-array v0, v1, [I

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    return-void
.end method

.method private calculateItemLayout(Z)V
    .locals 13

    iget-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mHasTitleBar:Z

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarHeight:I

    iget-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarsOnTop:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenYMargin:I

    add-int/2addr v0, v1

    :cond_0
    :goto_0
    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMinY:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMaxHeight:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenSoftkeyAreaHeight:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mHeight:I

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    sub-int v3, v2, v3

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenYMargin:I

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    sub-int v4, v1, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v6

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenYMargin:I

    sub-int/2addr v2, v3

    sget v3, Lcom/dchoc/menuobject/MenuObject;->smScrollArrowDownSpace:I

    sub-int/2addr v2, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    sub-int/2addr v1, v2

    sget v2, Lcom/dchoc/menuobject/MenuObject;->smScrollArrowUpSpace:I

    sub-int v7, v1, v2

    const/4 v4, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-eqz v1, :cond_7

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v5, 0x1

    if-ne v1, v5, :cond_1

    :cond_1
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    mul-int/lit8 v1, v1, 0x4

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemImageAreaWidths:[I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTextAreaWidths:[I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v5, 0x1

    if-ne v1, v5, :cond_2

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemCornerRows:[I

    :cond_2
    if-eqz v2, :cond_3

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemImageAreaWidths:[I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemTextAreaWidths:[I

    :cond_3
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-eqz v1, :cond_11

    :cond_4
    invoke-direct {p0, v4, v3, p1}, Lcom/dchoc/menuobject/MenuObject;->calculateItemSizes(IIZ)V

    const/4 v1, 0x0

    :goto_1
    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v1, v2, :cond_14

    invoke-direct {p0, v1}, Lcom/dchoc/menuobject/MenuObject;->getItemAlignment(I)I

    move-result v2

    and-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_13

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v3, v1, 0x4

    add-int/lit8 v3, v3, 0x0

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v8, v1, 0x4

    add-int/lit8 v8, v8, 0x2

    aget v5, v5, v8

    sub-int/2addr v4, v5

    shr-int/lit8 v4, v4, 0x1

    aput v4, v2, v3

    :cond_5
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenYMargin:I

    goto/16 :goto_0

    :cond_7
    const/4 v1, 0x0

    :goto_3
    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v1, v5, :cond_1

    invoke-direct {p0, v1}, Lcom/dchoc/menuobject/MenuObject;->getItemXMargin(I)I

    move-result v8

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v9, v5, v1

    if-eqz v9, :cond_9

    const/4 v5, 0x0

    move v12, v5

    move v5, v4

    move v4, v3

    move v3, v12

    :goto_4
    array-length v10, v9

    if-ge v3, v10, :cond_a

    aget-object v10, v9, v3

    if-eqz v10, :cond_8

    aget-object v10, v9, v3

    invoke-virtual {v10}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v10

    shl-int/lit8 v11, v8, 0x1

    add-int/2addr v10, v11

    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    move-result v5

    aget-object v10, v9, v3

    invoke-virtual {v10}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v10

    add-int/lit8 v10, v10, 0xc

    invoke-static {v4, v10}, Ljava/lang/Math;->max(II)I

    move-result v4

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_9
    move v5, v4

    move v4, v3

    :cond_a
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v9, v3, v1

    if-eqz v9, :cond_b

    const/4 v3, 0x0

    :goto_5
    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationCount()I

    move-result v10

    if-ge v3, v10, :cond_b

    const/4 v10, -0x2

    const/4 v11, 0x1

    invoke-virtual {v9, v3, v10, v11}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v10

    shl-int/lit8 v11, v8, 0x1

    add-int/2addr v10, v11

    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v10

    add-int/lit8 v10, v10, 0xc

    invoke-static {v4, v10}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_b
    move v12, v4

    move v4, v5

    move v5, v12

    if-nez v2, :cond_c

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v2, v2, v1

    const/4 v3, 0x5

    if-ne v2, v3, :cond_e

    :cond_c
    const/4 v2, 0x1

    :goto_6
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v3, v3, v1

    const/4 v8, 0x5

    if-ne v3, v8, :cond_10

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v8, v3, v1

    if-eqz v8, :cond_f

    const/4 v3, 0x0

    :goto_7
    array-length v9, v8

    if-ge v3, v9, :cond_f

    aget-object v9, v8, v3

    if-eqz v9, :cond_d

    aget-object v9, v8, v3

    invoke-virtual {v9}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v9

    add-int/lit8 v9, v9, 0xc

    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    :cond_d
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_e
    const/4 v2, 0x0

    goto :goto_6

    :cond_f
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v8, v3, v1

    if-eqz v8, :cond_10

    const/4 v3, 0x0

    :goto_8
    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationCount()I

    move-result v9

    if-ge v3, v9, :cond_10

    const/4 v9, -0x2

    const/4 v10, 0x1

    invoke-virtual {v8, v3, v9, v10}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v9

    add-int/lit8 v9, v9, 0xc

    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_10
    move v3, v5

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    :cond_11
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionFontHeight:I

    add-int/lit8 v1, v1, 0xc

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemFont:[Lcom/dchoc/imagefont/ImageFont;

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    :goto_9
    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v1, v2, :cond_4

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemFont:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v2, v2, v1

    if-eqz v2, :cond_12

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mItemFont:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v5, v5, v1

    invoke-virtual {v5}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v5

    add-int/lit8 v5, v5, 0xc

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_13
    invoke-direct {p0, v1}, Lcom/dchoc/menuobject/MenuObject;->getItemAlignment(I)I

    move-result v2

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v3, v1, 0x4

    add-int/lit8 v3, v3, 0x0

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v8, v1, 0x4

    add-int/lit8 v8, v8, 0x2

    aget v5, v5, v8

    sub-int/2addr v4, v5

    aput v4, v2, v3

    goto/16 :goto_2

    :cond_14
    const/4 v3, 0x0

    :goto_a
    if-eqz v3, :cond_16

    sget v1, Lcom/dchoc/menuobject/MenuObject;->smScrollArrowUpSpace:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    iput v7, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mWidth:I

    shr-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowX:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    sget v2, Lcom/dchoc/menuobject/MenuObject;->smScrollArrowUpSpace:I

    sub-int/2addr v1, v2

    sget v2, Lcom/dchoc/menuobject/MenuObject;->smScrollArrowUpSpace:I

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowUpY:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    add-int/2addr v1, v2

    sget v2, Lcom/dchoc/menuobject/MenuObject;->smScrollArrowDownSpace:I

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowDownY:I

    :goto_b
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_19

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    add-int/lit8 v1, v1, 0x6

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    add-int/lit8 v1, v1, -0xc

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    if-nez p1, :cond_19

    const/4 v2, 0x0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    move v4, v2

    :goto_c
    add-int/lit8 v2, v1, -0x1

    if-ltz v2, :cond_18

    if-nez v4, :cond_15

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v1, v1, v2

    if-eqz v1, :cond_17

    :cond_15
    const/4 v1, 0x1

    :goto_d
    move v4, v1

    move v1, v2

    goto :goto_c

    :cond_16
    iput v6, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    goto :goto_b

    :cond_17
    const/4 v1, 0x0

    goto :goto_d

    :cond_18
    if-eqz v4, :cond_19

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    rem-int/2addr v4, v1

    shr-int/lit8 v4, v4, 0x1

    add-int/2addr v2, v4

    iput v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    div-int/2addr v2, v1

    mul-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    :cond_19
    const/4 v2, 0x0

    const/4 v1, 0x0

    :goto_e
    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v1, v4, :cond_1b

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v5, v1, 0x4

    add-int/lit8 v5, v5, 0x1

    aput v2, v4, v5

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v5, v1, 0x4

    add-int/lit8 v5, v5, 0x3

    aget v4, v4, v5

    add-int/2addr v2, v4

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1a

    if-eqz v2, :cond_1a

    add-int/lit8 v2, v2, -0x1

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v4, v4, 0x2

    div-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x1

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v4, v4, 0x2

    mul-int/2addr v2, v4

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_1b
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-lez v1, :cond_1c

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    add-int/lit8 v2, v2, -0x1

    mul-int/lit8 v2, v2, 0x4

    add-int/lit8 v2, v2, 0x1

    aget v1, v1, v2

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    add-int/lit8 v4, v4, -0x1

    mul-int/lit8 v4, v4, 0x4

    add-int/lit8 v4, v4, 0x3

    aget v2, v2, v4

    add-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    :cond_1c
    if-eqz v3, :cond_1d

    const/4 v1, 0x0

    :goto_f
    if-nez v1, :cond_20

    return-void

    :cond_1d
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    if-le v1, v2, :cond_1e

    const/4 v1, 0x1

    goto :goto_f

    :cond_1e
    iget-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mLooseItemAreaAlignment:Z

    if-eqz v1, :cond_21

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v1, :cond_1f

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    div-int v1, v7, v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1f

    const/4 v1, 0x1

    goto :goto_f

    :cond_1f
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_21

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v1, v1, 0x2

    div-int v1, v7, v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_21

    const/4 v1, 0x1

    goto :goto_f

    :cond_20
    move v3, v1

    goto/16 :goto_a

    :cond_21
    move v1, v3

    goto :goto_f
.end method

.method private calculateItemSizes(IIZ)V
    .locals 13

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v0, v1, :cond_1a

    invoke-direct {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->getMenuItemFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v11

    invoke-direct {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->getItemXMargin(I)I

    move-result v12

    const/4 v2, 0x0

    const/4 v1, 0x0

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v3, v3, v0

    if-eqz v3, :cond_3

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v1, v1, v0

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v1

    shl-int/lit8 v2, v12, 0x1

    add-int/2addr v2, v1

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v1, v1, v0

    const/4 v3, 0x0

    aget-object v1, v1, v3

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v1

    :cond_0
    :goto_1
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemImageAreaWidths:[I

    aput v2, v3, v0

    const/4 v6, 0x0

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v3, v3, v0

    const/4 v4, 0x5

    if-ne v3, v4, :cond_1d

    const/4 v4, 0x0

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v5, v3, v0

    if-eqz v5, :cond_4

    const/4 v3, 0x0

    :goto_2
    array-length v8, v5

    if-ge v3, v8, :cond_4

    aget-object v8, v5, v3

    if-eqz v8, :cond_1

    aget-object v8, v5, v3

    invoke-virtual {v8}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v8

    shl-int/lit8 v9, v12, 0x1

    add-int/2addr v8, v9

    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    move v1, p2

    move v2, p1

    goto :goto_1

    :cond_3
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v3, v3, v0

    if-eqz v3, :cond_0

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    shl-int/lit8 v2, v12, 0x1

    add-int/2addr v2, v1

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v1

    goto :goto_1

    :cond_4
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v5, v3, v0

    if-eqz v5, :cond_5

    const/4 v3, 0x0

    :goto_3
    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationCount()I

    move-result v8

    if-ge v3, v8, :cond_5

    const/4 v8, -0x2

    const/4 v9, 0x1

    invoke-virtual {v5, v3, v8, v9}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v8

    shl-int/lit8 v9, v12, 0x1

    add-int/2addr v8, v9

    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_5
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemImageAreaWidths:[I

    aput v4, v3, v0

    const/4 v5, 0x0

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemTexts:[[Ljava/lang/String;

    aget-object v3, v3, v0

    if-eqz v3, :cond_8

    const/4 v3, 0x0

    :goto_4
    iget-object v8, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemTexts:[[Ljava/lang/String;

    aget-object v8, v8, v0

    array-length v8, v8

    if-ge v3, v8, :cond_7

    iget-object v8, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemTexts:[[Ljava/lang/String;

    aget-object v8, v8, v0

    aget-object v8, v8, v3

    if-eqz v8, :cond_6

    invoke-virtual {v7, v8}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_7
    shl-int/lit8 v3, v12, 0x1

    add-int/2addr v5, v3

    :cond_8
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemTextAreaWidths:[I

    aput v5, v3, v0

    add-int v3, v4, v5

    add-int/2addr v3, v6

    :goto_5
    const/4 v5, 0x0

    const/4 v4, 0x0

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v8, 0x1

    if-ne v6, v8, :cond_e

    iget-object v6, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v6, v6, v0

    if-eqz v6, :cond_d

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v4, v4, v0

    const/4 v5, 0x0

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v4

    shl-int/lit8 v5, v12, 0x1

    add-int/2addr v5, v4

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v4, v4, v0

    const/4 v6, 0x0

    aget-object v4, v4, v6

    invoke-virtual {v4}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v6, v6, 0x2

    div-int/2addr v4, v6

    add-int/lit8 v4, v4, 0x1

    :cond_9
    :goto_6
    iget-object v6, p0, Lcom/dchoc/menuobject/MenuObject;->mItemCornerRows:[I

    aput v4, v6, v0

    :cond_a
    :goto_7
    iget-object v6, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v6, v6, v0

    iget-object v8, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSourceTexts:[Ljava/lang/String;

    aget-object v8, v8, v0

    if-eqz v8, :cond_1c

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-eqz v6, :cond_f

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v6, :cond_10

    move-object v6, v7

    :goto_8
    sput-object v6, Lcom/dchoc/menuobject/MenuObject;->smSplitStringFont:Lcom/dchoc/imagefont/ImageFont;

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    shl-int/lit8 v9, v12, 0x1

    sub-int/2addr v6, v9

    sub-int/2addr v6, v3

    invoke-static {v8, v6, v5, v4}, Lcom/dchoc/menuobject/MenuObject;->splitString(Ljava/lang/String;III)[Ljava/lang/String;

    move-result-object v6

    move-object v10, v6

    :goto_9
    if-eqz v10, :cond_17

    iget-object v6, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    iget v8, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-eqz v8, :cond_b

    move-object v7, v6

    :cond_b
    const/4 v8, 0x0

    const/4 v6, 0x0

    :goto_a
    array-length v9, v10

    if-ge v6, v9, :cond_11

    aget-object v9, v10, v6

    invoke-virtual {v7, v9}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v9

    if-ge v6, v4, :cond_c

    add-int/2addr v9, v5

    :cond_c
    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    :cond_d
    iget-object v6, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v6, v6, v0

    if-eqz v6, :cond_9

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v4

    shl-int/lit8 v5, v12, 0x1

    add-int/2addr v5, v4

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v6, v6, 0x2

    div-int/2addr v4, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_e
    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v6, :cond_a

    add-int/2addr v3, v2

    goto :goto_7

    :cond_f
    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v8, v6, v9

    move-object v10, v6

    goto :goto_9

    :cond_10
    iget-object v6, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    goto :goto_8

    :cond_11
    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    sub-int/2addr v4, v3

    shl-int/lit8 v5, v12, 0x1

    sub-int/2addr v4, v5

    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTextAreaWidths:[I

    shl-int/lit8 v6, v12, 0x1

    add-int/2addr v4, v6

    aput v4, v5, v0

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTextAreaWidths:[I

    aget v4, v4, v0

    add-int/2addr v4, v3

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-eqz v3, :cond_16

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    array-length v5, v10

    mul-int/2addr v3, v5

    array-length v5, v10

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v3, v5

    :goto_b
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-nez p3, :cond_12

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSourceTexts:[Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v5, v3, v0

    :cond_12
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aput-object v10, v3, v0

    move v3, v4

    :cond_13
    :goto_c
    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1b

    if-nez v10, :cond_1b

    add-int/2addr v3, v2

    move v2, v3

    :goto_d
    if-nez p3, :cond_14

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v3, v3, v0

    const/4 v4, 0x5

    if-eq v3, v4, :cond_18

    :cond_14
    :goto_e
    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-eqz v3, :cond_19

    :cond_15
    :goto_f
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v4, v0, 0x4

    add-int/lit8 v4, v4, 0x2

    aput v2, v3, v4

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v3, v0, 0x4

    add-int/lit8 v3, v3, 0x3

    aput v1, v2, v3

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_16
    add-int/lit8 v3, v11, 0xc

    goto :goto_b

    :cond_17
    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v4, v4, v0

    if-nez v4, :cond_13

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v4, v4, v0

    if-nez v4, :cond_13

    const/4 v1, 0x0

    goto :goto_c

    :cond_18
    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    goto :goto_e

    :cond_19
    if-lez v1, :cond_15

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    goto :goto_f

    :cond_1a
    return-void

    :cond_1b
    move v2, v3

    goto :goto_d

    :cond_1c
    move-object v10, v6

    goto/16 :goto_9

    :cond_1d
    move v3, v6

    goto/16 :goto_5
.end method

.method private calculateTableItemLayout(IZ)V
    .locals 19

    invoke-direct/range {p0 .. p1}, Lcom/dchoc/menuobject/MenuObject;->getItemXMargin(I)I

    move-result v8

    move-object/from16 v0, p0

    iget v1, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    shl-int/lit8 v2, v8, 0x1

    sub-int v4, v1, v2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemColumnWeights:[[I

    aget-object v9, v1, p1

    array-length v10, v9

    const/4 v1, 0x0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    aget-object v2, v2, p1

    if-eqz v2, :cond_4

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    aget-object v1, v1, p1

    array-length v1, v1

    :cond_0
    :goto_0
    div-int v11, v1, v10

    new-array v12, v10, [I

    new-array v13, v11, [I

    new-array v14, v1, [[Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemColumnWidths:[[I

    aput-object v12, v2, p1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemRowHeights:[[I

    aput-object v13, v2, p1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemTexts:[[[Ljava/lang/String;

    aput-object v14, v2, p1

    const/4 v7, 0x0

    move v3, v4

    :goto_1
    if-ge v7, v10, :cond_7

    aget v2, v9, v7

    const/4 v6, -0x1

    if-ne v2, v6, :cond_1b

    const/4 v2, 0x0

    move v6, v7

    :goto_2
    if-ge v6, v1, :cond_6

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    aget-object v15, v15, p1

    if-eqz v15, :cond_1

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    aget-object v15, v15, p1

    aget-object v15, v15, v6

    if-eqz v15, :cond_1

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    aget-object v15, v15, p1

    aget-object v15, v15, v6

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    invoke-virtual {v0, v15}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v16

    move/from16 v0, v16

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v16, 0x1

    move/from16 v0, v16

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    aput-object v15, v16, v17

    aput-object v16, v14, v6

    :cond_1
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v15, v15, p1

    if-eqz v15, :cond_2

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v15, v15, p1

    aget-object v15, v15, v6

    if-eqz v15, :cond_2

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v15, v15, p1

    aget-object v15, v15, v6

    invoke-virtual {v15}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v15

    invoke-static {v2, v15}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_2
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v15, v15, p1

    if-eqz v15, :cond_3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v15, v15, p1

    aget-object v15, v15, v6

    if-eqz v15, :cond_3

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v15, v15, p1

    aget-object v15, v15, v6

    invoke-virtual {v15}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v15

    invoke-static {v2, v15}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_3
    add-int/2addr v6, v10

    goto/16 :goto_2

    :cond_4
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v2, v2, p1

    if-eqz v2, :cond_5

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v1, v1, p1

    array-length v1, v1

    goto/16 :goto_0

    :cond_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v2, v2, p1

    if-eqz v2, :cond_0

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v1, v1, p1

    array-length v1, v1

    goto/16 :goto_0

    :cond_6
    add-int/lit8 v2, v2, 0x8

    aput v2, v12, v7

    sub-int v2, v3, v2

    :goto_3
    add-int/lit8 v7, v7, 0x1

    move v3, v2

    goto/16 :goto_1

    :cond_7
    const/4 v1, 0x0

    :goto_4
    if-ge v1, v10, :cond_9

    aget v2, v9, v1

    const/4 v6, -0x1

    if-eq v2, v6, :cond_8

    aget v2, v9, v1

    mul-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x64

    aput v2, v12, v1

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_9
    const/4 v1, 0x0

    move v2, v4

    :goto_5
    if-ge v1, v10, :cond_a

    aget v3, v12, v1

    sub-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_a
    add-int/lit8 v1, v10, -0x1

    aget v3, v12, v1

    add-int/2addr v2, v3

    aput v2, v12, v1

    const/4 v1, 0x0

    const/4 v3, 0x0

    move v7, v5

    move v5, v1

    :goto_6
    if-ge v5, v11, :cond_10

    const/4 v2, 0x0

    const/4 v1, 0x0

    move/from16 v18, v1

    move v1, v2

    move/from16 v2, v18

    :goto_7
    if-ge v2, v10, :cond_f

    aget v6, v9, v2

    const/4 v14, -0x1

    if-eq v6, v14, :cond_b

    aget v6, v12, v2

    add-int/lit8 v6, v6, -0x8

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    aget-object v14, v14, p1

    if-eqz v14, :cond_b

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    aget-object v14, v14, p1

    aget-object v14, v14, v3

    if-eqz v14, :cond_b

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemTexts:[[[Ljava/lang/String;

    aget-object v14, v14, p1

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    aget-object v15, v15, p1

    aget-object v15, v15, v3

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    invoke-static {v15, v0, v6}, Lcom/dchoc/menuobject/MenuObject;->splitString(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;I)[Ljava/lang/String;

    move-result-object v6

    aput-object v6, v14, v3

    :cond_b
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v6, v6, p1

    if-eqz v6, :cond_d

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v6, v6, p1

    aget-object v6, v6, v3

    if-eqz v6, :cond_d

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v6, v6, p1

    aget-object v6, v6, v3

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_c
    :goto_8
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_d
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v6, v6, p1

    if-eqz v6, :cond_e

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v6, v6, p1

    aget-object v6, v6, v3

    if-eqz v6, :cond_e

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v6, v6, p1

    aget-object v6, v6, v3

    invoke-virtual {v6}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_8

    :cond_e
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    aget-object v6, v6, p1

    if-eqz v6, :cond_c

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    aget-object v6, v6, p1

    aget-object v6, v6, v3

    if-eqz v6, :cond_c

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemTexts:[[[Ljava/lang/String;

    aget-object v6, v6, p1

    aget-object v6, v6, v3

    array-length v6, v6

    move-object/from16 v0, p0

    iget v14, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    mul-int/2addr v6, v14

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_8

    :cond_f
    add-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, -0x1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v2, v2, 0x2

    div-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v2, v2, 0x2

    mul-int/2addr v1, v2

    aput v1, v13, v5

    add-int v2, v7, v1

    add-int/lit8 v1, v5, 0x1

    move v5, v1

    move v7, v2

    goto/16 :goto_6

    :cond_10
    if-eqz p2, :cond_1a

    const/4 v4, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x0

    move v6, v2

    :goto_9
    if-ge v6, v10, :cond_15

    aget v2, v9, v6

    const/4 v3, -0x1

    if-eq v2, v3, :cond_19

    const/4 v3, 0x0

    const/4 v2, 0x0

    move v5, v2

    move v2, v3

    move v3, v1

    :goto_a
    if-ge v5, v11, :cond_14

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v1, v1, p1

    if-eqz v1, :cond_12

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v1, v1, p1

    aget-object v1, v1, v3

    if-eqz v1, :cond_12

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v1, v1, p1

    aget-object v1, v1, v3

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_11
    :goto_b
    add-int/lit8 v1, v5, 0x1

    add-int/lit8 v3, v3, 0x1

    move v5, v1

    goto :goto_a

    :cond_12
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v1, v1, p1

    if-eqz v1, :cond_13

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v1, v1, p1

    aget-object v1, v1, v3

    if-eqz v1, :cond_13

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v1, v1, p1

    aget-object v1, v1, v3

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_b

    :cond_13
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemTexts:[[[Ljava/lang/String;

    aget-object v1, v1, p1

    if-eqz v1, :cond_11

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemTexts:[[[Ljava/lang/String;

    aget-object v1, v1, p1

    aget-object v1, v1, v3

    if-eqz v1, :cond_11

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemTexts:[[[Ljava/lang/String;

    aget-object v1, v1, p1

    aget-object v13, v1, v3

    const/4 v1, 0x0

    :goto_c
    array-length v14, v13

    if-ge v1, v14, :cond_11

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    aget-object v15, v13, v1

    invoke-virtual {v14, v15}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v14

    invoke-static {v2, v14}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_14
    add-int/lit8 v1, v2, 0x8

    mul-int/lit8 v1, v1, 0x64

    aget v2, v9, v6

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    aget v2, v9, v6

    div-int/2addr v1, v2

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v2, v1

    move v1, v3

    :goto_d
    add-int/lit8 v3, v6, 0x1

    move v6, v3

    move v4, v2

    goto/16 :goto_9

    :cond_15
    const/4 v2, 0x0

    const/4 v1, 0x0

    move v3, v2

    move v2, v1

    move v1, v4

    :goto_e
    if-ge v2, v10, :cond_17

    aget v5, v9, v2

    const/4 v6, -0x1

    if-eq v5, v6, :cond_16

    aget v5, v9, v2

    mul-int/2addr v5, v4

    div-int/lit8 v5, v5, 0x64

    aput v5, v12, v2

    aget v5, v12, v2

    sub-int/2addr v1, v5

    :cond_16
    aget v5, v12, v2

    add-int/2addr v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_17
    add-int/lit8 v2, v10, -0x1

    aget v4, v12, v2

    add-int/2addr v4, v1

    aput v4, v12, v2

    add-int/2addr v1, v3

    :goto_f
    if-nez p2, :cond_18

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSourceTexts:[[Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v3, v2, p1

    :cond_18
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v3, p1, 0x4

    add-int/lit8 v3, v3, 0x2

    shl-int/lit8 v4, v8, 0x1

    add-int/2addr v1, v4

    aput v1, v2, v3

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v2, p1, 0x4

    add-int/lit8 v2, v2, 0x3

    aput v7, v1, v2

    return-void

    :cond_19
    move v2, v4

    goto :goto_d

    :cond_1a
    move v1, v4

    goto :goto_f

    :cond_1b
    move v2, v3

    goto/16 :goto_3
.end method

.method private calculateTitleBarLayout(Z)V
    .locals 8

    const/4 v5, 0x1

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mHasTitleBar:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarImage:Ljavax/microedition/lcdui/Image;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v0

    add-int/lit8 v2, v0, 0x10

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v0

    :goto_0
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v3, :cond_0

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    add-int/lit8 v2, v0, 0x10

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    :cond_0
    iput v2, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarImageAreaWidth:I

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarFontHeight:I

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0xc

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarHeight:I

    iget-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarsOnTop:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMaxWidth:I

    :goto_1
    add-int/lit8 v3, v0, -0x10

    sub-int/2addr v3, v2

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSourceText:Ljava/lang/String;

    if-eqz v3, :cond_1

    new-array v3, v5, [Ljava/lang/String;

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSourceText:Ljava/lang/String;

    aput-object v4, v3, v1

    iput-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarText:[Ljava/lang/String;

    :cond_1
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarText:[Ljava/lang/String;

    if-eqz v3, :cond_9

    move v3, v1

    move v4, v1

    :goto_2
    iget-object v6, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarText:[Ljava/lang/String;

    array-length v6, v6

    if-ge v3, v6, :cond_3

    iget-object v6, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v7, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarText:[Ljava/lang/String;

    aget-object v7, v7, v3

    invoke-virtual {v6, v7}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mWidth:I

    goto :goto_1

    :cond_3
    if-nez p1, :cond_4

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSourceText:Ljava/lang/String;

    :cond_4
    move v3, v5

    :goto_3
    if-eqz v3, :cond_6

    sub-int v3, v0, v2

    add-int/lit8 v3, v3, -0x10

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/lit8 v3, v3, 0x10

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarTextAreaWidth:I

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarTextAreaWidth:I

    add-int/2addr v2, v3

    :goto_4
    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarX:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarAlignment:I

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_7

    sub-int/2addr v0, v2

    shr-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarX:I

    :cond_5
    :goto_5
    return-void

    :cond_6
    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarTextAreaWidth:I

    goto :goto_4

    :cond_7
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarAlignment:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_5

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarX:I

    goto :goto_5

    :cond_8
    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarHeight:I

    goto :goto_5

    :cond_9
    move v3, v1

    move v4, v1

    goto :goto_3

    :cond_a
    move v0, v1

    move v2, v1

    goto/16 :goto_0
.end method

.method private drawBackground(Ljavax/microedition/lcdui/Graphics;IIII)V
    .locals 8

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundColor:I

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundGradientColor:I

    const/4 v7, 0x1

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-static/range {v0 .. v7}, Lcom/dchoc/menuobject/MenuObject;->drawGradientRect(Ljavax/microedition/lcdui/Graphics;IIIIIII)V

    return-void
.end method

.method private drawBorders(Ljavax/microedition/lcdui/Graphics;IIII)V
    .locals 8

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Graphics;->getClipX()I

    move-result v0

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v1

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Graphics;->getClipWidth()I

    move-result v2

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v3

    invoke-virtual {p1, p2, p3, p4, p5}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    const/16 v4, 0xff

    invoke-virtual {p1, v4}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    add-int/lit8 v4, p4, -0x1

    add-int/lit8 v5, p5, -0x1

    invoke-virtual {p1, p2, p3, v4, v5}, Ljavax/microedition/lcdui/Graphics;->drawRect(IIII)V

    add-int/lit8 v4, p2, 0x1

    add-int/lit8 v5, p3, 0x1

    add-int/lit8 v6, p4, -0x3

    add-int/lit8 v7, p5, -0x3

    invoke-virtual {p1, v4, v5, v6, v7}, Ljavax/microedition/lcdui/Graphics;->drawRect(IIII)V

    add-int/lit8 v4, p2, 0x3

    add-int/lit8 v5, p3, 0x3

    add-int/lit8 v6, p4, -0x7

    add-int/lit8 v7, p5, -0x7

    invoke-virtual {p1, v4, v5, v6, v7}, Ljavax/microedition/lcdui/Graphics;->drawRect(IIII)V

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundColor:I

    invoke-virtual {p1, v4}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    add-int/lit8 v4, p2, 0x2

    add-int/lit8 v5, p3, 0x2

    add-int/lit8 v6, p4, -0x5

    add-int/lit8 v7, p5, -0x5

    invoke-virtual {p1, v4, v5, v6, v7}, Ljavax/microedition/lcdui/Graphics;->drawRect(IIII)V

    invoke-virtual {p1, v0, v1, v2, v3}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    return-void
.end method

.method private drawExampleHorizontalArrowsScreen(Ljavax/microedition/lcdui/Graphics;II)V
    .locals 0

    return-void
.end method

.method public static drawGradientRect(Ljavax/microedition/lcdui/Graphics;IIIIIII)V
    .locals 14

    move/from16 v0, p5

    move/from16 v1, p6

    if-eq v0, v1, :cond_1

    const/high16 v2, 0xff0000

    and-int v2, v2, p5

    shr-int/lit8 v4, v2, 0x10

    const v2, 0xff00

    and-int v2, v2, p5

    shr-int/lit8 v5, v2, 0x8

    move/from16 v0, p5

    and-int/lit16 v6, v0, 0xff

    const/high16 v2, 0xff0000

    and-int v2, v2, p6

    shr-int/lit8 v2, v2, 0x10

    sub-int v7, v2, v4

    const v2, 0xff00

    and-int v2, v2, p6

    shr-int/lit8 v2, v2, 0x8

    sub-int v8, v2, v5

    move/from16 v0, p6

    and-int/lit16 v2, v0, 0xff

    sub-int v9, v2, v6

    const/4 v2, 0x0

    move v3, v2

    move/from16 v2, p7

    :goto_0
    move/from16 v0, p4

    if-ge v3, v0, :cond_2

    add-int v10, v3, v2

    move/from16 v0, p4

    if-le v10, v0, :cond_0

    sub-int v2, p4, v3

    :cond_0
    mul-int v10, v3, v7

    add-int/lit8 v11, p4, -0x1

    div-int/2addr v10, v11

    add-int/2addr v10, v4

    mul-int v11, v3, v8

    add-int/lit8 v12, p4, -0x1

    div-int/2addr v11, v12

    add-int/2addr v11, v5

    mul-int v12, v3, v9

    add-int/lit8 v13, p4, -0x1

    div-int/2addr v12, v13

    add-int/2addr v12, v6

    invoke-virtual {p0, v10, v11, v12}, Ljavax/microedition/lcdui/Graphics;->setColor(III)V

    add-int v10, p2, v3

    move/from16 v0, p3

    invoke-virtual {p0, p1, v10, v0, v2}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    add-int/2addr v3, v2

    goto :goto_0

    :cond_1
    move/from16 v0, p5

    invoke-virtual {p0, v0}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    invoke-virtual/range {p0 .. p4}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    :cond_2
    return-void
.end method

.method private drawInput(Ljavax/microedition/lcdui/Graphics;IIIII)V
    .locals 0

    return-void
.end method

.method private drawItem(Ljavax/microedition/lcdui/Graphics;IIIIII)V
    .locals 9

    invoke-direct {p0, p2}, Lcom/dchoc/menuobject/MenuObject;->getItemXMargin(I)I

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTextAreaWidths:[I

    aget v8, v0, p2

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemImageAreaWidths:[I

    aget v0, v0, p2

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    if-lez v8, :cond_2

    const/4 v0, 0x0

    :cond_0
    :goto_0
    add-int v1, p3, v0

    invoke-direct {p0, p2}, Lcom/dchoc/menuobject/MenuObject;->getItemAlignment(I)I

    move-result v2

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_4

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v1, :cond_3

    add-int v1, p3, p5

    sub-int/2addr v1, v8

    sub-int v0, v1, v0

    add-int v3, v0, v8

    move v7, v0

    :goto_1
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemImageAreaWidths:[I

    aget v5, v0, p2

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, p4

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/menuobject/MenuObject;->drawItemIcon(Ljavax/microedition/lcdui/Graphics;IIIII)V

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, v7

    move v4, p4

    move v5, v8

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/menuobject/MenuObject;->drawItemText(Ljavax/microedition/lcdui/Graphics;IIIII)V

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v0, v0, p2

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    invoke-direct/range {p0 .. p6}, Lcom/dchoc/menuobject/MenuObject;->drawSwitch(Ljavax/microedition/lcdui/Graphics;IIIII)V

    :cond_1
    return-void

    :cond_2
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v1, :cond_0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-ne p2, v1, :cond_0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemBackgroundColor:I

    invoke-virtual {p1, v1}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaX:I

    add-int v1, v1, p7

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    invoke-virtual {p1, v1, p4, v2, p6}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    goto :goto_0

    :cond_3
    add-int v0, p3, p5

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemImageAreaWidths:[I

    aget v1, v1, p2

    sub-int v3, v0, v1

    move v7, p3

    goto :goto_1

    :cond_4
    move v7, v1

    move v3, p3

    goto :goto_1
.end method

.method private drawItemIcon(Ljavax/microedition/lcdui/Graphics;IIIII)V
    .locals 10

    const/4 v0, -0x2

    if-ne p2, v0, :cond_9

    const/4 v0, 0x1

    move v7, v0

    :goto_0
    const/4 v3, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x0

    const/4 v0, 0x0

    if-eqz v7, :cond_0

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Graphics;->getClipX()I

    move-result v3

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v2

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Graphics;->getClipWidth()I

    move-result v1

    invoke-virtual {p1}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v6

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v8

    invoke-virtual {p1, v4, v5, v6, v8}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    :cond_0
    move v4, v1

    move v5, v2

    move v6, v3

    move v3, v0

    if-nez v7, :cond_1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    :cond_1
    const/4 v0, 0x0

    move v2, v0

    :goto_1
    const/4 v0, 0x0

    if-eqz v7, :cond_e

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarImage:Ljavax/microedition/lcdui/Image;

    move-object v1, v0

    :goto_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v0

    sub-int v0, p5, v0

    shr-int/lit8 v0, v0, 0x1

    add-int v8, p3, v0

    if-nez v7, :cond_f

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v0, v0, p2

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v0, v0, p2

    array-length v0, v0

    iget-object v9, p0, Lcom/dchoc/menuobject/MenuObject;->mItemCornerRows:[I

    aget v9, v9, p2

    if-le v0, v9, :cond_13

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemCornerRows:[I

    aget v0, v0, p2

    iget v9, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v9, v9, 0x2

    mul-int/2addr v0, v9

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v9

    if-le v9, v0, :cond_2

    add-int/lit8 v0, v0, 0x2

    :cond_2
    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v9

    sub-int/2addr v0, v9

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, p4

    :goto_3
    const/16 v9, 0x14

    invoke-virtual {p1, v1, v8, v0, v9}, Ljavax/microedition/lcdui/Graphics;->drawImage(Ljavax/microedition/lcdui/Image;III)V

    :cond_3
    if-eqz v7, :cond_10

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSprite:Lcom/dchoc/spriteobject/SpriteObject;

    move-object v1, v0

    :goto_4
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationIndex()I

    move-result v0

    if-eq v2, v0, :cond_4

    const/4 v0, -0x2

    const/4 v8, 0x1

    invoke-virtual {v1, v2, v0, v8}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_4
    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    sub-int v0, p5, v0

    shr-int/lit8 v0, v0, 0x1

    add-int v2, p3, v0

    if-nez v7, :cond_5

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v0, :cond_11

    :cond_5
    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    sub-int v0, p6, v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr p4, v0

    :cond_6
    :goto_5
    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v2

    add-int/2addr v2, p4

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_7
    if-eqz v7, :cond_8

    invoke-virtual {p1, v6, v5, v4, v3}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    :cond_8
    return-void

    :cond_9
    const/4 v0, 0x0

    move v7, v0

    goto/16 :goto_0

    :cond_a
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    aget v0, v0, p2

    if-nez v0, :cond_c

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-ne v0, p2, :cond_b

    const/4 v0, 0x1

    :goto_6
    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v1, v1, p2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_d

    move v2, v0

    goto/16 :goto_1

    :cond_b
    const/4 v0, 0x0

    goto :goto_6

    :cond_c
    const/4 v0, 0x2

    goto :goto_6

    :cond_d
    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    aget v1, v1, p2

    if-nez v1, :cond_15

    const/4 v0, 0x3

    move v2, v0

    goto/16 :goto_1

    :cond_e
    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v1, v1, p2

    if-eqz v1, :cond_14

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v0, v0, p2

    aget-object v0, v0, v2

    move-object v1, v0

    goto/16 :goto_2

    :cond_f
    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v0

    sub-int v0, p6, v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, p4

    goto/16 :goto_3

    :cond_10
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p2

    move-object v1, v0

    goto :goto_4

    :cond_11
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v0, v0, p2

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v0, v0, p2

    array-length v0, v0

    iget-object v8, p0, Lcom/dchoc/menuobject/MenuObject;->mItemCornerRows:[I

    aget v8, v8, p2

    if-le v0, v8, :cond_6

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemCornerRows:[I

    aget v0, v0, p2

    iget v8, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v8, v8, 0x2

    mul-int/2addr v0, v8

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v8

    if-le v8, v0, :cond_12

    add-int/lit8 v0, v0, 0x2

    :cond_12
    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v8

    sub-int/2addr v0, v8

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr p4, v0

    goto/16 :goto_5

    :cond_13
    move v0, p4

    goto/16 :goto_3

    :cond_14
    move-object v1, v0

    goto/16 :goto_2

    :cond_15
    move v2, v0

    goto/16 :goto_1
.end method

.method private drawItemText(Ljavax/microedition/lcdui/Graphics;IIIII)V
    .locals 17

    const/16 v3, 0x8

    const/4 v2, -0x2

    move/from16 v0, p2

    if-ne v0, v2, :cond_2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarText:[Ljava/lang/String;

    move-object v4, v2

    move v8, v3

    :goto_0
    if-eqz v4, :cond_b

    add-int v5, p3, v8

    move-object/from16 v0, p0

    iget v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    const/4 v6, -0x2

    move/from16 v0, p2

    if-ne v0, v6, :cond_3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarFontHeight:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarFont:Lcom/dchoc/imagefont/ImageFont;

    move-object v7, v2

    move v2, v3

    :goto_1
    const/4 v3, -0x2

    move/from16 v0, p2

    if-eq v0, v3, :cond_9

    move-object/from16 v0, p0

    iget v3, v0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v6, 0x1

    if-ne v3, v6, :cond_9

    add-int/lit8 v9, v2, 0x2

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v3

    const/4 v4, 0x0

    move/from16 v0, p4

    if-ge v0, v2, :cond_0

    sub-int v4, v2, p4

    div-int/2addr v4, v9

    :cond_0
    add-int/2addr v2, v3

    mul-int v3, v4, v9

    add-int v3, v3, p4

    sub-int/2addr v2, v3

    if-nez v2, :cond_5

    const/4 v2, 0x0

    :goto_2
    add-int/2addr v2, v4

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v3, v3, p2

    array-length v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v10

    const/4 v3, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v11, 0x1

    if-ne v6, v11, :cond_1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mItemImageAreaWidths:[I

    aget v3, v2, p2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mItemCornerRows:[I

    aget v2, v2, p2

    :cond_1
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v0, v1}, Lcom/dchoc/menuobject/MenuObject;->getItemAlignment(I)I

    move-result v11

    move v6, v4

    :goto_3
    if-ge v6, v10, :cond_b

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v4, v4, p2

    aget-object v12, v4, v6

    mul-int v4, v9, v6

    add-int v13, p4, v4

    if-ge v6, v2, :cond_7

    and-int/lit8 v4, v11, 0x4

    if-eqz v4, :cond_6

    invoke-virtual {v7, v12}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v4

    sub-int v4, p5, v4

    sub-int/2addr v4, v8

    sub-int/2addr v4, v3

    add-int/2addr v4, v5

    :goto_4
    const/16 v14, 0x14

    invoke-virtual {v7, v12, v4, v13, v14}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_3

    :cond_2
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v0, v1}, Lcom/dchoc/menuobject/MenuObject;->getItemXMargin(I)I

    move-result v3

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v2, v2, p2

    move-object v4, v2

    move v8, v3

    goto/16 :goto_0

    :cond_3
    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-eqz v6, :cond_4

    move-object v7, v2

    move v2, v3

    goto/16 :goto_1

    :cond_4
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v0, v1}, Lcom/dchoc/menuobject/MenuObject;->getMenuItemFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v3

    move-object v7, v2

    move v2, v3

    goto/16 :goto_1

    :cond_5
    add-int/lit8 v2, v2, -0x1

    div-int/2addr v2, v9

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_2

    :cond_6
    add-int v4, v5, v3

    goto :goto_4

    :cond_7
    and-int/lit8 v4, v11, 0x1

    if-eqz v4, :cond_8

    invoke-virtual {v7, v12}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v4

    sub-int v4, p5, v4

    shr-int/lit8 v4, v4, 0x1

    sub-int/2addr v4, v8

    add-int/2addr v4, v5

    goto :goto_4

    :cond_8
    and-int/lit8 v4, v11, 0x4

    if-eqz v4, :cond_e

    invoke-virtual {v7, v12}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v4

    sub-int v4, p5, v4

    sub-int/2addr v4, v8

    add-int/2addr v4, v5

    goto :goto_4

    :cond_9
    sub-int v2, p6, v2

    shr-int/lit8 v2, v2, 0x1

    add-int v3, p4, v2

    const/4 v2, 0x0

    aget-object v2, v4, v2

    invoke-virtual {v7, v2}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v6

    mul-int/lit8 v2, v8, 0x2

    sub-int v2, p5, v2

    if-gt v6, v2, :cond_c

    const/4 v2, 0x1

    :goto_5
    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipX()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipWidth()I

    move-result v11

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v12

    if-nez v2, :cond_a

    add-int v2, v9, v11

    add-int v13, v10, v12

    invoke-static {v9, v5}, Ljava/lang/Math;->max(II)I

    move-result v14

    move/from16 v0, p4

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v15

    mul-int/lit8 v16, v8, 0x2

    sub-int v16, p5, v16

    add-int v16, v16, v5

    move/from16 v0, v16

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v14, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int v16, p4, p6

    move/from16 v0, v16

    invoke-static {v13, v0}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {v15, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    sub-int/2addr v2, v14

    sub-int/2addr v13, v15

    move-object/from16 v0, p1

    invoke-virtual {v0, v14, v15, v2, v13}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    const/4 v2, -0x2

    move/from16 v0, p2

    if-ne v0, v2, :cond_d

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarScrollingOffset:I

    if-ltz v2, :cond_a

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarTextAreaWidth:I

    shl-int/lit8 v8, v8, 0x1

    sub-int/2addr v2, v8

    sub-int v2, v6, v2

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarScrollingOffset:I

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v5, v2

    :cond_a
    :goto_6
    const/4 v2, 0x0

    aget-object v2, v4, v2

    const/16 v4, 0x14

    invoke-virtual {v7, v2, v5, v3, v4}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    move-object/from16 v0, p1

    invoke-virtual {v0, v9, v10, v11, v12}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    :cond_b
    return-void

    :cond_c
    const/4 v2, 0x0

    goto :goto_5

    :cond_d
    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    move/from16 v0, p2

    if-ne v0, v2, :cond_a

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingOffset:I

    if-ltz v2, :cond_a

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/menuobject/MenuObject;->mItemTextAreaWidths:[I

    aget v2, v2, p2

    shl-int/lit8 v8, v8, 0x1

    sub-int/2addr v2, v8

    sub-int v2, v6, v2

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingOffset:I

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v5, v2

    goto :goto_6

    :cond_e
    move v4, v5

    goto/16 :goto_4
.end method

.method private drawScrollDownArrow()Z
    .locals 3

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    if-le v1, v2, :cond_0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    if-ge v1, v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private drawScrollUpArrow()Z
    .locals 3

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    if-le v1, v2, :cond_0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private drawSlider(Ljavax/microedition/lcdui/Graphics;IIIII)V
    .locals 9

    invoke-direct {p0, p2}, Lcom/dchoc/menuobject/MenuObject;->getItemXMargin(I)I

    move-result v1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemTextAreaWidths:[I

    aget v0, v0, p2

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemImageAreaWidths:[I

    aget v2, v2, p2

    add-int v3, p3, p5

    sub-int v0, v3, v0

    sub-int/2addr v0, v2

    invoke-direct {p0, p2}, Lcom/dchoc/menuobject/MenuObject;->getItemAlignment(I)I

    move-result v2

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    aget v0, v0, p2

    add-int/lit8 v2, v0, -0x1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    aget v3, v0, p2

    invoke-direct {p0, p2}, Lcom/dchoc/menuobject/MenuObject;->getMenuItemFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v4

    const/4 v0, 0x1

    :goto_1
    if-gt v0, v2, :cond_1

    add-int/lit8 v5, v0, -0x1

    mul-int/lit8 v5, v5, 0xd

    add-int/2addr v5, p3

    add-int/2addr v5, v1

    add-int v6, p6, v4

    shr-int/lit8 v6, v6, 0x1

    add-int/2addr v6, p4

    mul-int v7, v4, v0

    div-int/2addr v7, v2

    if-lt v3, v0, :cond_0

    const/high16 v8, 0xff0000

    invoke-virtual {p1, v8}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    :goto_2
    sub-int/2addr v6, v7

    const/16 v8, 0xc

    invoke-virtual {p1, v5, v6, v8, v7}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_0
    const/4 v8, 0x0

    invoke-virtual {p1, v8}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    goto :goto_2

    :cond_1
    return-void

    :cond_2
    move p3, v0

    goto :goto_0
.end method

.method private drawSubMenus(Ljavax/microedition/lcdui/Graphics;II)V
    .locals 0

    return-void
.end method

.method private drawSwitch(Ljavax/microedition/lcdui/Graphics;IIIII)V
    .locals 7

    invoke-direct {p0, p2}, Lcom/dchoc/menuobject/MenuObject;->getItemXMargin(I)I

    move-result v1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemTextAreaWidths:[I

    aget v0, v0, p2

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemImageAreaWidths:[I

    aget v2, v2, p2

    add-int v3, p3, p5

    sub-int v0, v3, v0

    sub-int/2addr v0, v2

    invoke-direct {p0, p2}, Lcom/dchoc/menuobject/MenuObject;->getItemAlignment(I)I

    move-result v3

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_4

    :goto_0
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    aget v0, v0, p2

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v3, v3, p2

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v3, v3, p2

    aget-object v3, v3, v0

    if-eqz v3, :cond_0

    shr-int/lit8 v4, v2, 0x1

    add-int/2addr v4, p3

    shr-int/lit8 v5, p6, 0x1

    add-int/2addr v5, p4

    const/4 v6, 0x3

    invoke-virtual {p1, v3, v4, v5, v6}, Ljavax/microedition/lcdui/Graphics;->drawImage(Ljavax/microedition/lcdui/Image;III)V

    :cond_0
    :goto_1
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemTexts:[[Ljava/lang/String;

    aget-object v3, v3, p2

    if-eqz v3, :cond_1

    invoke-direct {p0, p2}, Lcom/dchoc/menuobject/MenuObject;->getMenuItemFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemTexts:[[Ljava/lang/String;

    aget-object v5, v5, p2

    aget-object v0, v5, v0

    if-eqz v0, :cond_1

    add-int/2addr v2, p3

    add-int/2addr v1, v2

    sub-int v2, p6, v4

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, p4

    const/16 v4, 0x14

    invoke-virtual {v3, v0, v1, v2, v4}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    :cond_1
    return-void

    :cond_2
    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v3, v3, p2

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v3, v3, p2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationIndex()I

    move-result v4

    if-eq v0, v4, :cond_3

    const/4 v4, -0x2

    const/4 v5, 0x1

    invoke-virtual {v3, v0, v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_3
    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v4

    add-int/2addr v4, p3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v5

    sub-int v5, v2, v5

    shr-int/lit8 v5, v5, 0x1

    add-int/2addr v4, v5

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v5

    add-int/2addr v5, p4

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v6

    sub-int v6, p6, v6

    shr-int/lit8 v6, v6, 0x1

    add-int/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto :goto_1

    :cond_4
    move p3, v0

    goto :goto_0
.end method

.method private drawTable(Ljavax/microedition/lcdui/Graphics;IIIII)V
    .locals 26

    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-direct {v0, v1}, Lcom/dchoc/menuobject/MenuObject;->getItemXMargin(I)I

    move-result v12

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemColumnWidths:[[I

    aget-object v13, v3, p2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemRowHeights:[[I

    aget-object v14, v3, p2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemColumnAlignments:[[I

    aget-object v15, v3, p2

    array-length v0, v13

    move/from16 v16, v0

    array-length v0, v14

    move/from16 v17, v0

    const/4 v3, 0x0

    const/4 v6, 0x0

    move v11, v3

    move/from16 v4, p4

    :goto_0
    move/from16 v0, v17

    if-ge v11, v0, :cond_c

    aget v3, v14, v11

    add-int/lit8 v18, v3, -0x2

    add-int v5, p3, v12

    const/4 v3, 0x0

    move v8, v3

    move v9, v5

    move v10, v6

    :goto_1
    move/from16 v0, v16

    if-ge v8, v0, :cond_b

    aget v3, v13, v8

    add-int/lit8 v19, v3, -0x8

    aget v20, v15, v8

    add-int/lit8 v5, v9, 0x4

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v3, v3, p2

    if-eqz v3, :cond_4

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v3, v3, p2

    aget-object v3, v3, v10

    if-eqz v3, :cond_4

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemSprites:[[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v3, v3, p2

    aget-object v6, v3, v10

    and-int/lit8 v3, v20, 0x1

    if-eqz v3, :cond_2

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v3

    sub-int v3, v19, v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v5, v3

    :cond_0
    :goto_2
    and-int/lit8 v3, v20, 0x2

    if-eqz v3, :cond_3

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v3

    sub-int v3, v18, v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v3, v4

    :goto_3
    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v7

    add-int/2addr v5, v7

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v7

    add-int/2addr v3, v7

    invoke-virtual {v6, v5, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_1
    :goto_4
    aget v3, v13, v8

    add-int v5, v9, v3

    add-int/lit8 v3, v8, 0x1

    add-int/lit8 v6, v10, 0x1

    move v8, v3

    move v9, v5

    move v10, v6

    goto :goto_1

    :cond_2
    and-int/lit8 v3, v20, 0x4

    if-eqz v3, :cond_0

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v3

    sub-int v3, v19, v3

    add-int/2addr v5, v3

    goto :goto_2

    :cond_3
    and-int/lit8 v3, v20, 0x8

    if-eqz v3, :cond_10

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v3

    sub-int v3, v18, v3

    add-int/2addr v3, v4

    goto :goto_3

    :cond_4
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v3, v3, p2

    if-eqz v3, :cond_8

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v3, v3, p2

    aget-object v3, v3, v10

    if-eqz v3, :cond_8

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemIcons:[[Ljavax/microedition/lcdui/Image;

    aget-object v3, v3, p2

    aget-object v6, v3, v10

    and-int/lit8 v3, v20, 0x1

    if-eqz v3, :cond_6

    invoke-virtual {v6}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v3

    sub-int v3, v19, v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v5, v3

    :cond_5
    :goto_5
    and-int/lit8 v3, v20, 0x2

    if-eqz v3, :cond_7

    invoke-virtual {v6}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v3

    sub-int v3, v18, v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v3, v4

    :goto_6
    const/16 v7, 0x14

    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v5, v3, v7}, Ljavax/microedition/lcdui/Graphics;->drawImage(Ljavax/microedition/lcdui/Image;III)V

    goto :goto_4

    :cond_6
    and-int/lit8 v3, v20, 0x4

    if-eqz v3, :cond_5

    invoke-virtual {v6}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v3

    sub-int v3, v19, v3

    add-int/2addr v5, v3

    goto :goto_5

    :cond_7
    and-int/lit8 v3, v20, 0x8

    if-eqz v3, :cond_f

    invoke-virtual {v6}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v3

    sub-int v3, v18, v3

    add-int/2addr v3, v4

    goto :goto_6

    :cond_8
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemTexts:[[[Ljava/lang/String;

    aget-object v3, v3, p2

    if-eqz v3, :cond_1

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemTexts:[[[Ljava/lang/String;

    aget-object v3, v3, p2

    aget-object v3, v3, v10

    if-eqz v3, :cond_1

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTableItemTexts:[[[Ljava/lang/String;

    aget-object v3, v3, p2

    aget-object v21, v3, v10

    move-object/from16 v0, v21

    array-length v3, v0

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    mul-int/2addr v3, v6

    and-int/lit8 v6, v20, 0x2

    if-eqz v6, :cond_9

    sub-int v3, v18, v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v3, v4

    :goto_7
    move-object/from16 v0, v21

    array-length v0, v0

    move/from16 v22, v0

    const/4 v6, 0x0

    move v7, v3

    :goto_8
    move/from16 v0, v22

    if-ge v6, v0, :cond_1

    aget-object v23, v21, v6

    and-int/lit8 v3, v20, 0x5

    if-eqz v3, :cond_d

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    move-object/from16 v0, v23

    invoke-virtual {v3, v0}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v3

    and-int/lit8 v24, v20, 0x1

    if-eqz v24, :cond_a

    sub-int v3, v19, v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v3, v5

    :goto_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    move-object/from16 v24, v0

    const/16 v25, 0x14

    move-object/from16 v0, v24

    move-object/from16 v1, v23

    move/from16 v2, v25

    invoke-virtual {v0, v1, v3, v7, v2}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    move-object/from16 v0, p0

    iget v3, v0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/2addr v7, v3

    add-int/lit8 v3, v6, 0x1

    move v6, v3

    goto :goto_8

    :cond_9
    and-int/lit8 v6, v20, 0x8

    if-eqz v6, :cond_e

    sub-int v3, v18, v3

    add-int/2addr v3, v4

    goto :goto_7

    :cond_a
    and-int/lit8 v24, v20, 0x4

    if-eqz v24, :cond_d

    sub-int v3, v19, v3

    add-int/2addr v3, v5

    goto :goto_9

    :cond_b
    aget v3, v14, v11

    add-int/2addr v4, v3

    add-int/lit8 v3, v11, 0x1

    move v6, v10

    move v11, v3

    goto/16 :goto_0

    :cond_c
    return-void

    :cond_d
    move v3, v5

    goto :goto_9

    :cond_e
    move v3, v4

    goto :goto_7

    :cond_f
    move v3, v4

    goto/16 :goto_6

    :cond_10
    move v3, v4

    goto/16 :goto_3
.end method

.method private drawTitleBar(Ljavax/microedition/lcdui/Graphics;III)V
    .locals 8

    const/4 v2, -0x2

    iget v7, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarTextAreaWidth:I

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarImageAreaWidth:I

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/menuobject/MenuObject;->drawItemIcon(Ljavax/microedition/lcdui/Graphics;IIIII)V

    add-int v3, p2, v5

    move-object v0, p0

    move-object v1, p1

    move v4, p3

    move v5, v7

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/menuobject/MenuObject;->drawItemText(Ljavax/microedition/lcdui/Graphics;IIIII)V

    return-void
.end method

.method private drawTitleBarBackground(Ljavax/microedition/lcdui/Graphics;IIII)V
    .locals 8

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarBackgroundColor:I

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarBackgroundGradientColor:I

    const/4 v7, 0x2

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-static/range {v0 .. v7}, Lcom/dchoc/menuobject/MenuObject;->drawGradientRect(Ljavax/microedition/lcdui/Graphics;IIIIIII)V

    return-void
.end method

.method private getItemAlignment(I)I
    .locals 1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAlignment:I

    return v0
.end method

.method private getItemXMargin(I)I
    .locals 1

    const/16 v0, 0x8

    return v0
.end method

.method private getMenuItemFont(I)Lcom/dchoc/imagefont/ImageFont;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemFont:[Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemFont:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemFont:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v0, v0, p1

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionFont:Lcom/dchoc/imagefont/ImageFont;

    goto :goto_0
.end method

.method private getNextSelectableItemIndex(I)I
    .locals 4

    const/4 v2, -0x1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-nez v0, :cond_1

    move p1, v2

    :cond_0
    :goto_0
    return p1

    :cond_1
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    :goto_1
    add-int/lit8 v1, p1, 0x1

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    rem-int p1, v1, v3

    add-int/lit8 v1, v0, -0x1

    if-gtz v0, :cond_2

    move p1, v2

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1}, Lcom/dchoc/menuobject/MenuObject;->isItemSelectable(I)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_1
.end method

.method private getPreviousSelectableItemIndex(I)I
    .locals 4

    const/4 v2, -0x1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-nez v0, :cond_1

    move p1, v2

    :cond_0
    :goto_0
    return p1

    :cond_1
    if-ne p1, v2, :cond_2

    const/4 p1, 0x0

    :cond_2
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    :goto_1
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    add-int/2addr v1, p1

    add-int/lit8 v1, v1, -0x1

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    rem-int p1, v1, v3

    add-int/lit8 v1, v0, -0x1

    if-gtz v0, :cond_3

    move p1, v2

    goto :goto_0

    :cond_3
    invoke-direct {p0, p1}, Lcom/dchoc/menuobject/MenuObject;->isItemSelectable(I)Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_1
.end method

.method private isBlinkStateHidden(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private isItemSelectable(I)Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v0, v0, p1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v0, v0, p1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private selectionChanged()V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, -0x1

    const/4 v1, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->removeAllSoftKeys()V

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-eq v0, v3, :cond_0

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v0, v0, v2

    :cond_0
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    array-length v2, v2

    if-ge v0, v2, :cond_4

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-eq v0, v3, :cond_4

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v0, v0, v2

    :goto_0
    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aget v2, v2, v1

    if-eq v2, v3, :cond_1

    if-eq v0, v4, :cond_1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aget v0, v0, v1

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->setSoftKey(II)V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aget v0, v0, v4

    if-eq v0, v3, :cond_2

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aget v0, v0, v4

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->setSoftKey(II)V

    :cond_2
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-ne v0, v4, :cond_3

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mCurrentPage:I

    :cond_3
    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemUpdateTimer:I

    return-void

    :cond_4
    move v0, v1

    goto :goto_0
.end method

.method private setClipIfVisible(IIIILjavax/microedition/lcdui/Graphics;)Z
    .locals 2

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMinX:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMaxWidth:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    add-int v0, p1, p3

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMinX:I

    if-le v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMinY:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMaxHeight:I

    add-int/2addr v0, v1

    if-ge p2, v0, :cond_0

    add-int v0, p2, p4

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMinY:I

    if-gt v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    invoke-virtual {p5, p1, p2, p3, p4}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static setDefaultImageFonts(Lcom/dchoc/imagefont/ImageFont;Lcom/dchoc/imagefont/ImageFont;Lcom/dchoc/imagefont/ImageFont;)V
    .locals 0

    sput-object p0, Lcom/dchoc/menuobject/MenuObject;->smDefaultTitleBarFont:Lcom/dchoc/imagefont/ImageFont;

    sput-object p1, Lcom/dchoc/menuobject/MenuObject;->smDefaultTextFont:Lcom/dchoc/imagefont/ImageFont;

    sput-object p2, Lcom/dchoc/menuobject/MenuObject;->smDefaultSelectionFont:Lcom/dchoc/imagefont/ImageFont;

    return-void
.end method

.method public static setHorizontalScrollArrows(Lcom/dchoc/spriteobject/SpriteObject;Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 0

    return-void
.end method

.method private setInputEditingMode(Z)V
    .locals 0

    return-void
.end method

.method public static setScrollArrows(Ljavax/microedition/lcdui/Image;)V
    .locals 1

    sput-object p0, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    sget-object v0, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, 0x2

    sput v0, Lcom/dchoc/menuobject/MenuObject;->smScrollArrowUpSpace:I

    sget v0, Lcom/dchoc/menuobject/MenuObject;->smScrollArrowUpSpace:I

    sput v0, Lcom/dchoc/menuobject/MenuObject;->smScrollArrowDownSpace:I

    return-void
.end method

.method public static setScrollArrowsDvc(Lcom/dchoc/spriteobject/SpriteObject;Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 0

    return-void
.end method

.method private setSize(IIZ)V
    .locals 7

    const v6, 0x7fffffff

    const/4 v5, 0x0

    const/4 v4, -0x1

    iget-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    if-eqz v0, :cond_0

    add-int/lit8 p1, p1, -0x8

    add-int/lit8 p2, p2, -0x8

    :cond_0
    iput p1, p0, Lcom/dchoc/menuobject/MenuObject;->mWidth:I

    iput p2, p0, Lcom/dchoc/menuobject/MenuObject;->mHeight:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenXMargin:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaX:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenXMargin:I

    shl-int/lit8 v0, v0, 0x1

    sub-int v0, p1, v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    invoke-direct {p0, p3}, Lcom/dchoc/menuobject/MenuObject;->calculateTitleBarLayout(Z)V

    invoke-direct {p0, p3}, Lcom/dchoc/menuobject/MenuObject;->calculateItemLayout(Z)V

    if-eqz p3, :cond_1

    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v0, :cond_2

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemsPerScreen:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    if-ge v0, v1, :cond_2

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemsPerScreen:I

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    mul-int/2addr v2, v3

    sub-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    :cond_2
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-ne v0, v4, :cond_3

    iput v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    :cond_3
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    invoke-direct {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->getNextSelectableItemIndex(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-eq v0, v4, :cond_4

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    invoke-direct {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->getPreviousSelectableItemIndex(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    :cond_4
    iput v5, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    iput v5, p0, Lcom/dchoc/menuobject/MenuObject;->mCurrentPage:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-eq v0, v4, :cond_5

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    invoke-virtual {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->setSelectedItem(I)V

    :cond_5
    iput v6, p0, Lcom/dchoc/menuobject/MenuObject;->mLastDrawX:I

    iput v6, p0, Lcom/dchoc/menuobject/MenuObject;->mLastDrawY:I

    goto :goto_0
.end method

.method public static splitString(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;I[Ljava/lang/String;)I
    .locals 18

    sput-object p1, Lcom/dchoc/menuobject/MenuObject;->smSplitStringFont:Lcom/dchoc/imagefont/ImageFont;

    const/4 v1, 0x2

    new-array v12, v1, [C

    fill-array-data v12, :array_0

    const/4 v13, 0x0

    const/4 v14, 0x0

    sget-object v1, Lcom/dchoc/menuobject/MenuObject;->smSplitStringFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v1}, Lcom/dchoc/imagefont/ImageFont;->getEmptyStringWidth()I

    move-result v1

    sub-int v9, p2, v1

    const/4 v10, 0x0

    const/4 v1, 0x0

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    sget-object v3, Lcom/dchoc/menuobject/MenuObject;->smLineVector:Ljava/util/Vector;

    if-nez v3, :cond_3

    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    sput-object v3, Lcom/dchoc/menuobject/MenuObject;->smLineVector:Ljava/util/Vector;

    :goto_0
    const/4 v3, 0x0

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_0

    sget-object v4, Lcom/dchoc/menuobject/MenuObject;->smLineVector:Ljava/util/Vector;

    move-object/from16 v0, p0

    invoke-virtual {v4, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    :goto_1
    if-ge v1, v2, :cond_c

    const-string v1, "\\n"

    move-object/from16 v0, p0

    invoke-virtual {v0, v1, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    const/4 v4, -0x1

    if-ne v1, v4, :cond_1

    move v1, v2

    :cond_1
    const/4 v5, 0x0

    move v11, v3

    :goto_2
    if-nez v5, :cond_b

    const/4 v6, 0x0

    const/4 v4, -0x1

    if-ge v11, v14, :cond_f

    sub-int v3, v9, v13

    move v7, v3

    move v3, v4

    move v4, v6

    move v6, v10

    :goto_3
    if-gt v4, v7, :cond_4

    if-ge v6, v1, :cond_4

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v15

    sget-object v8, Lcom/dchoc/menuobject/MenuObject;->smSplitStringFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v8, v15}, Lcom/dchoc/imagefont/ImageFont;->charWidth(C)I

    move-result v8

    add-int/2addr v8, v4

    add-int/lit8 v4, v6, 0x1

    const/16 v6, 0x20

    if-ne v15, v6, :cond_2

    move v3, v4

    :cond_2
    move v6, v4

    move v4, v8

    goto :goto_3

    :cond_3
    sget-object v3, Lcom/dchoc/menuobject/MenuObject;->smLineVector:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->removeAllElements()V

    goto :goto_0

    :cond_4
    if-ne v6, v1, :cond_6

    if-gt v4, v7, :cond_6

    const/4 v4, 0x1

    move v5, v6

    :goto_4
    sget-object v6, Lcom/dchoc/menuobject/MenuObject;->smLineVector:Ljava/util/Vector;

    move-object/from16 v0, p0

    invoke-virtual {v0, v10, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v6, v11, 0x1

    if-eqz v4, :cond_a

    if-ge v5, v2, :cond_a

    add-int/lit8 v5, v5, 0x2

    :cond_5
    :goto_5
    move v11, v6

    move v10, v5

    move v5, v4

    goto :goto_2

    :cond_6
    const/4 v4, -0x1

    if-eq v3, v4, :cond_7

    add-int/lit8 v4, v3, -0x1

    move/from16 v17, v5

    move v5, v4

    move/from16 v4, v17

    goto :goto_4

    :cond_7
    add-int/lit8 v4, v6, -0x1

    const/4 v7, 0x0

    move v8, v4

    :goto_6
    if-le v8, v10, :cond_e

    if-nez v7, :cond_e

    move-object/from16 v0, p0

    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v15

    array-length v6, v12

    move/from16 v17, v6

    move v6, v7

    move v7, v4

    move/from16 v4, v17

    :cond_8
    :goto_7
    add-int/lit8 v4, v4, -0x1

    if-ltz v4, :cond_9

    if-nez v6, :cond_9

    aget-char v16, v12, v4

    move/from16 v0, v16

    if-ne v15, v0, :cond_8

    add-int/lit8 v7, v8, 0x1

    const/4 v6, 0x1

    goto :goto_7

    :cond_9
    add-int/lit8 v4, v8, -0x1

    move v8, v4

    move v4, v7

    move v7, v6

    goto :goto_6

    :cond_a
    const/4 v7, -0x1

    if-eq v3, v7, :cond_5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_b
    move v3, v11

    goto/16 :goto_1

    :cond_c
    const/4 v1, 0x0

    move v2, v1

    :goto_8
    sget-object v1, Lcom/dchoc/menuobject/MenuObject;->smLineVector:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v2, v1, :cond_d

    sget-object v1, Lcom/dchoc/menuobject/MenuObject;->smLineVector:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    aput-object v1, p3, v2

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_8

    :cond_d
    const/4 v1, 0x0

    sput-object v1, Lcom/dchoc/menuobject/MenuObject;->smSplitStringFont:Lcom/dchoc/imagefont/ImageFont;

    sget-object v1, Lcom/dchoc/menuobject/MenuObject;->smLineVector:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    return v1

    :cond_e
    move/from16 v17, v5

    move v5, v4

    move/from16 v4, v17

    goto :goto_4

    :cond_f
    move v7, v9

    move v3, v4

    move v4, v6

    move v6, v10

    goto/16 :goto_3

    :array_0
    .array-data 2
        0x2es
        0x2fs
    .end array-data
.end method

.method private static splitString(Ljava/lang/String;III)[Ljava/lang/String;
    .locals 17

    const/4 v1, 0x2

    new-array v12, v1, [C

    fill-array-data v12, :array_0

    sget-object v1, Lcom/dchoc/menuobject/MenuObject;->smSplitStringFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v1}, Lcom/dchoc/imagefont/ImageFont;->getEmptyStringWidth()I

    move-result v1

    sub-int v9, p1, v1

    const/4 v10, 0x0

    const/4 v1, 0x0

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v13, Ljava/util/Vector;

    invoke-direct {v13}, Ljava/util/Vector;-><init>()V

    const/4 v3, 0x0

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_0

    move-object/from16 v0, p0

    invoke-virtual {v13, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    :goto_0
    if-ge v1, v2, :cond_b

    const-string v1, "\\n"

    move-object/from16 v0, p0

    invoke-virtual {v0, v1, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    const/4 v4, -0x1

    if-ne v1, v4, :cond_1

    move v1, v2

    :cond_1
    const/4 v5, 0x0

    move v11, v3

    :goto_1
    if-nez v5, :cond_a

    const/4 v6, 0x0

    const/4 v4, -0x1

    move/from16 v0, p3

    if-ge v11, v0, :cond_e

    sub-int v3, v9, p2

    move v7, v3

    move v3, v4

    move v4, v6

    move v6, v10

    :goto_2
    if-gt v4, v7, :cond_3

    if-ge v6, v1, :cond_3

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v14

    sget-object v8, Lcom/dchoc/menuobject/MenuObject;->smSplitStringFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v8, v14}, Lcom/dchoc/imagefont/ImageFont;->charWidth(C)I

    move-result v8

    add-int/2addr v8, v4

    add-int/lit8 v4, v6, 0x1

    const/16 v6, 0x20

    if-ne v14, v6, :cond_2

    move v3, v4

    :cond_2
    move v6, v4

    move v4, v8

    goto :goto_2

    :cond_3
    if-ne v6, v1, :cond_5

    if-gt v4, v7, :cond_5

    const/4 v4, 0x1

    move v5, v6

    :goto_3
    move-object/from16 v0, p0

    invoke-virtual {v0, v10, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v6, v11, 0x1

    if-eqz v4, :cond_9

    if-ge v5, v2, :cond_9

    add-int/lit8 v5, v5, 0x2

    :cond_4
    :goto_4
    move v11, v6

    move v10, v5

    move v5, v4

    goto :goto_1

    :cond_5
    const/4 v4, -0x1

    if-eq v3, v4, :cond_6

    add-int/lit8 v4, v3, -0x1

    move/from16 v16, v5

    move v5, v4

    move/from16 v4, v16

    goto :goto_3

    :cond_6
    add-int/lit8 v4, v6, -0x1

    const/4 v7, 0x0

    move v8, v4

    :goto_5
    if-le v8, v10, :cond_d

    if-nez v7, :cond_d

    move-object/from16 v0, p0

    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v14

    array-length v6, v12

    move/from16 v16, v6

    move v6, v7

    move v7, v4

    move/from16 v4, v16

    :cond_7
    :goto_6
    add-int/lit8 v4, v4, -0x1

    if-ltz v4, :cond_8

    if-nez v6, :cond_8

    aget-char v15, v12, v4

    if-ne v14, v15, :cond_7

    add-int/lit8 v7, v8, 0x1

    const/4 v6, 0x1

    goto :goto_6

    :cond_8
    add-int/lit8 v4, v8, -0x1

    move v8, v4

    move v4, v7

    move v7, v6

    goto :goto_5

    :cond_9
    const/4 v7, -0x1

    if-eq v3, v7, :cond_4

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_a
    move v3, v11

    goto/16 :goto_0

    :cond_b
    invoke-virtual {v13}, Ljava/util/Vector;->size()I

    move-result v1

    new-array v3, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    array-length v1, v3

    if-ge v2, v1, :cond_c

    invoke-virtual {v13, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    aput-object v1, v3, v2

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_7

    :cond_c
    const/4 v1, 0x0

    sput-object v1, Lcom/dchoc/menuobject/MenuObject;->smSplitStringFont:Lcom/dchoc/imagefont/ImageFont;

    return-object v3

    :cond_d
    move/from16 v16, v5

    move v5, v4

    move/from16 v4, v16

    goto :goto_3

    :cond_e
    move v7, v9

    move v3, v4

    move v4, v6

    move v6, v10

    goto/16 :goto_2

    nop

    :array_0
    .array-data 2
        0x2es
        0x2fs
    .end array-data
.end method

.method public static splitString(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;I)[Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    sput-object p1, Lcom/dchoc/menuobject/MenuObject;->smSplitStringFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-static {p0, p2, v0, v0}, Lcom/dchoc/menuobject/MenuObject;->splitString(Ljava/lang/String;III)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private updateHorizontalScrolling(III)V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, 0x0

    sub-int v0, p2, p3

    if-gtz v0, :cond_1

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    :cond_0
    return-void

    :cond_1
    const/16 v1, 0x19

    neg-int v2, v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    sub-int/2addr v1, p1

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    :goto_0
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    if-gez v1, :cond_0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingDirection:I

    if-ne v1, v4, :cond_3

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    :goto_1
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    if-le v1, v0, :cond_4

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingDirection:I

    :cond_2
    :goto_2
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    add-int/lit8 v1, v1, 0x28

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    goto :goto_0

    :cond_3
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    goto :goto_1

    :cond_4
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    if-ge v1, v2, :cond_2

    iput v2, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingDirection:I

    goto :goto_2
.end method

.method private updateItem(II)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p1

    invoke-virtual {v0, p2}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p1

    invoke-virtual {v0, p2}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    :cond_1
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-ne p1, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v0, v0, p1

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemUpdateTimer:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v0, v0, p1

    if-eqz v0, :cond_2

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingOffset:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingDirection:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingDirection:I

    invoke-direct {p0, p1}, Lcom/dchoc/menuobject/MenuObject;->getMenuItemFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p1}, Lcom/dchoc/menuobject/MenuObject;->getItemXMargin(I)I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTextAreaWidths:[I

    aget v2, v2, p1

    shl-int/lit8 v1, v1, 0x1

    sub-int v1, v2, v1

    invoke-direct {p0, p2, v0, v1}, Lcom/dchoc/menuobject/MenuObject;->updateHorizontalScrolling(III)V

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingOffset:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingDirection:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingDirection:I

    :cond_2
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemUpdateTimer:I

    :cond_3
    return-void
.end method

.method private updateTitleBar(I)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    :cond_0
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarText:[Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarText:[Ljava/lang/String;

    :cond_1
    if-eqz v0, :cond_2

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarUpdateTimer:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarScrollingOffset:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarScrollingDirection:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingDirection:I

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarFont:Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarTextAreaWidth:I

    add-int/lit8 v1, v1, -0x10

    invoke-direct {p0, p1, v0, v1}, Lcom/dchoc/menuobject/MenuObject;->updateHorizontalScrolling(III)V

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingOffset:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarScrollingOffset:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryScrollingDirection:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarScrollingDirection:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarUpdateTimer:I

    :cond_2
    return-void
.end method

.method private updateVisibleLine(II)V
    .locals 1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    if-gez v0, :cond_1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryVisibleLine:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryVisibleLine:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryVisibleLine:I

    if-lt v0, p2, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryVisibleLine:I

    :cond_0
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    add-int/lit16 v0, v0, 0x7d0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTemporaryUpdateTimer:I

    :cond_1
    return-void
.end method


# virtual methods
.method public destroyItem(I)V
    .locals 3

    const/4 v2, -0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v0, v0, p1

    if-eq v0, v2, :cond_0

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-ne v0, p1, :cond_0

    invoke-direct {p0, p1}, Lcom/dchoc/menuobject/MenuObject;->getNextSelectableItemIndex(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-ge v0, p1, :cond_0

    invoke-direct {p0, p1}, Lcom/dchoc/menuobject/MenuObject;->getPreviousSelectableItemIndex(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    :cond_0
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aput-object v1, v0, p1

    :cond_1
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemIcons:[[Ljavax/microedition/lcdui/Image;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemIcons:[[Ljavax/microedition/lcdui/Image;

    aput-object v1, v0, p1

    :cond_2
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aput-object v1, v0, p1

    :cond_3
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p1

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aput-object v1, v0, p1

    :cond_4
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSourceTexts:[Ljava/lang/String;

    aput-object v1, v0, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aput-object v1, v0, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aput v2, v0, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemTexts:[[Ljava/lang/String;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemTexts:[[Ljava/lang/String;

    aput-object v1, v0, p1

    :cond_5
    return-void
.end method

.method public doDraw(Ljavax/microedition/lcdui/Graphics;)V
    .locals 2

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mX:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mY:I

    invoke-virtual {p0, p1, v0, v1}, Lcom/dchoc/menuobject/MenuObject;->doDraw(Ljavax/microedition/lcdui/Graphics;II)V

    return-void
.end method

.method public doDraw(Ljavax/microedition/lcdui/Graphics;II)V
    .locals 26

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    if-eqz v5, :cond_11

    add-int/lit8 v17, p2, 0x4

    add-int/lit8 p3, p3, 0x4

    :goto_0
    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipX()I

    move-result v21

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v22

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipWidth()I

    move-result v23

    invoke-virtual/range {p1 .. p1}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v24

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/dchoc/menuobject/MenuObject;->mWidth:I

    move/from16 v19, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/dchoc/menuobject/MenuObject;->mHeight:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/dchoc/menuobject/MenuObject;->mHasTitleBar:Z

    if-eqz v5, :cond_0

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarsOnTop:Z

    if-eqz v5, :cond_7

    move-object/from16 v0, p0

    iget v7, v0, Lcom/dchoc/menuobject/MenuObject;->mScreenMinX:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mScreenMinY:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mScreenMaxWidth:I

    :goto_1
    move-object/from16 v0, p0

    iget v9, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarHeight:I

    move v8, v5

    move/from16 v25, v6

    move v6, v7

    move/from16 v7, v25

    :cond_0
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/dchoc/menuobject/MenuObject;->mHasTitleBar:Z

    if-eqz v5, :cond_10

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/dchoc/menuobject/MenuObject;->mSeparateTitleBarBackground:Z

    if-eqz v5, :cond_10

    move-object/from16 v5, p0

    move-object/from16 v10, p1

    invoke-direct/range {v5 .. v10}, Lcom/dchoc/menuobject/MenuObject;->setClipIfVisible(IIIILjavax/microedition/lcdui/Graphics;)Z

    move-result v5

    if-eqz v5, :cond_1

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move v12, v6

    move v13, v7

    move v14, v8

    move v15, v9

    invoke-direct/range {v10 .. v15}, Lcom/dchoc/menuobject/MenuObject;->drawTitleBarBackground(Ljavax/microedition/lcdui/Graphics;IIII)V

    :cond_1
    add-int v12, p3, v9

    sub-int v14, v16, v9

    :goto_2
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/dchoc/menuobject/MenuObject;->mEnableBackground:Z

    if-eqz v5, :cond_2

    move-object/from16 v10, p0

    move/from16 v11, v17

    move/from16 v13, v19

    move-object/from16 v15, p1

    invoke-direct/range {v10 .. v15}, Lcom/dchoc/menuobject/MenuObject;->setClipIfVisible(IIIILjavax/microedition/lcdui/Graphics;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object/from16 v15, p0

    move-object/from16 v16, p1

    move/from16 v18, v12

    move/from16 v20, v14

    invoke-direct/range {v15 .. v20}, Lcom/dchoc/menuobject/MenuObject;->drawBackground(Ljavax/microedition/lcdui/Graphics;IIII)V

    :cond_2
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    if-eqz v5, :cond_3

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarsOnTop:Z

    if-nez v5, :cond_f

    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/dchoc/menuobject/MenuObject;->mSeparateTitleBarBackground:Z

    if-eqz v5, :cond_f

    sub-int/2addr v12, v9

    add-int/2addr v14, v9

    move v5, v14

    move v10, v12

    :goto_3
    add-int/lit8 v12, v17, -0x4

    add-int/lit8 v13, v10, -0x4

    add-int/lit8 v14, v19, 0x8

    add-int/lit8 v15, v5, 0x8

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-direct/range {v10 .. v15}, Lcom/dchoc/menuobject/MenuObject;->drawBorders(Ljavax/microedition/lcdui/Graphics;IIII)V

    :cond_3
    move-object/from16 v0, p0

    iget-boolean v5, v0, Lcom/dchoc/menuobject/MenuObject;->mHasTitleBar:Z

    if-eqz v5, :cond_e

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarX:I

    add-int v11, v6, v5

    move-object/from16 v0, p0

    iget v14, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarHeight:I

    move-object/from16 v10, p0

    move v12, v7

    move v13, v8

    move-object/from16 v15, p1

    invoke-direct/range {v10 .. v15}, Lcom/dchoc/menuobject/MenuObject;->setClipIfVisible(IIIILjavax/microedition/lcdui/Graphics;)Z

    move-result v5

    if-eqz v5, :cond_4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v11, v7, v9}, Lcom/dchoc/menuobject/MenuObject;->drawTitleBar(Ljavax/microedition/lcdui/Graphics;III)V

    :cond_4
    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarHeight:I

    add-int v5, v5, p3

    :goto_4
    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mWidth:I

    move-object/from16 v0, p0

    iget v7, v0, Lcom/dchoc/menuobject/MenuObject;->mHeight:I

    move-object/from16 v0, p0

    iget v8, v0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarHeight:I

    sub-int/2addr v7, v8

    move-object/from16 v0, p1

    move/from16 v1, v17

    invoke-virtual {v0, v1, v5, v6, v7}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    if-ge v5, v6, :cond_5

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAlignment:I

    and-int/lit8 v5, v5, 0x2

    if-eqz v5, :cond_8

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    sub-int/2addr v5, v6

    shr-int/lit8 v5, v5, 0x1

    add-int p3, p3, v5

    :cond_5
    :goto_5
    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v5, :cond_9

    const/4 v12, 0x0

    :goto_6
    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v12, v5, :cond_b

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaX:I

    add-int v5, v5, v17

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v7, v12, 0x4

    add-int/lit8 v7, v7, 0x0

    aget v6, v6, v7

    add-int v13, v5, v6

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v6, v12, 0x4

    add-int/lit8 v6, v6, 0x1

    aget v5, v5, v6

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    sub-int/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v7, v12, 0x4

    add-int/lit8 v7, v7, 0x2

    aget v15, v6, v7

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v7, v12, 0x4

    add-int/lit8 v7, v7, 0x3

    aget v16, v6, v7

    if-ltz v5, :cond_6

    add-int v6, v5, v16

    move-object/from16 v0, p0

    iget v7, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    if-gt v6, v7, :cond_6

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    add-int v6, v6, p3

    add-int v14, v5, v6

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaX:I

    add-int v6, v17, v5

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    add-int v7, p3, v5

    move-object/from16 v0, p0

    iget v8, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    move-object/from16 v5, p0

    move-object/from16 v10, p1

    invoke-direct/range {v5 .. v10}, Lcom/dchoc/menuobject/MenuObject;->setClipIfVisible(IIIILjavax/microedition/lcdui/Graphics;)Z

    move-result v5

    if-eqz v5, :cond_6

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-direct/range {v10 .. v17}, Lcom/dchoc/menuobject/MenuObject;->drawItem(Ljavax/microedition/lcdui/Graphics;IIIIII)V

    :cond_6
    add-int/lit8 v12, v12, 0x1

    goto :goto_6

    :cond_7
    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mWidth:I

    move/from16 v6, p3

    move/from16 v7, v17

    goto/16 :goto_1

    :cond_8
    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAlignment:I

    and-int/lit8 v5, v5, 0x8

    if-eqz v5, :cond_5

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    sub-int/2addr v5, v6

    add-int p3, p3, v5

    goto/16 :goto_5

    :cond_9
    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_b

    const/4 v12, 0x0

    :goto_7
    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v12, v5, :cond_b

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaX:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v7, v12, 0x4

    add-int/lit8 v7, v7, 0x0

    aget v6, v6, v7

    add-int v11, v5, v6

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v7, v12, 0x4

    add-int/lit8 v7, v7, 0x1

    aget v6, v6, v7

    add-int/2addr v5, v6

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    sub-int v14, v5, v6

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v6, v12, 0x4

    add-int/lit8 v6, v6, 0x2

    aget v15, v5, v6

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v6, v12, 0x4

    add-int/lit8 v6, v6, 0x3

    aget v16, v5, v6

    add-int v5, v14, v16

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    if-lt v5, v6, :cond_a

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    add-int/2addr v5, v6

    if-ge v14, v5, :cond_a

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaX:I

    add-int v6, v17, v5

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    add-int v7, p3, v5

    move-object/from16 v0, p0

    iget v8, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    move-object/from16 v5, p0

    move-object/from16 v10, p1

    invoke-direct/range {v5 .. v10}, Lcom/dchoc/menuobject/MenuObject;->setClipIfVisible(IIIILjavax/microedition/lcdui/Graphics;)Z

    move-result v5

    if-eqz v5, :cond_a

    add-int v13, v17, v11

    add-int v14, v14, p3

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    invoke-direct/range {v10 .. v17}, Lcom/dchoc/menuobject/MenuObject;->drawItem(Ljavax/microedition/lcdui/Graphics;IIIIII)V

    :cond_a
    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    :cond_b
    invoke-direct/range {p0 .. p0}, Lcom/dchoc/menuobject/MenuObject;->drawScrollUpArrow()Z

    move-result v5

    if-eqz v5, :cond_c

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowX:I

    add-int v5, v5, v17

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowUpY:I

    add-int v6, v6, p3

    sget-object v7, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v7}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v7

    shr-int/lit8 v7, v7, 0x1

    sub-int/2addr v5, v7

    sget-object v7, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v7}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v7

    shr-int/lit8 v7, v7, 0x2

    sub-int/2addr v6, v7

    sget-object v7, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v7}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v7

    sget-object v8, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v8}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v8

    shr-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v6, v7, v8}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    sget-object v7, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    const/16 v8, 0x14

    move-object/from16 v0, p1

    invoke-virtual {v0, v7, v5, v6, v8}, Ljavax/microedition/lcdui/Graphics;->drawImage(Ljavax/microedition/lcdui/Image;III)V

    :cond_c
    invoke-direct/range {p0 .. p0}, Lcom/dchoc/menuobject/MenuObject;->drawScrollDownArrow()Z

    move-result v5

    if-eqz v5, :cond_d

    move-object/from16 v0, p0

    iget v5, v0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowX:I

    add-int v5, v5, v17

    move-object/from16 v0, p0

    iget v6, v0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowDownY:I

    add-int v6, v6, p3

    sget-object v7, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v7}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v7

    shr-int/lit8 v7, v7, 0x1

    sub-int/2addr v5, v7

    sget-object v7, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v7}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v7

    shr-int/lit8 v7, v7, 0x2

    sub-int/2addr v6, v7

    sget-object v7, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v7}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v7

    sget-object v8, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v8}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v8

    shr-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v6, v7, v8}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    sget-object v7, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    sget-object v8, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v8}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v8

    shr-int/lit8 v8, v8, 0x1

    sub-int/2addr v6, v8

    const/16 v8, 0x14

    move-object/from16 v0, p1

    invoke-virtual {v0, v7, v5, v6, v8}, Ljavax/microedition/lcdui/Graphics;->drawImage(Ljavax/microedition/lcdui/Image;III)V

    :cond_d
    move-object/from16 v0, p1

    move/from16 v1, v21

    move/from16 v2, v22

    move/from16 v3, v23

    move/from16 v4, v24

    invoke-virtual {v0, v1, v2, v3, v4}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/dchoc/menuobject/MenuObject;->mLastDrawX:I

    move/from16 v0, p3

    move-object/from16 v1, p0

    iput v0, v1, Lcom/dchoc/menuobject/MenuObject;->mLastDrawY:I

    return-void

    :cond_e
    move/from16 v5, p3

    goto/16 :goto_4

    :cond_f
    move v5, v14

    move v10, v12

    goto/16 :goto_3

    :cond_10
    move/from16 v14, v16

    move/from16 v12, p3

    goto/16 :goto_2

    :cond_11
    move/from16 v17, p2

    goto/16 :goto_0
.end method

.method public drawLoadingScreen(Ljavax/microedition/lcdui/Graphics;[Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mHeight:I

    return v0
.end method

.method public getItemIntValue(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    aget v0, v0, p1

    return v0
.end method

.method public getItemStringValue(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPreferredHeight(II)I
    .locals 6

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, p1, p2, v2}, Lcom/dchoc/menuobject/MenuObject;->setSize(IIZ)V

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-ne v0, v2, :cond_5

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    move v5, v1

    :goto_0
    add-int/lit8 v4, v0, -0x1

    if-ltz v4, :cond_2

    if-nez v5, :cond_0

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    aget-object v0, v0, v4

    if-eqz v0, :cond_1

    :cond_0
    move v0, v2

    :goto_1
    move v5, v0

    move v0, v4

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    if-eqz v5, :cond_6

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v1, v0, 0x2

    div-int v0, v3, v1

    mul-int/2addr v0, v1

    if-ge v0, v3, :cond_3

    add-int/2addr v0, v1

    :cond_3
    :goto_2
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mHeight:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    sub-int v0, v2, v0

    sub-int v0, v1, v0

    iget-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    if-eqz v1, :cond_4

    add-int/lit8 v0, v0, 0x8

    :cond_4
    return v0

    :cond_5
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v0, :cond_6

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    div-int v1, v3, v0

    mul-int/2addr v0, v1

    goto :goto_2

    :cond_6
    move v0, v3

    goto :goto_2
.end method

.method public getPreferredWidth(I)I
    .locals 5

    const/4 v1, 0x0

    const v0, 0x7fffffff

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v2}, Lcom/dchoc/menuobject/MenuObject;->setSize(IIZ)V

    iget-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarsOnTop:Z

    if-nez v0, :cond_2

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarTextAreaWidth:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarImageAreaWidth:I

    add-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_0
    move v2, v1

    :goto_1
    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v1, v3, :cond_0

    iget-object v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v4, v1, 0x4

    add-int/lit8 v4, v4, 0x2

    aget v3, v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mWidth:I

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    sub-int v2, v3, v2

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x8

    :cond_1
    return v0

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method public getSelectedItem()I
    .locals 1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    return v0
.end method

.method public getSelectionItemState(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    aget v0, v0, p1

    return v0
.end method

.method public getStyle()I
    .locals 1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mStyle:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mWidth:I

    return v0
.end method

.method public getX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mLastDrawX:I

    return v0
.end method

.method public getY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mLastDrawY:I

    return v0
.end method

.method public keyEventOccurred(II)V
    .locals 12

    const/4 v11, 0x2

    const/4 v10, 0x5

    const/4 v2, -0x1

    const/4 v1, 0x0

    const/4 v3, 0x1

    iget-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mNewMenuEventAvailable:Z

    if-nez v0, :cond_0

    packed-switch p2, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    move v0, v2

    :cond_1
    :goto_1
    if-eq v0, v2, :cond_2

    iput-boolean v3, p0, Lcom/dchoc/menuobject/MenuObject;->mNewMenuEventAvailable:Z

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mLastMenuEvent:[I

    aput v0, v2, v1

    if-ne v0, v3, :cond_e

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mLastMenuEvent:[I

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemEvents:[I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v1, v1, v2

    aput v1, v0, v3

    :cond_2
    :goto_2
    return-void

    :pswitch_1
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aget v0, v0, v3

    if-ne p1, v0, :cond_10

    move v0, v1

    :goto_3
    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-eq v4, v2, :cond_1

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v4, v4, v5

    if-eq v4, v3, :cond_1

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aget v4, v4, v1

    if-ne p1, v4, :cond_1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v0, v0, v4

    if-ne v0, v10, :cond_3

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v5, v5, v6

    add-int/lit8 v5, v5, 0x1

    iget-object v6, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    iget v7, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v6, v6, v7

    rem-int/2addr v5, v6

    aput v5, v0, v4

    :cond_3
    move v0, v3

    goto :goto_1

    :cond_4
    move v0, v1

    goto :goto_1

    :pswitch_2
    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getToolkitGameAction(I)I

    move-result v4

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v0, :cond_f

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-eq v0, v2, :cond_f

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v0, v0, v5

    if-ne v0, v10, :cond_f

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v0, v0, v5

    if-eq v0, v3, :cond_f

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v0, v0, v5

    const/16 v5, 0xb

    if-ne v4, v5, :cond_6

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v7, v5, v6

    add-int/lit8 v7, v7, -0x1

    aput v7, v5, v6

    :cond_5
    :goto_4
    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    iget-object v7, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v8, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v7, v7, v8

    iget-object v8, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    iget v9, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v8, v8, v9

    add-int/2addr v7, v8

    iget-object v8, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    iget v9, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v8, v8, v9

    rem-int/2addr v7, v8

    aput v7, v5, v6

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v5, v5, v6

    if-eq v5, v0, :cond_f

    move v0, v3

    :goto_5
    const/16 v5, 0xc

    if-ne v4, v5, :cond_9

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v4, :cond_8

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-eq v4, v2, :cond_1

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v4, v4, v5

    if-eq v4, v3, :cond_1

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v4, v4, v5

    if-nez v4, :cond_7

    move v0, v3

    goto/16 :goto_1

    :cond_6
    const/16 v5, 0xd

    if-ne v4, v5, :cond_5

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v7, v5, v6

    add-int/lit8 v7, v7, 0x1

    aput v7, v5, v6

    goto :goto_4

    :cond_7
    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v4, v4, v5

    if-ne v4, v10, :cond_1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v5, v5, v6

    add-int/lit8 v5, v5, 0x1

    iget-object v6, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    iget v7, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v6, v6, v7

    rem-int/2addr v5, v6

    aput v5, v0, v4

    move v0, v3

    goto/16 :goto_1

    :cond_8
    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aget v4, v4, v1

    if-eq v4, v2, :cond_1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aget p1, v0, v1

    move v0, v1

    goto/16 :goto_1

    :cond_9
    const/16 v5, 0x9

    if-ne v4, v5, :cond_b

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v4, :cond_a

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    invoke-direct {p0, v4}, Lcom/dchoc/menuobject/MenuObject;->getPreviousSelectableItemIndex(I)I

    move-result v4

    if-eq v4, v2, :cond_1

    invoke-virtual {p0, v4}, Lcom/dchoc/menuobject/MenuObject;->setSelectedItem(I)V

    invoke-direct {p0}, Lcom/dchoc/menuobject/MenuObject;->selectionChanged()V

    goto/16 :goto_1

    :cond_a
    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-ne v4, v3, :cond_1

    iput v11, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mEnsureScrollOnce:I

    goto/16 :goto_1

    :cond_b
    const/16 v5, 0xf

    if-ne v4, v5, :cond_1

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v4, :cond_c

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    invoke-direct {p0, v4}, Lcom/dchoc/menuobject/MenuObject;->getNextSelectableItemIndex(I)I

    move-result v4

    if-eq v4, v2, :cond_1

    invoke-virtual {p0, v4}, Lcom/dchoc/menuobject/MenuObject;->setSelectedItem(I)V

    invoke-direct {p0}, Lcom/dchoc/menuobject/MenuObject;->selectionChanged()V

    goto/16 :goto_1

    :cond_c
    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-ne v4, v3, :cond_1

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mEnsureScrollOnce:I

    goto/16 :goto_1

    :pswitch_3
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mEnsureScrollOnce:I

    if-ne v0, v3, :cond_d

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    move v0, v2

    goto/16 :goto_1

    :cond_d
    iput v11, p0, Lcom/dchoc/menuobject/MenuObject;->mEnsureScrollOnce:I

    goto/16 :goto_0

    :cond_e
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mLastMenuEvent:[I

    aput p1, v0, v3

    goto/16 :goto_2

    :cond_f
    move v0, v2

    goto/16 :goto_5

    :cond_10
    move v0, v2

    goto/16 :goto_3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public logicUpdate(I)[I
    .locals 7

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v1, 0x0

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    if-le v0, v2, :cond_1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingTimer:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingTimer:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v2, v2, 0x2

    mul-int/2addr v0, v2

    div-int/lit16 v0, v0, 0x12c

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingTimer:I

    mul-int/lit16 v3, v0, 0x12c

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    add-int/lit8 v4, v4, 0x2

    div-int/2addr v3, v4

    sub-int/2addr v2, v3

    iput v2, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingTimer:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    if-ne v2, v6, :cond_3

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    sub-int v0, v2, v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    :cond_0
    :goto_0
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mEnsureScrollOnce:I

    if-ne v0, v6, :cond_4

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    :goto_1
    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    sub-int/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mHasTitleBar:Z

    if-eqz v0, :cond_2

    invoke-direct {p0, p1}, Lcom/dchoc/menuobject/MenuObject;->updateTitleBar(I)V

    :cond_2
    move v0, v1

    :goto_2
    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v0, v2, :cond_5

    invoke-direct {p0, v0, p1}, Lcom/dchoc/menuobject/MenuObject;->updateItem(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    if-ne v2, v5, :cond_0

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    goto :goto_0

    :cond_4
    iput v5, p0, Lcom/dchoc/menuobject/MenuObject;->mEnsureScrollOnce:I

    goto :goto_1

    :cond_5
    iget-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mNewMenuEventAvailable:Z

    if-eqz v0, :cond_6

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mNewMenuEventAvailable:Z

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mLastMenuEvent:[I

    :goto_3
    return-object v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_3
.end method

.method public pointerEventOccurred(III)V
    .locals 7

    const/4 v6, -0x1

    const/4 v1, 0x0

    const/4 v3, 0x1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mLastDrawX:I

    sub-int v0, p1, v0

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mLastDrawY:I

    sub-int v2, p2, v2

    if-nez p3, :cond_9

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    if-le v4, v5, :cond_4

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowX:I

    sget-object v5, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v5}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v5

    sub-int/2addr v4, v5

    if-lt v0, v4, :cond_2

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowX:I

    sget-object v5, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v5}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v5

    add-int/2addr v4, v5

    if-ge v0, v4, :cond_2

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowUpY:I

    sget-object v5, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v5}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v5

    shr-int/lit8 v5, v5, 0x1

    sub-int/2addr v4, v5

    if-lt v2, v4, :cond_2

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowUpY:I

    sget-object v5, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v5}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v5

    shr-int/lit8 v5, v5, 0x1

    add-int/2addr v4, v5

    if-ge v2, v4, :cond_2

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v0, :cond_1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    invoke-direct {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->getPreviousSelectableItemIndex(I)I

    move-result v0

    if-eq v0, v6, :cond_0

    invoke-virtual {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->setSelectedItem(I)V

    invoke-direct {p0}, Lcom/dchoc/menuobject/MenuObject;->selectionChanged()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x2

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mEnsureScrollOnce:I

    goto :goto_0

    :cond_2
    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowX:I

    sget-object v5, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v5}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v5

    sub-int/2addr v4, v5

    if-lt v0, v4, :cond_4

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowX:I

    sget-object v5, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v5}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v5

    add-int/2addr v4, v5

    if-ge v0, v4, :cond_4

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowDownY:I

    sget-object v5, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v5}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v5

    shr-int/lit8 v5, v5, 0x1

    sub-int/2addr v4, v5

    if-lt v2, v4, :cond_4

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollArrowDownY:I

    sget-object v5, Lcom/dchoc/menuobject/MenuObject;->smScrollImage:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v5}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v5

    shr-int/lit8 v5, v5, 0x1

    add-int/2addr v4, v5

    if-ge v2, v4, :cond_4

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v0, :cond_3

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    invoke-direct {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->getNextSelectableItemIndex(I)I

    move-result v0

    if-eq v0, v6, :cond_0

    invoke-virtual {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->setSelectedItem(I)V

    invoke-direct {p0}, Lcom/dchoc/menuobject/MenuObject;->selectionChanged()V

    goto :goto_0

    :cond_3
    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mEnsureScrollOnce:I

    goto :goto_0

    :cond_4
    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    if-nez v4, :cond_0

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemsPerScreen:I

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    mul-int/2addr v4, v5

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaX:I

    if-lt v0, v5, :cond_0

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaX:I

    iget v6, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaWidth:I

    add-int/2addr v5, v6

    if-ge v0, v5, :cond_0

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    if-lt v2, v0, :cond_0

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    add-int/2addr v0, v4

    if-ge v2, v0, :cond_0

    move v0, v1

    :goto_1
    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v0, v4, :cond_0

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaY:I

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v6, v0, 0x4

    add-int/lit8 v6, v6, 0x1

    aget v5, v5, v6

    add-int/2addr v4, v5

    iget v5, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v6, v0, 0x4

    add-int/lit8 v6, v6, 0x3

    aget v5, v5, v6

    if-lt v2, v4, :cond_8

    add-int/2addr v4, v5

    if-ge v2, v4, :cond_8

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    if-ne v2, v0, :cond_7

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    iget v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    aget v2, v2, v4

    if-eq v2, v3, :cond_0

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v2, v2, v0

    if-nez v2, :cond_5

    move v2, v3

    :goto_2
    if-eqz v2, :cond_0

    iput-boolean v3, p0, Lcom/dchoc/menuobject/MenuObject;->mNewMenuEventAvailable:Z

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mLastMenuEvent:[I

    aput v3, v2, v1

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mLastMenuEvent:[I

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemEvents:[I

    aget v0, v2, v0

    aput v0, v1, v3

    goto/16 :goto_0

    :cond_5
    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v2, v2, v0

    const/4 v4, 0x5

    if-eq v2, v4, :cond_6

    move v2, v1

    goto :goto_2

    :cond_6
    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget-object v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    aget v4, v4, v0

    add-int/lit8 v4, v4, 0x1

    iget-object v5, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    aget v5, v5, v0

    rem-int/2addr v4, v5

    aput v4, v2, v0

    move v2, v3

    goto :goto_2

    :cond_7
    invoke-virtual {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->setSelectedItem(I)V

    invoke-direct {p0}, Lcom/dchoc/menuobject/MenuObject;->selectionChanged()V

    invoke-direct {p0, v1}, Lcom/dchoc/menuobject/MenuObject;->setInputEditingMode(Z)V

    goto/16 :goto_0

    :cond_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_9
    if-ne p3, v3, :cond_0

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    goto/16 :goto_0
.end method

.method public releaseScreen()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    if-ge v0, v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->destroyItem(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    :cond_1
    return-void
.end method

.method public setBounds(IIII)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mX:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mY:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mLastDrawX:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mLastDrawY:I

    invoke-virtual {p0, p3, p4}, Lcom/dchoc/menuobject/MenuObject;->setSize(II)V

    iput p1, p0, Lcom/dchoc/menuobject/MenuObject;->mX:I

    iput p2, p0, Lcom/dchoc/menuobject/MenuObject;->mY:I

    iput p1, p0, Lcom/dchoc/menuobject/MenuObject;->mLastDrawX:I

    iput p2, p0, Lcom/dchoc/menuobject/MenuObject;->mLastDrawY:I

    return-void
.end method

.method public setExtendedItemParameters(III)V
    .locals 0

    return-void
.end method

.method public setImageFonts(Lcom/dchoc/imagefont/ImageFont;Lcom/dchoc/imagefont/ImageFont;Lcom/dchoc/imagefont/ImageFont;)V
    .locals 1

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {p1}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarFontHeight:I

    :cond_0
    if-eqz p2, :cond_1

    iput-object p2, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {p2}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTextFontHeight:I

    :cond_1
    if-eqz p3, :cond_2

    iput-object p3, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {p3}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionFontHeight:I

    :cond_2
    return-void
.end method

.method public setInputItem(IILjava/lang/String;Ljava/lang/String;[Ljavax/microedition/lcdui/Image;II)V
    .locals 0

    return-void
.end method

.method public setInputItemDvc(IILjava/lang/String;Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;II)V
    .locals 0

    return-void
.end method

.method public setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aget v0, v0, p1

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/dchoc/menuobject/MenuObject;->destroyItem(I)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aput p2, v0, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemEvents:[I

    aput p5, v0, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    aput-object p4, v0, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSourceTexts:[Ljava/lang/String;

    aput-object p3, v0, p1

    return-void
.end method

.method public setItemBlink(I[I)V
    .locals 0

    return-void
.end method

.method public setItemDvc(IILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;I)V
    .locals 6

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/menuobject/MenuObject;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aput-object p4, v0, p1

    return-void
.end method

.method public setItemIntValue(II)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    aput p2, v0, p1

    return-void
.end method

.method public setItemSpecificTitleBar(ILjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public setMenuItemFont(ILcom/dchoc/imagefont/ImageFont;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemFont:[Lcom/dchoc/imagefont/ImageFont;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v0, v0, [Lcom/dchoc/imagefont/ImageFont;

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemFont:[Lcom/dchoc/imagefont/ImageFont;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemFont:[Lcom/dchoc/imagefont/ImageFont;

    aput-object p2, v0, p1

    return-void
.end method

.method public setScreen(III)V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, -0x1

    const/4 v1, 0x0

    iput p1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenType:I

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    iput p3, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAlignment:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingTimer:I

    iput p3, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarAlignment:I

    new-array v0, p2, [I

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    move v0, v1

    :goto_0
    if-ge v0, p2, :cond_0

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTypes:[I

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-array v0, p2, [Ljava/lang/String;

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSourceTexts:[Ljava/lang/String;

    new-array v0, p2, [[Ljava/lang/String;

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemTexts:[[Ljava/lang/String;

    new-array v0, p2, [I

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemEvents:[I

    new-array v0, p2, [I

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    new-array v0, p2, [[Ljavax/microedition/lcdui/Image;

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemIcons:[[Ljavax/microedition/lcdui/Image;

    new-array v0, p2, [Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    iput p2, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarScrollingDirection:I

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mHasTitleBar:Z

    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingDirection:I

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aput v3, v0, v1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aput v3, v0, v4

    sget-object v0, Lcom/dchoc/menuobject/MenuObject;->smDefaultTitleBarFont:Lcom/dchoc/imagefont/ImageFont;

    sget-object v1, Lcom/dchoc/menuobject/MenuObject;->smDefaultTextFont:Lcom/dchoc/imagefont/ImageFont;

    sget-object v2, Lcom/dchoc/menuobject/MenuObject;->smDefaultSelectionFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {p0, v0, v1, v2}, Lcom/dchoc/menuobject/MenuObject;->setImageFonts(Lcom/dchoc/imagefont/ImageFont;Lcom/dchoc/imagefont/ImageFont;Lcom/dchoc/imagefont/ImageFont;)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->setStyle(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMaxWidth:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMaxHeight:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSoftKeyAreaHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenSoftkeyAreaHeight:I

    return-void
.end method

.method public setScreenBounds(IIIII)V
    .locals 0

    iput p1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMinX:I

    iput p2, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMinY:I

    iput p3, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMaxWidth:I

    iput p4, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenMaxHeight:I

    iput p5, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenSoftkeyAreaHeight:I

    return-void
.end method

.method public setSelectedItem(I)V
    .locals 5

    const/4 v4, 0x0

    add-int/lit8 v0, p1, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/menuobject/MenuObject;->getNextSelectableItemIndex(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedIndex:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemUpdateTimer:I

    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingOffset:I

    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingDirection:I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mItemAreaHeight:I

    if-le v0, v1, :cond_1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    div-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingAreaHeight:I

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    div-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/menuobject/MenuObject;->mItemBounds:[I

    mul-int/lit8 v3, p1, 0x4

    add-int/lit8 v3, v3, 0x1

    aget v2, v2, v3

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    div-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemsPerScreen:I

    shr-int/lit8 v3, v3, 0x1

    sub-int v3, v2, v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemsPerScreen:I

    add-int/lit8 v3, v3, -0x1

    shr-int/lit8 v3, v3, 0x1

    sub-int/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemsPerScreen:I

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectionItemHeight:I

    mul-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    :goto_1
    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingDirection:I

    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemScrollingOffset:I

    goto :goto_0

    :cond_1
    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mVerticalScrollingOffset:I

    goto :goto_1
.end method

.method public setSelectionItemState(II)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemStates:[I

    aput p2, v0, p1

    return-void
.end method

.method public setSize(II)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/dchoc/menuobject/MenuObject;->setSize(IIZ)V

    return-void
.end method

.method public setSliderItem(ILjava/lang/String;[Ljavax/microedition/lcdui/Image;III)V
    .locals 0

    return-void
.end method

.method public setSliderItemDvc(ILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;III)V
    .locals 0

    return-void
.end method

.method public setSoftkey(II)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSoftKeys:[I

    aput p1, v0, p2

    return-void
.end method

.method public setStyle(I)V
    .locals 5

    const v4, 0xccffcc

    const v0, 0x99ff99

    const v3, 0xffff00

    const/4 v2, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    iget-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    if-eqz v0, :cond_0

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenXMargin:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenYMargin:I

    :goto_1
    iput p1, p0, Lcom/dchoc/menuobject/MenuObject;->mStyle:I

    return-void

    :pswitch_1
    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBackground:Z

    const v0, 0xffffff

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundColor:I

    const v0, 0xffffff

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundGradientColor:I

    iput-boolean v2, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarsOnTop:Z

    iput-boolean v2, p0, Lcom/dchoc/menuobject/MenuObject;->mSeparateTitleBarBackground:Z

    const v0, 0x90c0d6

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemBackgroundColor:I

    iput-boolean v2, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mLooseItemAreaAlignment:Z

    goto :goto_0

    :pswitch_2
    iput-boolean v2, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBackground:Z

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarsOnTop:Z

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemBackgroundColor:I

    iput-boolean v2, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mLooseItemAreaAlignment:Z

    goto :goto_0

    :pswitch_3
    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBackground:Z

    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundColor:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundGradientColor:I

    iput-boolean v2, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarsOnTop:Z

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSeparateTitleBarBackground:Z

    const v0, 0xccccff

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarBackgroundColor:I

    const v0, 0x9999ff

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarBackgroundGradientColor:I

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemBackgroundColor:I

    iput-boolean v2, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mLooseItemAreaAlignment:Z

    goto :goto_0

    :pswitch_4
    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBackground:Z

    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundColor:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundGradientColor:I

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarsOnTop:Z

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSeparateTitleBarBackground:Z

    const v0, 0xccccff

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarBackgroundColor:I

    const v0, 0x9999ff

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarBackgroundGradientColor:I

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemBackgroundColor:I

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    iput-boolean v2, p0, Lcom/dchoc/menuobject/MenuObject;->mLooseItemAreaAlignment:Z

    goto :goto_0

    :pswitch_5
    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBackground:Z

    iput v4, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundColor:I

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mBackgroundGradientColor:I

    iput-boolean v2, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarsOnTop:Z

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSeparateTitleBarBackground:Z

    iput v3, p0, Lcom/dchoc/menuobject/MenuObject;->mSelectedItemBackgroundColor:I

    iput-boolean v1, p0, Lcom/dchoc/menuobject/MenuObject;->mEnableBorders:Z

    iput-boolean v2, p0, Lcom/dchoc/menuobject/MenuObject;->mLooseItemAreaAlignment:Z

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenXMargin:I

    const/16 v0, 0x8

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScreenYMargin:I

    goto :goto_1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_0
    .end packed-switch
.end method

.method public setSubMenuItem(ILcom/dchoc/menuobject/MenuObject;)V
    .locals 0

    return-void
.end method

.method public setSwitchItem(ILjava/lang/String;[Ljavax/microedition/lcdui/Image;[Ljava/lang/String;[Ljavax/microedition/lcdui/Image;I)V
    .locals 7

    const/4 v6, 0x0

    const/4 v2, 0x5

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p6

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/menuobject/MenuObject;->setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    :cond_0
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValues:[I

    aput v6, v0, p1

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    if-eqz p4, :cond_5

    array-length v0, p4

    :goto_0
    aput v0, v1, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemTexts:[[Ljava/lang/String;

    if-nez v0, :cond_1

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v0, v0, [[Ljava/lang/String;

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemTexts:[[Ljava/lang/String;

    :cond_1
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemTexts:[[Ljava/lang/String;

    aput-object p4, v0, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    aget v1, v1, p1

    if-eqz p5, :cond_2

    array-length v6, p5

    :cond_2
    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v0, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemIcons:[[Ljavax/microedition/lcdui/Image;

    if-nez v0, :cond_3

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v0, v0, [[Ljavax/microedition/lcdui/Image;

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemIcons:[[Ljavax/microedition/lcdui/Image;

    :cond_3
    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemIcons:[[Ljavax/microedition/lcdui/Image;

    aput-object p5, v0, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_4

    iget v0, p0, Lcom/dchoc/menuobject/MenuObject;->mMaxItemCount:I

    new-array v0, v0, [Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    :cond_4
    return-void

    :cond_5
    move v0, v6

    goto :goto_0
.end method

.method public setSwitchItemDvc(ILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;I)V
    .locals 7

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v4, p4

    move-object v5, v3

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/dchoc/menuobject/MenuObject;->setSwitchItem(ILjava/lang/String;[Ljavax/microedition/lcdui/Image;[Ljava/lang/String;[Ljavax/microedition/lcdui/Image;I)V

    iget-object v1, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSettingItemValueCounts:[I

    aget v2, v0, p1

    if-eqz p5, :cond_0

    invoke-virtual {p5}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationCount()I

    move-result v0

    :goto_0
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, v1, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aput-object p3, v0, p1

    iget-object v0, p0, Lcom/dchoc/menuobject/MenuObject;->mSwitchItemSprites:[Lcom/dchoc/spriteobject/SpriteObject;

    aput-object p5, v0, p1

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setTableItem(I[I[I[Ljava/lang/String;[Ljavax/microedition/lcdui/Image;)V
    .locals 0

    return-void
.end method

.method public setTableItemDvc(I[I[I[Ljava/lang/String;[Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 0

    return-void
.end method

.method public setTitleBar(Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V
    .locals 1

    if-nez p1, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mHasTitleBar:Z

    iput-object p1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSourceText:Ljava/lang/String;

    iput-object p2, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarImage:Ljavax/microedition/lcdui/Image;

    iput p3, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarAlignment:I

    return-void

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setTitleBarDvc(Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p3}, Lcom/dchoc/menuobject/MenuObject;->setTitleBar(Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V

    iget-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mHasTitleBar:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/dchoc/menuobject/MenuObject;->mHasTitleBar:Z

    iput-object p2, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarSprite:Lcom/dchoc/spriteobject/SpriteObject;

    return-void

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setVisible()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/dchoc/menuobject/MenuObject;->selectionChanged()V

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    const/16 v0, 0x7d0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarUpdateTimer:I

    iput v1, p0, Lcom/dchoc/menuobject/MenuObject;->mTitleBarScrollingOffset:I

    return-void
.end method

.method public stopScrolling()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/menuobject/MenuObject;->mScrollingEvent:I

    return-void
.end method
