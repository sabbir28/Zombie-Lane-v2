package com.dchoc.idead;

import com.dchoc.menuobject.MenuObject;
import com.dchoc.spriteobject.SpriteObject;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/* JADX INFO: loaded from: classes.dex */
public interface FlowHandler {
    public static final int BACK_EVENT = -3;
    public static final int DEFAULT_EVENT = -2;
    public static final int NO_EVENT = -1;
    public static final int PROCESS_MENU_BRING_VISIBLE = 2;
    public static final int PROCESS_MENU_BROUGHT_VISIBLE = 3;
    public static final int PROCESS_MENU_CONTENT_ADDED = 1;
    public static final int PROCESS_MENU_NEWLY_CREATED = 0;
    public static final int TRANSITION_LOADING_SCREEN_BETWEEN = 2;
    public static final int TRANSITION_STATE_IN = 1;
    public static final int TRANSITION_STATE_OUT = 0;

    void controllerActivated();

    void doDraw(int i, Graphics graphics);

    void drawLoadingScreen(int i);

    void drawMenu(int i, Graphics graphics, MenuObject menuObject);

    void drawPostLoadingScreenTransition(int i, int i2, int i3, int i4, Graphics graphics);

    void drawPostStateTransition(int i, int i2, int i3, int i4, Graphics graphics, MenuObject menuObject);

    boolean evaluateBranchCondition(int i);

    void eventOccurred(int i, int i2);

    int getDavinciLoadingPercentage(int i);

    int getLoadingScreenTransitionDuration(int i, int i2, int i3);

    int getStateGroupLoadingCount(int i);

    int getStateLoadingCount(int i);

    int getStateTransitionDuration(int i, int i2, int i3);

    boolean isChildGroup(int i, int i2);

    boolean isMenuNeeded(int i);

    void keyEventOccurred(int i, int i2, int i3);

    void keyEventOccurred(int i, int i2, int i3, int i4, char[] cArr);

    void licenseManagerActivated();

    void loadState(int i, int i2);

    void loadStateGroup(int i, int i2);

    int logicUpdate(int i, int i2);

    void memoryWarning();

    void menuSetInputItem(int i, MenuObject menuObject, int i2, int i3, String str, String str2, SpriteObject spriteObject, Image[] imageArr, int i4, int i5);

    void menuSetItem(int i, MenuObject menuObject, int i2, int i3, String str, SpriteObject spriteObject, Image[] imageArr, int i4);

    void menuSetScreen(int i, MenuObject menuObject, int i2, int i3, int i4);

    void menuSetSize(int i, MenuObject menuObject);

    void menuSetSliderItem(int i, MenuObject menuObject, int i2, String str, SpriteObject spriteObject, Image[] imageArr, int i3, int i4, int i5);

    void menuSetSoftkey(int i, MenuObject menuObject, int i2, int i3);

    void menuSetStyle(int i, MenuObject menuObject, int i2);

    void menuSetSwitchItem(int i, MenuObject menuObject, int i2, String str, SpriteObject spriteObject, Image[] imageArr, String[] strArr, SpriteObject spriteObject2, Image[] imageArr2, int i3);

    void menuSetTitleBar(int i, MenuObject menuObject, String str, Image image, int i2);

    void menuSetTitleBarDvc(int i, MenuObject menuObject, String str, SpriteObject spriteObject, int i2);

    void pauseGame();

    void pointerEventOccurred(int i, int i2, int i3, int i4);

    void processMenu(int i, MenuObject menuObject, int i2);

    String processText(int i, int i2, int i3);

    void resumeGame();

    void screenSizeChanged();

    void setLoading(int i, boolean z);

    void setLoadingScreenTransition(int i, boolean z);

    void setStateTransition(int i, boolean z);

    boolean shouldStoreStateToHistory(int i);

    void switchState(int i, int i2, MenuObject menuObject);

    void touchEventOccurred(int i, int[][] iArr, int[] iArr2);

    void unloadState(int i, int i2);

    void unloadStateGroup(int i, int i2);

    void updateLoadingScreenTransition(int i, int i2, int i3, int i4);

    void updateStateTransition(int i, int i2, int i3, int i4, MenuObject menuObject);
}
