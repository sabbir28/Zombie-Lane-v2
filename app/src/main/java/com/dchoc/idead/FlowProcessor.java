package com.dchoc.idead;

import com.dchoc.menuobject.MenuObject;
import com.dchoc.spriteobject.Animation;
import com.dchoc.spriteobject.DavinciUtilities;
import com.dchoc.spriteobject.SpriteObject;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.Toolkit;
import java.io.EOFException;
import java.util.Hashtable;
import java.util.Vector;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/* JADX INFO: loaded from: classes.dex */
public class FlowProcessor {
    private static final boolean DEBUG_FLOW = false;
    private static final int[] INT_ARRAY_SIZE_0 = new int[0];
    public static final int NO_LOADING = -1;
    private static final int NO_STATE_CHANGE = -1;
    private static final int TRANSITION_LOADING = 3;
    private static final int TRANSITION_LOADING_IN = 2;
    private static final int TRANSITION_LOADING_OUT = 4;
    private static final int TRANSITION_NONE = 0;
    private static final int TRANSITION_STATE_IN = 5;
    private static final int TRANSITION_STATE_OUT = 1;
    private static final boolean USE_MENU_ITEM_GRAPHICS = true;
    private static Hashtable smMenuResourceHashtable;
    private int mBranchCount;
    private int mBranchStartIndex;
    private int[] mCurrentBranch;
    private int[] mCurrentGameScreen;
    private MenuObject mCurrentMenu;
    private int mCurrentTransition;
    private boolean mDavinciLoading;
    private int mDavinciLoadingPercentage;
    private short[] mEventTargets;
    private long mFinalLoadingStepStartTime;
    private byte[] mFlowBinary;
    private FlowHandler mFlowHandler;
    private int mFlowTransitionState;
    private int mGameScreenCount;
    private int mGameScreenStartIndex;
    private boolean mGoingForward;
    private boolean mInFinalLoadingStep;
    private int[][] mLoadedBranches;
    private int[][] mLoadedGameScreens;
    private MenuObject[] mLoadedMenus;
    private int mLoadingCounter;
    private int mMaxLoadingCount;
    private int mMenuScreenCount;
    private byte[] mMenuSelectedItems;
    private short[][] mMenuSoftkeyEvents;
    private short[] mMenusToLoad;
    private boolean mReloadStateGroup;
    private boolean[] mStateGroupInMemory;
    private int mStateGroupLoadingCount;
    private byte[] mStateGroups;
    private short[] mStateHistory;
    private int mStateHistoryPointer;
    private int mStateLoadingCount;
    private short[] mStateOffsets;
    private boolean mStoreStateToHistory;
    private int mTransitionDuration;
    private int mTransitionStateA;
    private int mTransitionStateB;
    private int mTransitionTime;
    private int mCurrentState = -1;
    private int mNextState = -1;

    public FlowProcessor(int i, FlowHandler flowHandler) {
        try {
            initializeFlow(i, flowHandler);
        } catch (EOFException e) {
        }
    }

    private void activateBranch(int i) {
        this.mCurrentBranch = this.mLoadedBranches[i - this.mBranchStartIndex];
        this.mStoreStateToHistory = false;
    }

    private void activateGameScreen(int i) {
        this.mCurrentGameScreen = this.mLoadedGameScreens[i - this.mGameScreenStartIndex];
        this.mStoreStateToHistory = this.mFlowHandler.shouldStoreStateToHistory(i);
    }

    private void activateMenuScreen(int i) {
        this.mCurrentMenu = this.mLoadedMenus[i];
        if (this.mGoingForward) {
            this.mCurrentMenu.setSelectedItem(0);
        } else {
            this.mCurrentMenu.setSelectedItem(this.mMenuSelectedItems[this.mCurrentState] & 255);
        }
        this.mFlowHandler.processMenu(i, this.mCurrentMenu, 2);
        this.mCurrentMenu.setVisible();
        this.mFlowHandler.processMenu(i, this.mCurrentMenu, 3);
        this.mStoreStateToHistory = this.mFlowHandler.shouldStoreStateToHistory(i);
    }

    private void activateNextState() {
        android.util.Log.i("ZombieInit", "FlowProcessor.activateNextState: " + this.mCurrentState + " -> " + this.mNextState);
        if (this.mNextState < 0 || this.mNextState >= this.mStateGroups.length) {
            return;
        }
        byte b = this.mStateGroups[this.mNextState];
        if (b != -1) {
            this.mStateGroupInMemory[b] = true;
        }
        smMenuResourceHashtable = null;
        this.mFlowHandler.setLoading(this.mNextState, false);
        int i = this.mCurrentState;
        this.mCurrentState = this.mNextState;
        this.mNextState = -1;
        int i2 = this.mStateHistoryPointer;
        while (i2 > 0) {
            i2--;
            if (this.mStateHistory[i2] == this.mCurrentState) {
                this.mStateHistoryPointer = i2;
                break;
            }
        }
        activateState(this.mCurrentState);
        this.mFlowHandler.switchState(i, this.mCurrentState, this.mCurrentMenu);
        this.mFlowHandler.logicUpdate(this.mCurrentState, 0);
    }

    private void activateNextTransitionState() {
        int i = this.mFlowTransitionState;
        do {
            switch (i) {
                case 1:
                    if (this.mCurrentState != -1) {
                        releaseCurrentState();
                    }
                    break;
                case 4:
                    activateNextState();
                    break;
                case 5:
                    setFlowTransitionState(0);
                    return;
            }
            i++;
        } while (!isTransitionNeeded(i, this.mTransitionStateA, this.mTransitionStateB));
        switch (i) {
            case 3:
                this.mFlowHandler.setLoading(this.mNextState, true);
                this.mLoadingCounter = 0;
                this.mDavinciLoading = false;
                Toolkit.removeAllSoftKeys();
                break;
        }
        setFlowTransitionState(i);
    }

    private void activateState(int i) {
        if (isMenuState(i)) {
            activateMenuScreen(i);
        } else if (isGameState(i)) {
            activateGameScreen(i);
        } else {
            activateBranch(i);
        }
    }

    private void changeState() {
        this.mTransitionStateA = this.mCurrentState;
        while (isBranchState(this.mNextState)) {
            this.mCurrentState = this.mNextState;
            activateBranch(this.mNextState);
            processBranch(this.mNextState);
        }
        this.mCurrentState = this.mTransitionStateA;
        this.mTransitionStateB = this.mNextState;
        createLoadingLists();
        activateNextTransitionState();
    }

    private void clearCache() {
        this.mReloadStateGroup = true;
        if (this.mNextState == -1) {
            this.mNextState = this.mCurrentState;
        }
        if (this.mFlowTransitionState == 0) {
            return;
        }
        this.mFlowTransitionState = 1;
        changeState();
    }

    private void createLoadingLists() {
        this.mStateGroupLoadingCount = 0;
        byte b = this.mStateGroups[this.mNextState];
        byte b2 = (this.mReloadStateGroup || this.mCurrentState == -1) ? (byte) -1 : this.mStateGroups[this.mCurrentState];
        if (b == -1 || b == b2) {
            int i = this.mNextState;
            if (isMenuState(i) && this.mLoadedMenus[i] == null) {
                this.mMenusToLoad = new short[]{(short) i};
            } else {
                this.mMenusToLoad = new short[0];
            }
        } else {
            if (!this.mFlowHandler.isChildGroup(b, b2)) {
                this.mStateGroupLoadingCount = this.mFlowHandler.getStateGroupLoadingCount(b);
            }
            Vector vector = new Vector();
            for (int i2 = 0; i2 < this.mStateGroups.length; i2++) {
                if (this.mStateGroups[i2] == b && isMenuState(i2) && ((this.mLoadedMenus[i2] == null || this.mReloadStateGroup) && this.mFlowHandler.isMenuNeeded(i2))) {
                    vector.addElement(new Short((short) i2));
                }
            }
            int size = vector.size();
            this.mMenusToLoad = new short[size];
            for (int i3 = 0; i3 < size; i3++) {
                this.mMenusToLoad[i3] = ((Short) vector.elementAt(i3)).shortValue();
            }
        }
        this.mStateLoadingCount = this.mFlowHandler.getStateLoadingCount(this.mNextState);
        this.mMaxLoadingCount = this.mStateGroupLoadingCount + this.mStateLoadingCount + this.mMenusToLoad.length;
        this.mDavinciLoadingPercentage = this.mFlowHandler.getDavinciLoadingPercentage(this.mNextState);
    }

    private void deactivateState() {
        this.mCurrentMenu = null;
        this.mCurrentGameScreen = null;
        this.mCurrentBranch = null;
        Toolkit.removeAllSoftKeys();
    }

    private boolean ignoreControlEvents() {
        return (this.mFlowTransitionState == 0 || this.mFlowTransitionState == 5) ? false : true;
    }

    private void initializeFlow(int i, FlowHandler flowHandler) throws EOFException {
        this.mFlowHandler = flowHandler;
        this.mFlowBinary = Toolkit.getResourceBytes(i);
        DChocByteArray dChocByteArrayCreateByteArrayForReading = DChocByteArray.createByteArrayForReading(this.mFlowBinary, 0, this.mFlowBinary.length);
        int unsignedByte = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        this.mEventTargets = new short[unsignedByte];
        for (int i2 = 0; i2 < unsignedByte; i2++) {
            this.mEventTargets[i2] = dChocByteArrayCreateByteArrayForReading.readShort();
        }
        this.mStateGroupInMemory = new boolean[dChocByteArrayCreateByteArrayForReading.readUnsignedByte()];
        this.mMenuScreenCount = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        this.mGameScreenStartIndex = this.mMenuScreenCount;
        this.mGameScreenCount = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        this.mBranchStartIndex = this.mGameScreenStartIndex + this.mGameScreenCount;
        int unsignedByte2 = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        int i3 = this.mMenuScreenCount + this.mGameScreenCount + unsignedByte2;
        this.mStateGroups = new byte[i3];
        for (int i4 = 0; i4 < i3; i4++) {
            this.mStateGroups[i4] = dChocByteArrayCreateByteArrayForReading.readByte();
        }
        this.mStateOffsets = new short[i3];
        for (int i5 = 0; i5 < i3; i5++) {
            this.mStateOffsets[i5] = dChocByteArrayCreateByteArrayForReading.readShort();
        }
        this.mNextState = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        this.mLoadedMenus = new MenuObject[this.mMenuScreenCount];
        this.mMenuSoftkeyEvents = new short[this.mMenuScreenCount][];
        this.mLoadedGameScreens = new int[this.mGameScreenCount][];
        this.mLoadedBranches = new int[unsignedByte2][];
        this.mMenuSelectedItems = new byte[this.mMenuScreenCount];
        int i6 = this.mMenuScreenCount;
        for (int i7 = 0; i7 < this.mGameScreenCount; i7++) {
            loadGameScreen(i6);
            i6++;
        }
        for (int i8 = 0; i8 < unsignedByte2; i8++) {
            loadBranch(i6);
            i6++;
        }
        this.mBranchCount = unsignedByte2;
        this.mStateHistory = new short[this.mMenuScreenCount + unsignedByte2 + this.mGameScreenCount];
        this.mStateHistoryPointer = 0;
        this.mStoreStateToHistory = false;
    }

    private boolean isBranchState(int i) {
        int i2 = this.mGameScreenStartIndex + this.mGameScreenCount;
        return i >= i2 && i < i2 + this.mBranchCount;
    }

    private boolean isFinalLoadingStepDelayDone() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (!this.mInFinalLoadingStep) {
            this.mInFinalLoadingStep = true;
            this.mFinalLoadingStepStartTime = jCurrentTimeMillis;
        }
        if (((int) (jCurrentTimeMillis - this.mFinalLoadingStepStartTime)) < 150) {
            return false;
        }
        this.mInFinalLoadingStep = false;
        return true;
    }

    private boolean isGameState(int i) {
        return i >= this.mGameScreenStartIndex && i < this.mGameScreenStartIndex + this.mGameScreenCount;
    }

    private boolean isLoadingScreen() {
        return this.mFlowTransitionState >= 2 && this.mFlowTransitionState <= 4;
    }

    private boolean isMenuState(int i) {
        return i < this.mMenuScreenCount;
    }

    private boolean isTransitionNeeded(int i, int i2, int i3) {
        if (i == 3) {
            return loadingScreenNeeded();
        }
        return false;
    }

    private void loadBranch(int i) throws EOFException {
        short s = this.mStateOffsets[this.mMenuScreenCount + this.mGameScreenCount + (i - this.mBranchStartIndex)];
        DChocByteArray dChocByteArrayCreateByteArrayForReading = DChocByteArray.createByteArrayForReading(this.mFlowBinary, s, this.mFlowBinary.length - s);
        this.mLoadedBranches[i - this.mBranchStartIndex] = new int[]{loadEvent(dChocByteArrayCreateByteArrayForReading), loadEvent(dChocByteArrayCreateByteArrayForReading)};
    }

    private static int loadEvent(DChocByteArray dChocByteArray) throws EOFException {
        int unsignedByte = dChocByteArray.readUnsignedByte();
        if (unsignedByte == 255) {
            return -1;
        }
        return unsignedByte;
    }

    private void loadGameScreen(int i) throws EOFException {
        int[] iArr = INT_ARRAY_SIZE_0;
        short s = this.mStateOffsets[this.mMenuScreenCount + (i - this.mGameScreenStartIndex)];
        DChocByteArray dChocByteArrayCreateByteArrayForReading = DChocByteArray.createByteArrayForReading(this.mFlowBinary, s, this.mFlowBinary.length - s);
        int unsignedByte = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        if (unsignedByte > 0) {
            iArr = new int[unsignedByte];
            for (int i2 = 0; i2 < unsignedByte; i2++) {
                iArr[i2] = loadEvent(dChocByteArrayCreateByteArrayForReading);
            }
        }
        this.mLoadedGameScreens[i - this.mGameScreenStartIndex] = iArr;
    }

    private static void loadImagesOrAnimations(DChocByteArray dChocByteArray, int i, Image[][] imageArr, SpriteObject[] spriteObjectArr) throws EOFException {
        imageArr[0] = null;
        spriteObjectArr[0] = null;
        int[] iArr = new int[i];
        byte[] bArr = new byte[i];
        boolean z = false;
        boolean z2 = false;
        for (int i2 = 0; i2 < i; i2++) {
            iArr[i2] = dChocByteArray.readInt();
            bArr[i2] = dChocByteArray.readByte();
            if (bArr[i2] == 2 || bArr[i2] == 3) {
                z2 = true;
            }
            if (iArr[i2] != -1) {
                z = true;
            }
        }
        if (z) {
            if (z2) {
                Animation[] animationArr = new Animation[i];
                for (int i3 = 0; i3 < i; i3++) {
                    int i4 = iArr[i3];
                    Integer num = new Integer(i4);
                    Animation animationLoadAnimation = (Animation) smMenuResourceHashtable.get(num);
                    if (animationLoadAnimation == null) {
                        animationLoadAnimation = DavinciUtilities.loadAnimation(i4);
                        smMenuResourceHashtable.put(num, animationLoadAnimation);
                    }
                    animationArr[i3] = animationLoadAnimation;
                }
                spriteObjectArr[0] = new SpriteObject(animationArr);
                return;
            }
            imageArr[0] = new Image[i];
            for (int i5 = 0; i5 < i; i5++) {
                int i6 = iArr[i5];
                Integer num2 = new Integer(i6);
                Image image = (Image) smMenuResourceHashtable.get(num2);
                if (image == null) {
                    if (bArr[i5] == 0) {
                        image = Toolkit.getImage(i6);
                    } else if (bArr[i5] == 1) {
                    }
                    if (image != null) {
                        smMenuResourceHashtable.put(num2, image);
                    }
                }
                imageArr[0][i5] = image;
            }
        }
    }

    private void loadMenu(int i) throws EOFException {
        if (smMenuResourceHashtable == null) {
            smMenuResourceHashtable = new Hashtable();
        }
        short s = this.mStateOffsets[i];
        DChocByteArray dChocByteArrayCreateByteArrayForReading = DChocByteArray.createByteArrayForReading(this.mFlowBinary, s, this.mFlowBinary.length - s);
        int unsignedByte = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        Vector vector = new Vector();
        Image[][] imageArr = new Image[1][];
        SpriteObject[] spriteObjectArr = new SpriteObject[1];
        int unsignedByte2 = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        int unsignedByte3 = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        MenuObject menuObject = new MenuObject();
        this.mFlowHandler.processMenu(i, menuObject, 0);
        this.mFlowHandler.menuSetScreen(i, menuObject, unsignedByte2, unsignedByte, unsignedByte3);
        this.mFlowHandler.menuSetStyle(i, menuObject, dChocByteArrayCreateByteArrayForReading.readUnsignedByte());
        String strProcessText = this.mFlowHandler.processText(i, dChocByteArrayCreateByteArrayForReading.readInt(), -1);
        loadImagesOrAnimations(dChocByteArrayCreateByteArrayForReading, 1, imageArr, spriteObjectArr);
        Image image = imageArr[0] == null ? null : imageArr[0][0];
        SpriteObject spriteObject = spriteObjectArr[0];
        int unsignedByte4 = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        if (strProcessText != null || spriteObject != null || image != null) {
            if (spriteObject != null) {
                this.mFlowHandler.menuSetTitleBarDvc(i, menuObject, strProcessText, spriteObject, unsignedByte4);
            } else {
                this.mFlowHandler.menuSetTitleBar(i, menuObject, strProcessText, image, unsignedByte4);
            }
        }
        byte b = dChocByteArrayCreateByteArrayForReading.readByte();
        int unsignedByte5 = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        if (unsignedByte5 != 255) {
            vector.addElement(new Integer(b));
            vector.addElement(new Integer(unsignedByte5));
        }
        this.mFlowHandler.menuSetSoftkey(i, menuObject, b, 0);
        byte b2 = dChocByteArrayCreateByteArrayForReading.readByte();
        int unsignedByte6 = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
        if (unsignedByte6 != 255) {
            vector.addElement(new Integer(b2));
            vector.addElement(new Integer(unsignedByte6));
        }
        this.mFlowHandler.menuSetSoftkey(i, menuObject, b2, 1);
        for (int i2 = 0; i2 < unsignedByte; i2++) {
            int unsignedByte7 = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
            switch (unsignedByte7) {
                case 0:
                    String strProcessText2 = this.mFlowHandler.processText(i, dChocByteArrayCreateByteArrayForReading.readInt(), i2);
                    loadImagesOrAnimations(dChocByteArrayCreateByteArrayForReading, 3, imageArr, spriteObjectArr);
                    this.mFlowHandler.menuSetItem(i, menuObject, i2, unsignedByte7, strProcessText2, spriteObjectArr[0], imageArr[0], loadEvent(dChocByteArrayCreateByteArrayForReading));
                    break;
                case 1:
                    String strProcessText3 = this.mFlowHandler.processText(i, dChocByteArrayCreateByteArrayForReading.readInt(), i2);
                    loadImagesOrAnimations(dChocByteArrayCreateByteArrayForReading, 4, imageArr, spriteObjectArr);
                    Image[] imageArr2 = imageArr[0];
                    SpriteObject spriteObject2 = spriteObjectArr[0];
                    int unsignedByte8 = dChocByteArrayCreateByteArrayForReading.readUnsignedByte();
                    String[] strArr = new String[unsignedByte8];
                    for (int i3 = 0; i3 < unsignedByte8; i3++) {
                        strArr[i3] = this.mFlowHandler.processText(i, dChocByteArrayCreateByteArrayForReading.readInt(), i2);
                    }
                    loadImagesOrAnimations(dChocByteArrayCreateByteArrayForReading, unsignedByte8, imageArr, spriteObjectArr);
                    this.mFlowHandler.menuSetSwitchItem(i, menuObject, i2, strProcessText3, spriteObject2, imageArr2, strArr, spriteObjectArr[0], imageArr[0], loadEvent(dChocByteArrayCreateByteArrayForReading));
                    break;
                case 2:
                    dChocByteArrayCreateByteArrayForReading.skip(27);
                    break;
                case 3:
                    dChocByteArrayCreateByteArrayForReading.skip(26);
                    break;
                case 4:
                    String strProcessText4 = this.mFlowHandler.processText(i, dChocByteArrayCreateByteArrayForReading.readInt(), i2);
                    loadImagesOrAnimations(dChocByteArrayCreateByteArrayForReading, 1, imageArr, spriteObjectArr);
                    this.mFlowHandler.menuSetItem(i, menuObject, i2, 1, strProcessText4, spriteObjectArr[0], imageArr[0], -1);
                    break;
            }
        }
        this.mFlowHandler.processMenu(i, menuObject, 1);
        this.mFlowHandler.menuSetSize(i, menuObject);
        menuObject.setSelectedItem(0);
        this.mLoadedMenus[i] = menuObject;
        if (vector.size() <= 0) {
            return;
        }
        short[] sArr = new short[vector.size()];
        int i4 = 0;
        while (true) {
            int i5 = i4;
            if (i5 >= vector.size()) {
                this.mMenuSoftkeyEvents[i] = sArr;
                return;
            } else {
                sArr[i5] = (short) ((Integer) vector.elementAt(i5)).intValue();
                i4 = i5 + 1;
            }
        }
    }

    private boolean loadingScreenNeeded() {
        return this.mMaxLoadingCount > 0;
    }

    private void processBranch(int i) {
        if (this.mFlowHandler.evaluateBranchCondition(i)) {
            processEvent(this.mCurrentBranch[0]);
        } else {
            processEvent(this.mCurrentBranch[1]);
        }
    }

    private void processEvent(int i) {
        short s = this.mStateHistoryPointer > 0 ? this.mStateHistory[this.mStateHistoryPointer - 1] : (short) -1;
        if (i == -1) {
            return;
        }
        if (i == -2) {
            if (this.mCurrentGameScreen == null || this.mCurrentGameScreen.length <= 0) {
                return;
            }
            processEvent(this.mCurrentGameScreen[0]);
            return;
        }
        if (i == -3) {
            this.mGoingForward = false;
            this.mNextState = s;
            this.mStateHistoryPointer--;
            return;
        }
        if (i >= 0) {
            short s2 = this.mEventTargets[i];
            if (s2 != -1) {
                this.mGoingForward = true;
                this.mNextState = s2;
                if (isMenuState(this.mCurrentState)) {
                    this.mMenuSelectedItems[this.mCurrentState] = (byte) this.mCurrentMenu.getSelectedItem();
                }
                if (s == s2) {
                    this.mGoingForward = false;
                    this.mStateHistoryPointer--;
                } else if (this.mStoreStateToHistory) {
                    short[] sArr = this.mStateHistory;
                    int i2 = this.mStateHistoryPointer;
                    this.mStateHistoryPointer = i2 + 1;
                    sArr[i2] = (short) this.mCurrentState;
                }
            }
            this.mFlowHandler.eventOccurred(this.mCurrentState, i);
        }
    }

    private void processSoftkeyEvent(int i) {
        if (i == -1 || Toolkit.getSoftKeyType(i) != 2) {
            return;
        }
        processEvent(-3);
    }

    private void releaseCurrentState() {
        if (this.mReloadStateGroup) {
            this.mReloadStateGroup = false;
            int i = this.mMenuScreenCount;
            while (true) {
                i--;
                if (i < 0) {
                    break;
                } else {
                    removeFromMenuCache(i);
                }
            }
            smMenuResourceHashtable = null;
            this.mCurrentMenu = null;
        }
        byte b = this.mStateGroups[this.mNextState];
        byte b2 = this.mCurrentState != -1 ? this.mStateGroups[this.mCurrentState] : (byte) -1;
        if (b2 != -1) {
            if (b2 != b && !this.mFlowHandler.isChildGroup(b2, b)) {
                int length = this.mStateGroupInMemory.length;
                while (true) {
                    length--;
                    if (length < 0) {
                        break;
                    }
                    if (this.mStateGroupInMemory[length] && length != b) {
                        this.mFlowHandler.unloadStateGroup(length, b);
                        int length2 = this.mStateGroups.length;
                        while (true) {
                            length2--;
                            if (length2 < 0) {
                                break;
                            }
                            if (this.mStateGroups[length2] == length && isMenuState(length2)) {
                                if (this.mLoadedMenus[length2] != null) {
                                }
                                removeFromMenuCache(length2);
                            }
                        }
                        this.mStateGroupInMemory[length] = false;
                    }
                }
            }
        } else if (isMenuState(this.mCurrentState)) {
            if (this.mLoadedMenus[this.mCurrentState] != null) {
            }
            removeFromMenuCache(this.mCurrentState);
        }
        this.mFlowHandler.unloadState(this.mCurrentState, this.mNextState);
        deactivateState();
    }

    private void removeFromMenuCache(int i) {
        if (this.mLoadedMenus[i] != null) {
            this.mLoadedMenus[i].releaseScreen();
            this.mLoadedMenus[i] = null;
        }
    }

    private void setFlowTransitionState(int i) {
        this.mTransitionTime = 0;
        this.mFlowTransitionState = i;
    }

    private void updateLoading() {
        int additionalLoadingCount;
        int iCurrentTimeMillis;
        if (this.mLoadingCounter >= this.mMaxLoadingCount) {
            if (this.mDavinciLoading || (additionalLoadingCount = DavinciUtilities.getAdditionalLoadingCount()) <= 0) {
                if (isFinalLoadingStepDelayDone()) {
                    activateNextTransitionState();
                    return;
                }
                return;
            } else {
                this.mLoadingCounter = 0;
                this.mMaxLoadingCount = additionalLoadingCount;
                this.mDavinciLoading = true;
                return;
            }
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        do {
            if (this.mDavinciLoading) {
                DavinciUtilities.loadNext();
            } else {
                int i = this.mLoadingCounter;
                if (i < this.mStateGroupLoadingCount) {
                    this.mFlowHandler.loadStateGroup(this.mStateGroups[this.mNextState], i);
                } else {
                    int i2 = i - this.mStateGroupLoadingCount;
                    if (i2 < this.mStateLoadingCount) {
                        this.mFlowHandler.loadState(this.mNextState, i2);
                    } else {
                        try {
                            loadMenu(this.mMenusToLoad[i2 - this.mStateLoadingCount]);
                        } catch (EOFException e) {
                        }
                    }
                }
            }
            this.mLoadingCounter++;
            iCurrentTimeMillis = (int) (System.currentTimeMillis() - jCurrentTimeMillis);
            if (this.mLoadingCounter >= this.mMaxLoadingCount) {
                return;
            }
        } while (iCurrentTimeMillis < 50);
    }

    public void controllerActivated() {
        this.mFlowHandler.controllerActivated();
    }

    public void doDraw(Graphics graphics) {
        if (isLoadingScreen()) {
            this.mFlowHandler.drawLoadingScreen(getLoadingPercentage());
            return;
        }
        this.mFlowHandler.doDraw(this.mCurrentState, graphics);
        if (this.mCurrentMenu != null) {
            this.mFlowHandler.drawMenu(this.mCurrentState, graphics, this.mCurrentMenu);
        }
    }

    public void doPostDraw(Graphics graphics) {
    }

    public int getLoadingPercentage() {
        if (this.mFlowTransitionState != 3) {
            return -1;
        }
        if (this.mInFinalLoadingStep) {
            return 100;
        }
        int i = 100 - this.mDavinciLoadingPercentage;
        return this.mDavinciLoading ? i + ((this.mLoadingCounter * this.mDavinciLoadingPercentage) / this.mMaxLoadingCount) : (i * this.mLoadingCounter) / this.mMaxLoadingCount;
    }

    public void keyEventOccurred(int i, int i2) {
        if (ignoreControlEvents()) {
            return;
        }
        if (this.mCurrentMenu != null) {
            this.mCurrentMenu.keyEventOccurred(i, i2);
        }
        if (this.mFlowHandler != null) {
            this.mFlowHandler.keyEventOccurred(this.mCurrentState, i, i2);
        }
    }

    public void keyEventOccurred(int i, int i2, int i3, char[] cArr) {
        if (ignoreControlEvents() || this.mFlowHandler == null) {
            return;
        }
        this.mFlowHandler.keyEventOccurred(this.mCurrentState, i, i2, i3, cArr);
    }

    public void languageChanged() {
        clearCache();
    }

    public void licenseManagerActivated() {
        this.mFlowHandler.licenseManagerActivated();
    }

    public void logicUpdate(int i) {
        boolean z;
        int i2 = 0;
        if (this.mFlowTransitionState != 0) {
            if (this.mFlowTransitionState == 3) {
                updateLoading();
                return;
            }
        } else if (this.mNextState != -1) {
            changeState();
            return;
        }
        processEvent(this.mFlowHandler.logicUpdate(this.mCurrentState, i));
        if (this.mCurrentMenu != null) {
            int[] iArrLogicUpdate = this.mCurrentMenu.logicUpdate(i);
            this.mMenuSelectedItems[this.mCurrentState] = (byte) this.mCurrentMenu.getSelectedItem();
            if (iArrLogicUpdate != null) {
                if (iArrLogicUpdate[0] == 1) {
                    processEvent(iArrLogicUpdate[1]);
                    return;
                }
                if (iArrLogicUpdate[0] == 0) {
                    short[] sArr = this.mMenuSoftkeyEvents[this.mCurrentState];
                    if (sArr != null) {
                        z = false;
                        while (i2 < sArr.length) {
                            int i3 = i2 + 1;
                            short s = sArr[i2];
                            i2 = i3 + 1;
                            short s2 = sArr[i3];
                            if (s == iArrLogicUpdate[1]) {
                                processEvent(s2);
                                z = true;
                            }
                        }
                    } else {
                        z = false;
                    }
                    if (z) {
                        return;
                    }
                    processSoftkeyEvent(iArrLogicUpdate[1]);
                }
            }
        }
    }

    public void memoryWarning() {
        if (isLoadingScreen()) {
            return;
        }
        this.mFlowHandler.memoryWarning();
    }

    public void pause() {
        if (isLoadingScreen()) {
            return;
        }
        if (this.mCurrentMenu != null) {
            this.mCurrentMenu.stopScrolling();
        }
        this.mFlowHandler.pauseGame();
    }

    public void pointerEventOccurred(int i, int i2, int i3) {
        if (ignoreControlEvents()) {
            return;
        }
        if (this.mCurrentMenu != null) {
            this.mCurrentMenu.pointerEventOccurred(i, i2, i3);
        }
        if (this.mFlowHandler != null) {
            this.mFlowHandler.pointerEventOccurred(this.mCurrentState, i, i2, i3);
        }
    }

    public void resume() {
        if (isLoadingScreen()) {
            return;
        }
        if (this.mCurrentMenu != null) {
            this.mCurrentMenu.stopScrolling();
        }
        this.mFlowHandler.resumeGame();
    }

    public void screenSizeChanged() {
        clearCache();
        this.mFlowHandler.screenSizeChanged();
    }

    public void touchEventOccurred(int[][] iArr, int[] iArr2) {
        if (ignoreControlEvents() || this.mFlowHandler == null) {
            return;
        }
        this.mFlowHandler.touchEventOccurred(this.mCurrentState, iArr, iArr2);
    }
}
